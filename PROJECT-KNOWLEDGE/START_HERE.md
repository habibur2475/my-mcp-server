# Project Knowledge — Start Here

This folder contains the English, topic-organized edition of the living source document **PROJECT_CONTEXT.md Version 4.2**.

> **Current review snapshot:** Uploaded `Documentation v4.0 (1).pdf` (117 pages; internal title/version `PROJECT_CONTEXT.md v4.2`) is the source used for the current section-by-section pass. The checked-in `Documentation v4.0.docx` is an earlier repository reference snapshot. The [Google Docs source](https://docs.google.com/document/d/1ZwWcMNTSsKBsaYClDsspJM9d9GQLNaWj7BirE1ADqxM/edit) remains the living source pointer; its current contents were not independently fetched during this pass.

## Developer handoff

- [Developer Production Readiness Handoff](09-IMPLEMENTATION-CLOSURE/03-developer-production-readiness-handoff.md) — the actionable checklist for the developer. Current status: handoff ready; production approval remains open.

## Current audit status

The documentation has a substantial English baseline and a recorded structural audit. It is **not yet fully implementation-ready**. Read the [Documentation Completion and Implementation Readiness](DOCUMENTATION-READINESS.md) overview and the [Source Reconciliation Report](00-SOURCE-RECONCILIATION.md) before treating any requirement as approved. Open decisions, external evidence gates and implementation evidence are explicitly tracked.

## Current detailed specifications

The following cross-cutting specifications have been added and are linked from the [Master Index](MASTER_INDEX.md):

- [Domain Boundaries and Data Ownership](02-ARCHITECTURE/03-domain-boundaries-and-ownership.md)
- [Database Table-Level Specification Register](05-DATA-ENGINEERING/06-table-level-schema-specification-register.md)
- [API, Event and Webhook Contracts](05-DATA-ENGINEERING/05-api-event-webhook-contract-register.md)
- [Wallet, Finance and Revenue Controls](05-DATA-ENGINEERING/07-wallet-finance-and-revenue-controls.md)
- [Authorization and Access Control](06-PLATFORM-SYSTEMS/06-authorization-access-control-specification.md)
- [Launch Compliance and Privacy Evidence](06-PLATFORM-SYSTEMS/07-launch-compliance-and-privacy-evidence-register.md)
- [Organization, HRMS and LMS Conditional Workflows](04-MODULES/04-organization-hrms-lms-conditional-workflows.md)
- [Trust & Safety, Moderation and Appeals](04-MODULES/05-trust-safety-moderation-and-appeals.md)
- [UI State and Acceptance Tests](07-IMPLEMENTATION/02-ui-state-and-acceptance-test-specification.md)
- [Production Operations, DR and Capacity](07-IMPLEMENTATION/03-production-operations-dr-and-capacity-specification.md)
- [Implementation Closure Pack — Decisions and Approval Records](09-IMPLEMENTATION-CLOSURE/01-decisions-and-approval-pack.md)
- [Acceptance and Evidence Matrix](09-IMPLEMENTATION-CLOSURE/02-acceptance-and-evidence-matrix.md)

These documents define requirements and evidence gates. The implementation closure pack adds proposed SQL, OpenAPI and event-schema artifacts plus approval/test records. It does not claim complete 152-table DDL, executed tests, legal/provider approval or production readiness.

## How to use this documentation

1. Start with [Project Overview](01-FOUNDATION/01-project-overview.md).
2. Review [Design Principles](01-FOUNDATION/02-design-principles.md).
3. Read the [Technology Stack and Architecture](02-ARCHITECTURE/01-technology-stack-and-architecture.md).
4. Use the [Master Index](MASTER_INDEX.md) to navigate the documentation.
5. Use [Documentation Readiness](DOCUMENTATION-READINESS.md) to see what is complete, what remains open, and what must be approved before implementation.

## Translation and fidelity policy

- English is the documentation language; standard product and technical terms are retained.
- Requirements, numbers, examples, decisions, caveats, and cross-references are translated without intentionally changing their meaning.
- Assumptions remain assumptions. Open decisions remain open; they are not filled with guesses.
- Section numbering follows the source document wherever practical.
- New technical decisions require evidence and a documented decision; do not silently replace source decisions.

## Source

- Original file: [Documentation v4.0.docx](../Documentation%20v4.0.docx)
- Internal document title/version: PROJECT_CONTEXT.md Version 4.2
