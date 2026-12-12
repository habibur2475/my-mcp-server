# Freelance Marketplace Module

**Document status:** Draft — initial scope charter  
**Approval status:** Not approved  
**Owner:** To be assigned  
**Related documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md), [Jobs Module](05-jobs.md), [Creator Economy](13-creator-economy.md), [Ledger and Wallet](../06-FINANCE-AND-ECONOMY/02-ledger-and-wallet.md)

---

## 1. Purpose

Define a trusted marketplace where clients can discover independent professionals, publish project requirements, engage freelancers, manage delivery, and complete eligible payments through the platform's approved financial processes.

This is an initial scope charter, not a complete or approved marketplace specification.

## 2. Proposed Scope

The module may cover:

- Freelancer profiles, skills, portfolios, service listings, and availability.
- Client accounts and project briefs.
- Search, filtering, discovery, and matching.
- Proposals, quotations, invitations, and negotiation records.
- Contracts, milestones, deliverables, revisions, and acceptance.
- Project communication through the shared messaging capability.
- Reviews, reputation, work history, and dispute workflows.
- Marketplace fees and transaction records through Finance and Economy.
- Client and freelancer dashboards.

## 3. Domain Boundaries

- Freelance Marketplace owns service listings, project briefs, proposals, contract workflow, milestones, delivery records, and marketplace reputation.
- Jobs owns employment vacancies, applications, and recruitment workflows. Employment and independent contracting must not be conflated.
- Messaging owns or provides the conversation capability; this module must not implement a second messaging transport.
- Finance and Economy owns the ledger, payment records, refunds, fees, settlement, and payout execution.
- Identity, organizations, permissions, media, search, and notifications are shared platform capabilities.
- Creator Economy may reference a freelancer's creator profile or paid content, but must not duplicate contract and milestone ownership.

## 4. Primary Actors

Potential actors include clients, freelancers, agency or team managers, reviewers, support agents, dispute reviewers, and administrators. Exact roles and permissions require a separate authorization specification.

## 5. Business Rules Requiring Specification

The full document must define:

- Freelancer onboarding, profile verification, eligibility, and suspension.
- Service listing review, prohibited services, availability, and revisions.
- Project posting, proposal limits, selection, and cancellation.
- Contract formation, scope changes, milestones, delivery, and acceptance.
- Revision limits, late delivery, non-delivery, and cancellation outcomes.
- Dispute evidence, review, appeal, and resolution authority.
- Reviews, reputation integrity, fraud prevention, and manipulation controls.
- Fees, refunds, taxes, payment-provider constraints, and payout eligibility.
- Intellectual property, licensing, confidentiality, and portfolio-use rights.
- Client/freelancer privacy, data retention, and communication records.
- Accessibility, localization, abuse reporting, and customer support.

Escrow, custody of funds, or guaranteed payment protection must not be promised until legal, provider, and operational feasibility is confirmed.

## 6. Required Integrations

- Platform Core: identity, authorization, organizations, search, messaging, media, and notifications.
- Finance and Economy: payment status, ledger postings, refunds, fees, reconciliation, and payouts.
- Jobs: optional professional profile and skill references, without merging employment and freelance contracts.
- Creator Economy: optional portfolio and creator-content references.
- Trust and Safety: reports, moderation, fraud signals, and dispute escalation.

## 7. Non-Goals

Unless separately approved, this charter does not establish employment placement, legal representation, guaranteed earnings, escrow custody, or automatic dispute decisions.

## 8. Acceptance Criteria for the Full Specification

The complete specification must define end-to-end client and freelancer journeys, permission matrices, listing and contract states, data models, APIs, events, financial integration, dispute controls, security, tests, and measurable acceptance criteria.

---

**Next step:** Draft and review the complete Freelance Marketplace specification before implementation.
