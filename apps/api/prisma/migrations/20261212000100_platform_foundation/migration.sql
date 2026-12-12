-- Migration: 0001_platform_foundation.sql
-- Source: Documentation v4.0 (1).pdf, Sections 16.3-16.15 and 37.2.
-- Scope: platform delivery/idempotency/webhook foundation + wallet ledger structures.
-- IMPORTANT: Review status is PROPOSED, not approved. See the implementation pack.
-- No extension, provider, tax, fee, chart-of-accounts, or production seed is installed.
-- Explicit implementation assumptions (not source facts): unspecified columns are NOT NULL;
-- attempt_count starts at 0; reconciliation completed_at is nullable; reconciliation periods
-- must be increasing; ledger transaction states are draft/posted. Review these assumptions.
-- Available-funds/overdraft policy is intentionally NOT implemented without an approved chart
-- of accounts and Finance policy. This SQL alone does not authorize real-money movement.
-- Apply only after Platform/DB review; wallet objects additionally require Finance review.
-- All IDs are application-generated UUIDs (UUIDv7 where the approved runtime supports it).

BEGIN;

CREATE SCHEMA platform;
CREATE SCHEMA wallet;

CREATE TABLE platform.outbox_events (
    created_at          TIMESTAMPTZ NOT NULL,
    event_id            UUID NOT NULL,
    aggregate_type      TEXT NOT NULL,
    aggregate_id        UUID NOT NULL,
    aggregate_version   BIGINT NOT NULL,
    event_type          TEXT NOT NULL,
    schema_version      INT NOT NULL,
    payload_json        JSONB NOT NULL,
    published_at        TIMESTAMPTZ,
    attempt_count       INT NOT NULL DEFAULT 0,
    next_attempt_at     TIMESTAMPTZ,
    CONSTRAINT pk_outbox_events PRIMARY KEY (created_at, event_id),
    CONSTRAINT ck_outbox_attempt_count_nonnegative CHECK (attempt_count >= 0)
);

CREATE INDEX ix_outbox_events_pending
    ON platform.outbox_events (next_attempt_at, created_at, event_id)
    WHERE published_at IS NULL;

CREATE TABLE platform.inbox_dedup (
    consumer_name   TEXT NOT NULL,
    event_id        UUID NOT NULL,
    processed_at    TIMESTAMPTZ NOT NULL,
    CONSTRAINT pk_inbox_dedup PRIMARY KEY (consumer_name, event_id)
);

CREATE TABLE platform.idempotency_keys (
    scope           TEXT NOT NULL,
    key             TEXT NOT NULL,
    request_hash    BYTEA NOT NULL,
    status          TEXT NOT NULL,
    response_ref    TEXT,
    created_at      TIMESTAMPTZ NOT NULL,
    expires_at      TIMESTAMPTZ NOT NULL,
    CONSTRAINT pk_idempotency_keys PRIMARY KEY (scope, key),
    CONSTRAINT ck_idempotency_expiry CHECK (expires_at > created_at)
);

CREATE INDEX ix_idempotency_keys_expiry
    ON platform.idempotency_keys (expires_at);

CREATE TABLE platform.webhook_inbox (
    provider_code           TEXT NOT NULL,
    provider_event_id       TEXT NOT NULL,
    received_at             TIMESTAMPTZ NOT NULL,
    payload_hash            BYTEA NOT NULL,
    signature_verified_at   TIMESTAMPTZ,
    state                   TEXT NOT NULL,
    attempt_count           INT NOT NULL DEFAULT 0,
    next_attempt_at         TIMESTAMPTZ,
    processed_at            TIMESTAMPTZ,
    CONSTRAINT pk_webhook_inbox
        PRIMARY KEY (provider_code, provider_event_id),
    CONSTRAINT ck_webhook_attempt_count_nonnegative
        CHECK (attempt_count >= 0)
);

CREATE INDEX ix_webhook_inbox_pending
    ON platform.webhook_inbox (state, next_attempt_at)
    WHERE processed_at IS NULL;

CREATE TABLE wallet.accounts (
    id                      UUID PRIMARY KEY,
    owner_user_id           UUID,
    owner_organization_id   UUID,
    currency_code           CHAR(3) NOT NULL,
    status                  TEXT NOT NULL,
    created_at              TIMESTAMPTZ NOT NULL,
    CONSTRAINT ck_wallet_account_exactly_one_owner
        CHECK (num_nonnulls(owner_user_id, owner_organization_id) = 1),
    CONSTRAINT ck_wallet_account_currency
        CHECK (currency_code ~ '^[A-Z]{3});

CREATE UNIQUE INDEX uq_wallet_account_user_currency
    ON wallet.accounts (owner_user_id, currency_code)
    WHERE owner_user_id IS NOT NULL;

CREATE UNIQUE INDEX uq_wallet_account_organization_currency
    ON wallet.accounts (owner_organization_id, currency_code)
    WHERE owner_organization_id IS NOT NULL;

CREATE FUNCTION wallet.prevent_account_identity_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $
BEGIN
    IF (NEW.owner_user_id IS DISTINCT FROM OLD.owner_user_id
        OR NEW.owner_organization_id IS DISTINCT FROM OLD.owner_organization_id
        OR NEW.currency_code IS DISTINCT FROM OLD.currency_code)
       AND EXISTS (
           SELECT 1
             FROM wallet.ledger_entries
            WHERE account_id = OLD.id
       ) THEN
        RAISE EXCEPTION 'Wallet account owner and currency are immutable after ledger activity'
            USING ERRCODE = '55000';
    END IF;
    RETURN NEW;
END;
$;

CREATE TRIGGER trg_wallet_account_identity_immutable
BEFORE UPDATE OF owner_user_id, owner_organization_id, currency_code
ON wallet.accounts
FOR EACH ROW
EXECUTE FUNCTION wallet.prevent_account_identity_change();

CREATE TABLE wallet.ledger_transactions (
    id                  UUID PRIMARY KEY,
    idempotency_scope   TEXT NOT NULL,
    idempotency_key     TEXT NOT NULL,
    reference_type      TEXT NOT NULL,
    reference_id        UUID NOT NULL,
    status              TEXT NOT NULL,
    created_at          TIMESTAMPTZ NOT NULL,
    posted_at           TIMESTAMPTZ,
    reversal_of         UUID,
    CONSTRAINT uq_ledger_transaction_idempotency
        UNIQUE (idempotency_scope, idempotency_key),
    CONSTRAINT fk_ledger_transaction_reversal
        FOREIGN KEY (reversal_of)
        REFERENCES wallet.ledger_transactions (id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_ledger_transaction_status
        CHECK (status IN ('draft', 'posted')),
    CONSTRAINT ck_ledger_transaction_posted_at
        CHECK ((status = 'draft' AND posted_at IS NULL)
            OR (status = 'posted' AND posted_at IS NOT NULL))
);

CREATE FUNCTION wallet.require_draft_transaction_on_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $
BEGIN
    IF NEW.status <> 'draft' OR NEW.posted_at IS NOT NULL THEN
        RAISE EXCEPTION 'Ledger transactions must be created as draft'
            USING ERRCODE = '23514';
    END IF;
    RETURN NEW;
END;
$;

CREATE TRIGGER trg_ledger_transaction_initial_draft
BEFORE INSERT ON wallet.ledger_transactions
FOR EACH ROW
EXECUTE FUNCTION wallet.require_draft_transaction_on_insert();

CREATE TABLE wallet.ledger_entries (
    entry_id                UUID PRIMARY KEY,
    transaction_id          UUID NOT NULL,
    account_id              UUID NOT NULL,
    side                    TEXT NOT NULL,
    amount_minor            BIGINT NOT NULL,
    currency_code           CHAR(3) NOT NULL,
    created_at              TIMESTAMPTZ NOT NULL,
    memo                    TEXT,
    reversal_of_entry_id    UUID,
    CONSTRAINT fk_ledger_entry_transaction
        FOREIGN KEY (transaction_id)
        REFERENCES wallet.ledger_transactions (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ledger_entry_account
        FOREIGN KEY (account_id)
        REFERENCES wallet.accounts (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ledger_entry_reversal
        FOREIGN KEY (reversal_of_entry_id)
        REFERENCES wallet.ledger_entries (entry_id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_ledger_entry_side
        CHECK (side IN ('debit', 'credit')),
    CONSTRAINT ck_ledger_entry_amount_positive
        CHECK (amount_minor > 0)
);

CREATE INDEX ix_ledger_entries_transaction
    ON wallet.ledger_entries (transaction_id, currency_code);

CREATE INDEX ix_ledger_entries_account_history
    ON wallet.ledger_entries (account_id, created_at DESC, entry_id DESC);

CREATE TABLE wallet.balance_projections (
    account_id       UUID PRIMARY KEY,
    available_minor  BIGINT NOT NULL,
    pending_minor    BIGINT NOT NULL,
    reserved_minor   BIGINT NOT NULL,
    version          BIGINT NOT NULL,
    updated_at       TIMESTAMPTZ NOT NULL,
    CONSTRAINT fk_balance_projection_account
        FOREIGN KEY (account_id)
        REFERENCES wallet.accounts (id)
        ON DELETE RESTRICT
);

CREATE TABLE wallet.reconciliation_runs (
    id              UUID PRIMARY KEY,
    provider_code   TEXT NOT NULL,
    statement_ref   TEXT NOT NULL,
    currency_code   CHAR(3) NOT NULL,
    period_start    TIMESTAMPTZ NOT NULL,
    period_end      TIMESTAMPTZ NOT NULL,
    status          TEXT NOT NULL,
    started_at      TIMESTAMPTZ NOT NULL,
    completed_at    TIMESTAMPTZ,
    CONSTRAINT ck_reconciliation_period
        CHECK (period_end > period_start)
);

CREATE TABLE wallet.reconciliation_items (
    run_id          UUID NOT NULL,
    external_ref    TEXT NOT NULL,
    internal_ref    UUID,
    expected_minor  BIGINT,
    observed_minor  BIGINT,
    currency_code   CHAR(3) NOT NULL,
    category        TEXT NOT NULL,
    status          TEXT NOT NULL,
    resolution_ref  UUID,
    CONSTRAINT pk_reconciliation_items PRIMARY KEY (run_id, external_ref),
    CONSTRAINT fk_reconciliation_item_run
        FOREIGN KEY (run_id)
        REFERENCES wallet.reconciliation_runs (id)
        ON DELETE RESTRICT
);

CREATE INDEX ix_reconciliation_items_internal_ref
    ON wallet.reconciliation_items (internal_ref)
    WHERE internal_ref IS NOT NULL;

-- A posted transaction must have at least two entries, one currency, matching
-- account currencies, and equal debit/credit totals. This deferred constraint
-- permits all entries to be inserted before the transaction is posted.
CREATE FUNCTION wallet.assert_posted_transaction_balanced()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_transaction_id UUID;
    v_status TEXT;
    v_entry_count BIGINT;
    v_currency_count BIGINT;
    v_debits NUMERIC;
    v_credits NUMERIC;
    v_account_currency_mismatches BIGINT;
BEGIN
    IF TG_TABLE_NAME = 'ledger_transactions' THEN
        v_transaction_id := NEW.id;
    ELSIF TG_OP = 'DELETE' THEN
        v_transaction_id := OLD.transaction_id;
    ELSE
        v_transaction_id := NEW.transaction_id;
    END IF;

    SELECT status
      INTO v_status
      FROM wallet.ledger_transactions
     WHERE id = v_transaction_id;

    IF v_status IS DISTINCT FROM 'posted' THEN
        RETURN NULL;
    END IF;

    SELECT COUNT(*),
           COUNT(DISTINCT currency_code),
           COALESCE(SUM(amount_minor) FILTER (WHERE side = 'debit'), 0),
           COALESCE(SUM(amount_minor) FILTER (WHERE side = 'credit'), 0)
      INTO v_entry_count, v_currency_count, v_debits, v_credits
      FROM wallet.ledger_entries
     WHERE transaction_id = v_transaction_id;

    SELECT COUNT(*)
      INTO v_account_currency_mismatches
      FROM wallet.ledger_entries e
      JOIN wallet.accounts a ON a.id = e.account_id
     WHERE e.transaction_id = v_transaction_id
       AND e.currency_code <> a.currency_code;

    IF v_entry_count < 2
       OR v_currency_count <> 1
       OR v_debits <> v_credits
       OR v_account_currency_mismatches <> 0 THEN
        RAISE EXCEPTION
            'Posted ledger transaction % violates double-entry invariants',
            v_transaction_id
            USING ERRCODE = '23514';
    END IF;

    RETURN NULL;
END;
$$;

CREATE CONSTRAINT TRIGGER ct_ledger_entries_balanced
AFTER INSERT OR UPDATE OR DELETE ON wallet.ledger_entries
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION wallet.assert_posted_transaction_balanced();

CREATE CONSTRAINT TRIGGER ct_ledger_transaction_balanced
AFTER UPDATE ON wallet.ledger_transactions
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION wallet.assert_posted_transaction_balanced();

-- Posted ledger entries and transactions are immutable. Corrections use a
-- separately posted reversal/compensating transaction.
CREATE FUNCTION wallet.reject_posted_entry_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_transaction_id UUID;
    v_status TEXT;
BEGIN
    IF TG_OP = 'INSERT' THEN
        v_transaction_id := NEW.transaction_id;
    ELSE
        v_transaction_id := OLD.transaction_id;
    END IF;

    SELECT status
      INTO v_status
      FROM wallet.ledger_transactions
     WHERE id = v_transaction_id;

    IF v_status = 'posted' THEN
        RAISE EXCEPTION 'Posted ledger entries are immutable'
            USING ERRCODE = '55000';
    END IF;

    IF TG_OP = 'UPDATE' AND NEW.transaction_id <> OLD.transaction_id THEN
        SELECT status
          INTO v_status
          FROM wallet.ledger_transactions
         WHERE id = NEW.transaction_id;
        IF v_status = 'posted' THEN
            RAISE EXCEPTION 'Entries cannot be added to a posted ledger transaction'
                USING ERRCODE = '55000';
        END IF;
    END IF;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_reject_posted_entry_mutation
BEFORE INSERT OR UPDATE OR DELETE ON wallet.ledger_entries
FOR EACH ROW
EXECUTE FUNCTION wallet.reject_posted_entry_mutation();

CREATE FUNCTION wallet.reject_posted_transaction_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.status = 'posted' THEN
        RAISE EXCEPTION 'Posted ledger transactions are immutable'
            USING ERRCODE = '55000';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_reject_posted_transaction_mutation
BEFORE UPDATE OR DELETE ON wallet.ledger_transactions
FOR EACH ROW
EXECUTE FUNCTION wallet.reject_posted_transaction_mutation();

COMMENT ON SCHEMA wallet IS
    'Financial source of truth. Real-money operations remain disabled until GATE-002 approvals.';
COMMENT ON TABLE wallet.balance_projections IS
    'Rebuildable projection only; never the source of truth for monetary balances.';
COMMENT ON TABLE platform.webhook_inbox IS
    'Stores payload hashes only; raw webhook bodies are intentionally not persisted by this migration.';

COMMIT;
)
);

CREATE UNIQUE INDEX uq_wallet_account_user_currency
    ON wallet.accounts (owner_user_id, currency_code)
    WHERE owner_user_id IS NOT NULL;

CREATE UNIQUE INDEX uq_wallet_account_organization_currency
    ON wallet.accounts (owner_organization_id, currency_code)
    WHERE owner_organization_id IS NOT NULL;

CREATE TABLE wallet.ledger_transactions (
    id                  UUID PRIMARY KEY,
    idempotency_scope   TEXT NOT NULL,
    idempotency_key     TEXT NOT NULL,
    reference_type      TEXT NOT NULL,
    reference_id        UUID NOT NULL,
    status              TEXT NOT NULL,
    created_at          TIMESTAMPTZ NOT NULL,
    posted_at           TIMESTAMPTZ,
    reversal_of         UUID,
    CONSTRAINT uq_ledger_transaction_idempotency
        UNIQUE (idempotency_scope, idempotency_key),
    CONSTRAINT fk_ledger_transaction_reversal
        FOREIGN KEY (reversal_of)
        REFERENCES wallet.ledger_transactions (id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_ledger_transaction_status
        CHECK (status IN ('draft', 'posted')),
    CONSTRAINT ck_ledger_transaction_posted_at
        CHECK ((status = 'draft' AND posted_at IS NULL)
            OR (status = 'posted' AND posted_at IS NOT NULL))
);

CREATE TABLE wallet.ledger_entries (
    entry_id                UUID PRIMARY KEY,
    transaction_id          UUID NOT NULL,
    account_id              UUID NOT NULL,
    side                    TEXT NOT NULL,
    amount_minor            BIGINT NOT NULL,
    currency_code           CHAR(3) NOT NULL,
    created_at              TIMESTAMPTZ NOT NULL,
    memo                    TEXT,
    reversal_of_entry_id    UUID,
    CONSTRAINT fk_ledger_entry_transaction
        FOREIGN KEY (transaction_id)
        REFERENCES wallet.ledger_transactions (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ledger_entry_account
        FOREIGN KEY (account_id)
        REFERENCES wallet.accounts (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ledger_entry_reversal
        FOREIGN KEY (reversal_of_entry_id)
        REFERENCES wallet.ledger_entries (entry_id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_ledger_entry_side
        CHECK (side IN ('debit', 'credit')),
    CONSTRAINT ck_ledger_entry_amount_positive
        CHECK (amount_minor > 0)
);

CREATE INDEX ix_ledger_entries_transaction
    ON wallet.ledger_entries (transaction_id, currency_code);

CREATE INDEX ix_ledger_entries_account_history
    ON wallet.ledger_entries (account_id, created_at DESC, entry_id DESC);

CREATE TABLE wallet.balance_projections (
    account_id       UUID PRIMARY KEY,
    available_minor  BIGINT NOT NULL,
    pending_minor    BIGINT NOT NULL,
    reserved_minor   BIGINT NOT NULL,
    version          BIGINT NOT NULL,
    updated_at       TIMESTAMPTZ NOT NULL,
    CONSTRAINT fk_balance_projection_account
        FOREIGN KEY (account_id)
        REFERENCES wallet.accounts (id)
        ON DELETE RESTRICT
);

CREATE TABLE wallet.reconciliation_runs (
    id              UUID PRIMARY KEY,
    provider_code   TEXT NOT NULL,
    statement_ref   TEXT NOT NULL,
    currency_code   CHAR(3) NOT NULL,
    period_start    TIMESTAMPTZ NOT NULL,
    period_end      TIMESTAMPTZ NOT NULL,
    status          TEXT NOT NULL,
    started_at      TIMESTAMPTZ NOT NULL,
    completed_at    TIMESTAMPTZ,
    CONSTRAINT ck_reconciliation_period
        CHECK (period_end > period_start)
);

CREATE TABLE wallet.reconciliation_items (
    run_id          UUID NOT NULL,
    external_ref    TEXT NOT NULL,
    internal_ref    UUID,
    expected_minor  BIGINT,
    observed_minor  BIGINT,
    currency_code   CHAR(3) NOT NULL,
    category        TEXT NOT NULL,
    status          TEXT NOT NULL,
    resolution_ref  UUID,
    CONSTRAINT pk_reconciliation_items PRIMARY KEY (run_id, external_ref),
    CONSTRAINT fk_reconciliation_item_run
        FOREIGN KEY (run_id)
        REFERENCES wallet.reconciliation_runs (id)
        ON DELETE RESTRICT
);

CREATE INDEX ix_reconciliation_items_internal_ref
    ON wallet.reconciliation_items (internal_ref)
    WHERE internal_ref IS NOT NULL;

-- A posted transaction must have at least two entries, one currency, matching
-- account currencies, and equal debit/credit totals. This deferred constraint
-- permits all entries to be inserted before the transaction is posted.
CREATE FUNCTION wallet.assert_posted_transaction_balanced()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_transaction_id UUID;
    v_status TEXT;
    v_entry_count BIGINT;
    v_currency_count BIGINT;
    v_debits NUMERIC;
    v_credits NUMERIC;
    v_account_currency_mismatches BIGINT;
BEGIN
    IF TG_TABLE_NAME = 'ledger_transactions' THEN
        v_transaction_id := NEW.id;
    ELSIF TG_OP = 'DELETE' THEN
        v_transaction_id := OLD.transaction_id;
    ELSE
        v_transaction_id := NEW.transaction_id;
    END IF;

    SELECT status
      INTO v_status
      FROM wallet.ledger_transactions
     WHERE id = v_transaction_id;

    IF v_status IS DISTINCT FROM 'posted' THEN
        RETURN NULL;
    END IF;

    SELECT COUNT(*),
           COUNT(DISTINCT currency_code),
           COALESCE(SUM(amount_minor) FILTER (WHERE side = 'debit'), 0),
           COALESCE(SUM(amount_minor) FILTER (WHERE side = 'credit'), 0)
      INTO v_entry_count, v_currency_count, v_debits, v_credits
      FROM wallet.ledger_entries
     WHERE transaction_id = v_transaction_id;

    SELECT COUNT(*)
      INTO v_account_currency_mismatches
      FROM wallet.ledger_entries e
      JOIN wallet.accounts a ON a.id = e.account_id
     WHERE e.transaction_id = v_transaction_id
       AND e.currency_code <> a.currency_code;

    IF v_entry_count < 2
       OR v_currency_count <> 1
       OR v_debits <> v_credits
       OR v_account_currency_mismatches <> 0 THEN
        RAISE EXCEPTION
            'Posted ledger transaction % violates double-entry invariants',
            v_transaction_id
            USING ERRCODE = '23514';
    END IF;

    RETURN NULL;
END;
$$;

CREATE CONSTRAINT TRIGGER ct_ledger_entries_balanced
AFTER INSERT OR UPDATE OR DELETE ON wallet.ledger_entries
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION wallet.assert_posted_transaction_balanced();

CREATE CONSTRAINT TRIGGER ct_ledger_transaction_balanced
AFTER UPDATE ON wallet.ledger_transactions
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION wallet.assert_posted_transaction_balanced();

-- Posted ledger entries and transactions are immutable. Corrections use a
-- separately posted reversal/compensating transaction.
CREATE FUNCTION wallet.reject_posted_entry_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_transaction_id UUID;
    v_status TEXT;
BEGIN
    IF TG_OP = 'INSERT' THEN
        v_transaction_id := NEW.transaction_id;
    ELSE
        v_transaction_id := OLD.transaction_id;
    END IF;

    SELECT status
      INTO v_status
      FROM wallet.ledger_transactions
     WHERE id = v_transaction_id;

    IF v_status = 'posted' THEN
        RAISE EXCEPTION 'Posted ledger entries are immutable'
            USING ERRCODE = '55000';
    END IF;

    IF TG_OP = 'UPDATE' AND NEW.transaction_id <> OLD.transaction_id THEN
        SELECT status
          INTO v_status
          FROM wallet.ledger_transactions
         WHERE id = NEW.transaction_id;
        IF v_status = 'posted' THEN
            RAISE EXCEPTION 'Entries cannot be added to a posted ledger transaction'
                USING ERRCODE = '55000';
        END IF;
    END IF;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_reject_posted_entry_mutation
BEFORE INSERT OR UPDATE OR DELETE ON wallet.ledger_entries
FOR EACH ROW
EXECUTE FUNCTION wallet.reject_posted_entry_mutation();

CREATE FUNCTION wallet.reject_posted_transaction_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.status = 'posted' THEN
        RAISE EXCEPTION 'Posted ledger transactions are immutable'
            USING ERRCODE = '55000';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_reject_posted_transaction_mutation
BEFORE UPDATE OR DELETE ON wallet.ledger_transactions
FOR EACH ROW
EXECUTE FUNCTION wallet.reject_posted_transaction_mutation();

COMMENT ON SCHEMA wallet IS
    'Financial source of truth. Real-money operations remain disabled until GATE-002 approvals.';
COMMENT ON TABLE wallet.balance_projections IS
    'Rebuildable projection only; never the source of truth for monetary balances.';
COMMENT ON TABLE platform.webhook_inbox IS
    'Stores payload hashes only; raw webhook bodies are intentionally not persisted by this migration.';

COMMIT;
