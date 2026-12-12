# Learning Module

**Document status:** Draft — initial scope charter  
**Approval status:** Not approved  
**Owner:** To be assigned  
**Related documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md), [Quiz Module](02-quiz.md), [Jobs Module](05-jobs.md), [Freelance Marketplace](12-freelance-marketplace.md)

---

## 1. Purpose

Define the learning domain that enables people and organizations to create, deliver, discover, and complete structured learning experiences within the unified platform.

This is an initial scope charter. It establishes boundaries for a future complete specification; it does not finalize product rules, pricing, credentials, or implementation choices.

## 2. Proposed Scope

The Learning Module may cover:

- Courses, programs, learning paths, and structured curricula.
- Lessons and learning materials in supported media formats.
- Instructor, learner, and organization participation.
- Course discovery, enrolment, access eligibility, and learning progress.
- Assessments and quizzes through integration with the Quiz capability.
- Completion records and certificates or credentials where eligibility and verification rules are defined.
- Learner dashboards, saved learning, and progress reporting.
- Course reviews, feedback, and quality controls.
- Paid and free learning offers, subject to the approved finance and commerce rules.

## 3. Domain Boundaries

- Learning owns course structure, lesson organization, enrolment, learning progress, and completion records.
- Quiz owns assessment delivery, question banks, scoring rules, and assessment attempts; Learning may consume assessment outcomes through a defined contract.
- Identity and authorization remain owned by Platform Core.
- Media storage and delivery remain shared platform services.
- Payments, refunds, commissions, wallet entries, and payouts remain owned by Finance and Economy.
- Job and freelance modules may reference verified skills or credentials but must not directly modify learning records.
- Creator publishing and digital-asset sales must integrate through documented contracts rather than duplicate Learning ownership.

## 4. Primary Actors

Potential actors include learners, instructors, course authors, organization learning managers, reviewers, and platform administrators. Their permissions and eligibility rules must be specified before implementation.

## 5. Business Rules Requiring Specification

The full document must define:

- Course publication, review, revision, unpublishing, and archival.
- Enrolment eligibility, capacity, access duration, cancellation, and refunds.
- Free, paid, sponsored, and organization-provided learning access.
- Progress calculation, completion criteria, retakes, and expiry.
- Assessment integration and result verification.
- Certificate issuance, revocation, validation, and fraud prevention.
- Instructor eligibility, content ownership, licensing, and revenue allocation.
- Reviews, reporting, moderation, and appeals.
- Accessibility, localization, captions, and supported content formats.
- Data retention, learner privacy, and export/deletion behaviour.

No certificate, accreditation, or employment outcome should be represented as officially recognized unless the relevant authority and evidence support that claim.

## 6. Required Integrations

- Platform Core: identity, permissions, organizations, search, notifications, and media.
- Quiz: assessments and scoring.
- Finance and Economy: catalogue pricing, payment status, refunds, commissions, and eligible payouts.
- Jobs and Freelance Marketplace: optional skills and credential references.
- Analytics: learning activity and outcome reporting with appropriate privacy controls.

## 7. Non-Goals

Unless separately approved, this module charter does not establish a full school/university administration system, official accreditation service, proctoring system, or guaranteed employment service.

## 8. Acceptance Criteria for the Full Specification

The complete module specification must include user journeys, roles and permissions, page catalogue, business rules, data ownership, APIs, events, failure cases, moderation, privacy, analytics, tests, and measurable acceptance criteria.

---

**Next step:** Draft and review the complete Learning Module specification before implementation.
