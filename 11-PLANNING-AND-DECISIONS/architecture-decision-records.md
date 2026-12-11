# Architecture Decision Records

Record significant product, architecture, security, data and vendor decisions.

## Template
### ADR-NNN: Title
- Status: Proposed / Accepted / Rejected / Superseded
- Date and owner:
- Context/problem:
- Decision drivers:
- Options considered:
- Decision and rationale:
- Positive/negative consequences:
- Security, privacy and operations impact:
- Migration/rollback:
- Validation evidence:
- Related documents:

## Initial candidates
- Modular monolith first; extract services only with evidence.
- Minimal global roles plus scoped permissions and attributes.
- Double-entry ledger for monetary accounting.
- Treat scale figures as goals until load-tested.
- Repository is documentation source of truth.

Do not silently convert proposals into accepted decisions.