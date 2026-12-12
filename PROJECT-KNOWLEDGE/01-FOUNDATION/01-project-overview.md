# 01. Project Overview

## Goal

Build one website that brings together social media, quizzes, forums, e-commerce, a job marketplace, stock media, a messaging system, blogs, and various tools. The entire ecosystem should work through one account, one wallet, one notification system, and one search experience—similar in breadth to the ecosystems offered by Facebook and Google.

## Key decisions

1. **Do not attempt to complete all modules at once.** Building all modules to 100% from the beginning is risky. Build the Platform Core first, then deliver modules incrementally according to the roadmap in the source document.
2. **Walking Skeleton:** In Phase 0, prove a thin end-to-end flow—sign-up → profile → post → feed → notification—using only the core stack:
   - Next.js
   - NestJS modular monolith
   - PostgreSQL (local Docker; Cloud SQL in the deployed GCP environment)
   - Managed OIDC
   - CI/CD and one development deployment

   Redis, Go/Python, OpenSearch, Temporal, ClickHouse, and similar components are not Phase 0 gates. Do not add them without a concrete feature, metric, and acceptance test.
3. **Definition of Done:** A feature is deployed, its tests pass, it is visible in monitoring, and rollback works.
4. **Defer optional infrastructure in Phases 0/1.** Do not run Redis, Go/Python/ML, pgvector, OpenSearch, Temporal, ClickHouse, Kafka/NATS, self-hosted analytics/observability, Argo CD, React Native, or Mux in these phases. Before adding any of them, document the feature trigger, measurable acceptance criterion, and an Architecture Decision Record (ADR). Keep contract tests/fake adapters for Ports that are actually used. If an event bus becomes necessary, GCP Pub/Sub is the default; reconsider Kafka/NATS only when measured limits or a portability requirement justify it.
5. **ADR for technology choices:** Each tool selection must have a short Architecture Decision Record explaining why it was selected, what alternatives were considered, and under what conditions it should be replaced.
6. **Start with a modular monolith, not microservices.** Use NestJS initially. Extract a separate Go/Python service only where a demonstrated performance or ML requirement justifies it.
7. **E-commerce and payments:** Define a PaymentPort, but do not lock in a payment processor yet. Select the first provider only after checking the launch country, merchant entity, onboarding eligibility, payout coverage, fees, and local compliance. Keep the provider behind an adapter. Do not store raw card numbers or CVV in the platform database or server.
8. **One ecosystem across the modules:** Social, Messenger, Quiz, Forum, E-Commerce, Jobs, Stock Media, Blog, and Tools should share one Account, Wallet, Subscription, Search, and Notification system (see Section 26).
9. **Content-focused modules:**
   - Stock Media: an asset marketplace inspired by services such as Freepik and Adobe Stock (Section 13).
   - Blog: a publishing platform with writer earnings, inspired by Medium and Substack (Section 15).
10. **International-first:** English is the default language; other languages are optional (Section 23).
11. **Replaceable by design:** Ports & Adapters and a Module Manifest should make tools, services, and modules easier to replace, add, or remove (Sections 24–25).
12. **Revenue and economy:** Freemium/subscriptions, commissions, ads, wallet, credits, and payouts (Sections 27–28).
13. **User-generated content:** Use layered roles and permissions (Section 29).
14. **UX and brand:** Dynamic Navigation (Section 30), Branding and Color System (Section 31), Native Ads (Section 32), Additional Systems (Section 33), Roadmap (Section 34), and Risks (Section 35).

## Scope note

The source describes the platform as having “eight modules” but its enumerated list contains nine names: Social, Messenger, Quiz, Forum, E-Commerce, Jobs, Stock Media, Blog, and Tools. The inconsistency is retained verbatim in meaning; this translation does not silently remove a named capability or decide the canonical module count. See the architecture decision register before implementation.

## Source provenance

Translated against the uploaded **Documentation v4.0 (1).pdf**, whose internal title is **PROJECT_CONTEXT.md Version 4.2** (117 pages). The filename and internal version label differ; the internal title is recorded without renaming the source.
