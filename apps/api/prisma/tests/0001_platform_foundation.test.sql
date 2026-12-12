-- Run only against a disposable PostgreSQL database after applying:
--   psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/api/prisma/migrations/20261212000100_platform_foundation/migration.sql
--   psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/api/prisma/migrations/20261212000200_domain_catalog/migration.sql
-- Then run:
--   psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f apps/api/prisma/tests/0001_platform_foundation.test.sql
-- This fixture rolls back its data. It is NOT execution evidence until a real run is attached.

\set ON_ERROR_STOP on
BEGIN;

INSERT INTO wallet.accounts
    (id, owner_user_id, owner_organization_id, currency_code, status, created_at)
VALUES
    ('10000000-0000-4000-8000-000000000001',
     '10000000-0000-4000-8000-000000000101', NULL, 'USD', 'active', now());

DO $test$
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
        INSERT INTO wallet.accounts
            (id, owner_user_id, owner_organization_id, currency_code, status, created_at)
        VALUES
            ('10000000-0000-4000-8000-000000000003',
             NULL, NULL, 'USD', 'active', now());
        RAISE EXCEPTION 'Expected at-least-one-owner constraint failure';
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
$test$;

INSERT INTO wallet.ledger_transactions
    (id, idempotency_scope, idempotency_key, reference_type, reference_id,
     status, created_at, posted_at)
VALUES
    ('20000000-0000-4000-8000-000000000001',
     'test:balanced', 'balanced-001', 'test',
     '30000000-0000-4000-8000-000000000001', 'draft', now(), NULL);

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

DO $test$
BEGIN
    BEGIN
        UPDATE wallet.accounts
           SET currency_code = 'EUR'
         WHERE id = '10000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected wallet account identity immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    BEGIN
        UPDATE wallet.ledger_entries
           SET memo = 'must-not-change'
         WHERE entry_id = '40000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected posted-entry immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    BEGIN
        DELETE FROM wallet.ledger_entries
         WHERE entry_id = '40000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected posted-entry delete immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    BEGIN
        INSERT INTO wallet.ledger_entries
            (entry_id, transaction_id, account_id, side, amount_minor, currency_code, created_at)
        VALUES
            ('40000000-0000-4000-8000-000000000006',
             '20000000-0000-4000-8000-000000000001',
             '10000000-0000-4000-8000-000000000001', 'debit', 1250, 'USD', now());
        RAISE EXCEPTION 'Expected insert into posted transaction to fail';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    BEGIN
        UPDATE wallet.accounts
           SET owner_user_id = '10000000-0000-4000-8000-000000000111'
         WHERE id = '10000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected wallet account owner immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;
END;
$test$;

DO $test$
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

    BEGIN
        INSERT INTO platform.idempotency_keys
            (scope, "key", request_hash, status, created_at, expires_at)
        VALUES
            ('test:operation', 'same-key', decode(repeat('11', 32), 'hex'), 'completed', now(), now() + interval '1 day'),
            ('test:operation', 'same-key', decode(repeat('22', 32), 'hex'), 'completed', now(), now() + interval '1 day');
        RAISE EXCEPTION 'Expected idempotency primary-key failure';
    EXCEPTION
        WHEN unique_violation THEN NULL;
    END;
END;
$test$;

DO $test$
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

        RAISE EXCEPTION 'Expected account currency mismatch failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$test$;

DO $test$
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

        RAISE EXCEPTION 'Expected unbalanced-ledger constraint failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$test$;

DO $test$
BEGIN
    INSERT INTO wallet.ledger_transactions
        (id, idempotency_scope, idempotency_key, reference_type, reference_id,
         status, created_at, posted_at)
    VALUES
        ('20000000-0000-4000-8000-000000000004',
         'test:draft-delete', 'draft-delete-001', 'test',
         '30000000-0000-4000-8000-000000000004', 'draft', now(), NULL);

    DELETE FROM wallet.ledger_transactions
     WHERE id = '20000000-0000-4000-8000-000000000004';

    IF EXISTS (
        SELECT 1 FROM wallet.ledger_transactions
         WHERE id = '20000000-0000-4000-8000-000000000004'
    ) THEN
        RAISE EXCEPTION 'Expected draft transaction delete to succeed';
    END IF;
END;
$test$;

DO $test$
BEGIN
    BEGIN
        INSERT INTO wallet.reconciliation_items
            (run_id, external_ref, currency_code, category, status)
        VALUES
            ('50000000-0000-4000-8000-000000000099',
             'missing-run-item', 'USD', 'test', 'unmatched');
        RAISE EXCEPTION 'Expected reconciliation run foreign-key failure';
    EXCEPTION
        WHEN foreign_key_violation THEN NULL;
    END;
END;
$test$;


DO $test$
BEGIN
    INSERT INTO wallet.ledger_transactions
        (id, idempotency_scope, idempotency_key, reference_type, reference_id,
         status, created_at, posted_at)
    VALUES
        ('20000000-0000-4000-8000-000000000005',
         'test:immutable-entry', 'immutable-entry-001', 'test',
         '30000000-0000-4000-8000-000000000005', 'draft', now(), NULL);

    INSERT INTO wallet.ledger_entries
        (entry_id, transaction_id, account_id, side, amount_minor, currency_code, created_at)
    VALUES
        ('40000000-0000-4000-8000-000000000007',
         '20000000-0000-4000-8000-000000000005',
         '10000000-0000-4000-8000-000000000001', 'debit', 50, 'USD', now());

    BEGIN
        UPDATE wallet.ledger_entries
           SET memo = 'not-allowed'
         WHERE entry_id = '40000000-0000-4000-8000-000000000007';
        RAISE EXCEPTION 'Expected draft-entry update to fail';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    BEGIN
        DELETE FROM wallet.ledger_entries
         WHERE entry_id = '40000000-0000-4000-8000-000000000007';
        RAISE EXCEPTION 'Expected draft-entry delete to fail';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;
END;
$test$;

DO $test$
BEGIN
    INSERT INTO commerce.inventory_movements
        (id, store_id, warehouse_id, variant_id, quantity_delta, reason,
         reference_type, reference_id, occurred_at)
    VALUES
        ('60000000-0000-4000-8000-000000000001',
         '61000000-0000-4000-8000-000000000001',
         '62000000-0000-4000-8000-000000000001',
         '63000000-0000-4000-8000-000000000001',
         1, 'test', 'test', '64000000-0000-4000-8000-000000000001', now());

    BEGIN
        UPDATE commerce.inventory_movements
           SET quantity_delta = 2
         WHERE id = '60000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected inventory movement immutability failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;

    INSERT INTO platform.audit_logs
        (occurred_at, event_id, action, target_type, details_json)
    VALUES
        (now(), '70000000-0000-4000-8000-000000000001',
         'test', 'test', '{}'::jsonb);

    BEGIN
        UPDATE platform.audit_logs
           SET action = 'changed'
         WHERE event_id = '70000000-0000-4000-8000-000000000001';
        RAISE EXCEPTION 'Expected audit log append-only failure';
    EXCEPTION
        WHEN object_not_in_prerequisite_state THEN NULL;
    END;
END;
$test$;

DO $test$
BEGIN
    INSERT INTO billing.subscriptions
        (id, owner_user_id, owner_organization_id, plan_id, status,
         current_period_start, current_period_end)
    VALUES
        ('80000000-0000-4000-8000-000000000001',
         '81000000-0000-4000-8000-000000000001', NULL,
         '82000000-0000-4000-8000-000000000001', 'active',
         now(), now() + interval '1 month');

    BEGIN
        INSERT INTO billing.subscriptions
            (id, owner_user_id, owner_organization_id, plan_id, status,
             current_period_start, current_period_end)
        VALUES
            ('80000000-0000-4000-8000-000000000002',
             NULL, NULL, '82000000-0000-4000-8000-000000000001', 'active',
             now(), now() + interval '1 month');
        RAISE EXCEPTION 'Expected subscription exactly-one-owner check failure';
    EXCEPTION
        WHEN check_violation THEN NULL;
    END;
END;
$test$;

ROLLBACK;
