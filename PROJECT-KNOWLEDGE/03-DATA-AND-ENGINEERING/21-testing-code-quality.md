<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২১ | Preserved verbatim -->

২১. টেস্টিং ও কোড কোয়ালিটি
Test pyramid Phase 0/1: TypeScript unit (Vitest/Jest) → integration (Testcontainers) → contract (OpenAPI/events/adapter fakes) → E2E (Playwright) → load (k6) → visual/accessibility checks; Go/Python test tools only after that service is approved।
Coverage গেট: Core Logic ≥ 80%; Critical Flow (Payment, Auth, Order, Wallet) ≥ 95%।
Pre-commit/CI: ESLint, Prettier, TypeScript strict, generated-client drift, migration lint, secret/dependency scan and Conventional Commits; add language-specific linters only with an approved Go/Python service।
Definition of Done: টেস্ট + Doc + Accessibility Check + Performance Budget + Security Review।
