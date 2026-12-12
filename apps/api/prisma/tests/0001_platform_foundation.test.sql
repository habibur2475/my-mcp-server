-- Run with psql after applying 0001_platform_foundation.sql:
--   psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/api/prisma/tests/0001_platform_foundation.test.sql
-- This script is self-contained and rolls back all fixtures. It is NOT execution evidence
-- until run against the target PostgreSQL major version and its output is attached.

\set ON_ERROR_STOP on
BEGIN;

INSERT INTO wallet.accounts
    (id, owner_user_id, owner_organization_id, currency_code, status, created_at)
VALUES
    ('10000000-0000-4000-8000-000000000001',
     '10000000-0000-4000-8000-000000000101', NULL, 'USD', 'active', now());

DO $
BEGIN
    BEGIN
        INSERT INTO wallet.accounts
            (id, owner_user_id, owner_organization_id, currency_code, status, created_at)
        VALUES
            ('10000000-0000-4000-8000-000000000002',
             '10000000-0000-4000-8000-000000000102',
             '10000000-0000-4000-8000-000000000202', 'USD', 'active', now());
        RAISE EXCEPTION 'Expected exactly-one-owner constraint failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;

    BEGIN
        INSERT INTO wallet.ledger_transactions
            (id, idempotency_scope, idempotency_key, reference_type, reference_id,
             status, created_at, posted_at)
        VALUES
            ('20000000-0000-4000-8000-000000000099',
             'test:direct-post', 'direct-post-001', 'test',
             '30000000-0000-4000-8000-000000000099', 'posted', now(), now());
        RAISE EXCEPTION 'Expected draft-only transaction creation failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$;

INSERT INTO wallet.ledger_transactions
    (id, idempotency_scope, idempotency_key, reference_type, reference_id,
     status, created_at, posted_at)
VALUES
    ('20000000-0000-4000-8000-000000000001',
     'test:balanced', 'balanced-001', 'test', '30000000-0000-4000-8000-000000000001',
     'draft', now(), NULL);

INSERT INTO wallet.ledger_entries
    (entry_id, transaction_id, account_id, side, amount_minor, currency_code, created_at)
VALUES
    ('40000000-0000-4000-8000-000000000001',
     '20000000-0000-4000-8000-000000000001',
     '10000000-0000-4000-8000-000000000001', 'debit', 1250, 'USD', now()),
    ('40000000-0000-4000-8000-000000000002',
     '20000000-0000-4000-8000-000000000001',
     '10000000-0000-4000-8000-000000000001', 'credit', 1250, 'USD', now());

UPDATE wallet.ledger_transactions
   SET status = 'posted', posted_at = now()
 WHERE id = '20000000-0000-4000-8000-000000000001';

SET CONSTRAINTS ALL IMMEDIATE;

DO $
BEGIN
    BEGIN
        UPDATE wallet.accounts
           SET currency_code = 'EUR'
         WHERE id = '10000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected wallet account identity immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;
END;
$;

DO $
BEGIN
    BEGIN
        UPDATE wallet.ledger_entries
           SET memo = 'must-not-change'
         WHERE entry_id = '40000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected posted-entry immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;
END;
$$;

DO $$
BEGIN
    BEGIN
        INSERT INTO platform.webhook_inbox
            (provider_code, provider_event_id, received_at, payload_hash, state, attempt_count)
        VALUES
            ('test-provider', 'evt-duplicate', now(), decode(repeat('00', 32), 'hex'), 'received', 0),
            ('test-provider', 'evt-duplicate', now(), decode(repeat('00', 32), 'hex'), 'received', 0);
        RAISE EXCEPTION 'Expected webhook deduplication failure';
    EXCEPTION
        WHEN unique_violation THEN NULL;
    END;
END;
$$;

DO $$
BEGIN
    BEGIN
        INSERT INTO platform.idempotency_keys
            (scope, key, request_hash, status, created_at, expires_at)
        VALUES
            ('test:operation', 'same-key', decode(repeat('11', 32), 'hex'), 'completed', now(), now() + interval '1 day'),
            ('test:operation', 'same-key', decode(repeat('22', 32), 'hex'), 'completed', now(), now() + interval '1 day');
        RAISE EXCEPTION 'Expected idempotency primary-key failure';
    EXCEPTION
        WHEN unique_violation THEN NULL;
    END;
END;
$$;

DO $
BEGIN
    BEGIN
        INSERT INTO wallet.ledger_transactions
            (id, idempotency_scope, idempotency_key, reference_type, reference_id,
             status, created_at, posted_at)
        VALUES
            ('20000000-0000-4000-8000-000000000003',
             'test:currency-mismatch', 'currency-mismatch-001', 'test',
             '30000000-0000-4000-8000-000000000003', 'draft', now(), NULL);

        INSERT INTO wallet.ledger_entries
            (entry_id, transaction_id, account_id, side, amount_minor, currency_code, created_at)
        VALUES
            ('40000000-0000-4000-8000-000000000004',
             '20000000-0000-4000-8000-000000000003',
             '10000000-0000-4000-8000-000000000001', 'debit', 100, 'EUR', now()),
            ('40000000-0000-4000-8000-000000000005',
             '20000000-0000-4000-8000-000000000003',
             '10000000-0000-4000-8000-000000000001', 'credit', 100, 'EUR', now());

        UPDATE wallet.ledger_transactions
           SET status = 'posted', posted_at = now()
         WHERE id = '20000000-0000-4000-8000-000000000003';

        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'Expected account currency mismatch failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$;

DO $
BEGIN
    BEGIN
        INSERT INTO wallet.ledger_transactions
            (id, idempotency_scope, idempotency_key, reference_type, reference_id,
             status, created_at, posted_at)
        VALUES
            ('20000000-0000-4000-8000-000000000002',
             'test:unbalanced', 'unbalanced-001', 'test',
             '30000000-0000-4000-8000-000000000002', 'draft', now(), NULL);

        INSERT INTO wallet.ledger_entries
            (entry_id, transaction_id, account_id, side, amount_minor, currency_code, created_at)
        VALUES
            ('40000000-0000-4000-8000-000000000003',
             '20000000-0000-4000-8000-000000000002',
             '10000000-0000-4000-8000-000000000001', 'debit', 100, 'USD', now());

        UPDATE wallet.ledger_transactions
           SET status = 'posted', posted_at = now()
         WHERE id = '20000000-0000-4000-8000-000000000002';

        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'Expected unbalanced-ledger constraint failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$$;

ROLLBACK;
