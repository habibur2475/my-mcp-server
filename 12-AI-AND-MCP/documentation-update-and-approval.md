# Documentation Update and Approval

## Canonical ownership
Each topic has one canonical document identified in MASTER_INDEX.md. Other documents should link to it.

## Update triggers
Update documentation when requirements, UI routes, API contracts, schemas, permissions, money flows, integrations, operational behavior or release status changes.

## Workflow
1. Draft the change with context and rationale.
2. Mark it Proposed until approved.
3. Review impacted documents and links.
4. Obtain the appropriate product/technical/security/finance approval.
5. Update ADR and change history where significant.
6. Verify links, examples and consistency with code/tests.

AI agents may draft changes but must not silently turn a proposal into an approved decision. MCP write access should require explicit user approval and preserve Git history.