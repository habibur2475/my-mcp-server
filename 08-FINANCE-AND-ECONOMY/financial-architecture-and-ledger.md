# Financial Architecture and Ledger

Every monetary movement must be traceable, authorized, balanced and auditable. The ledger is the financial source of truth; wallet views must derive from controlled ledger state, not arbitrary balance edits.

Define chart of accounts, account ownership, double-entry journal entries, debit/credit invariants, currency precision, pending/available/reserved/settled balances, immutable posted entries, reversals/adjustments, transaction references, idempotency, reconciliation and audit.

Controls: atomic balanced posting; no direct balance mutation; duplicate callback protection; privileged approval; provider reconciliation; restricted access. Test balance invariants, concurrency, idempotency, reversals, partial refunds and reconciliation.