# 05. Monorepo Structure

## 5.1 Principles and decisions

A monorepo is one repository/workspace for source code, contracts, and tooling. It does not mean that everything must run in one process or be deployed as one service.

- In Phases 0–1, use a NestJS Modular Monolith. The Platform Kernel and domain modules live in apps/api, with strict module boundaries from the beginning.
- Do not scaffold Go/Python services or a mobile app on day one. Add a separate runtime/service only when latency/SLO, concurrency, throughput, or ML needs are demonstrated by metrics, and after an ADR, contract tests, and a data-ownership plan.
- Use pnpm workspaces + Turborepo. Give apps and packages separate build, lint, typecheck, and test targets. Verify repository-wide dependency boundaries in CI.

## 5.2 Initial structure (Phase 0/1)

```text
super-platform/
├─ apps/
│  ├─ web/
│  │  └─ src/
│  │     ├─ app/
│  │     │  ├─ (public)/
│  │     │  ├─ (auth)/
│  │     │  └─ (shell)/
│  │     │     ├─ layout.tsx
│  │     │     ├─ social/
│  │     │     ├─ quiz/
│  │     │     ├─ forum/
│  │     │     ├─ shop/
│  │     │     ├─ jobs/
│  │     │     ├─ stock/
│  │     │     ├─ blog/
│  │     │     └─ tools/
│  │     └─ features/<module>/
│  └─ api/
│     └─ src/
│        ├─ main.ts
│        ├─ worker.main.ts
│        ├─ app.module.ts
│        ├─ kernel/
│        │  ├─ identity/
│        │  ├─ access-control/
│        │  ├─ wallet-billing/
│        │  ├─ entitlements/
│        │  ├─ notifications/
│        │  ├─ search/
│        │  ├─ media/
│        │  ├─ eventing/
│        │  └─ module-registry/
│        └─ modules/
│           ├─ social/
│           ├─ quiz/
│           ├─ forum/
│           ├─ commerce/
│           ├─ jobs/
│           ├─ stock-media/
│           ├─ blog/
│           └─ tools/
├─ packages/
│  ├─ contracts/
│  │  ├─ openapi/
│  │  ├─ events/
│  │  └─ module-manifest/
│  ├─ api-client/
│  ├─ ui-core/
│  ├─ ui-web/
│  ├─ ports/
│  ├─ adapters/
│  │  ├─ search-postgres/
│  │  ├─ storage-gcs/
│  │  ├─ queue-pubsub/
│  │  └─ payment-provider/
│  └─ config/
├─ infra/
│  ├─ docker/
│  ├─ kubernetes/
│  └─ terraform/
├─ docs/
│  ├─ architecture/adr/
│  ├─ api/
│  └─ runbooks/
├─ tests/e2e/
├─ .github/workflows/
├─ .env.example
├─ package.json
├─ pnpm-workspace.yaml
├─ pnpm-lock.yaml
├─ turbo.json
├─ tsconfig.base.json
└─ README.md
```

## 5.3 Backend module template

Location: apps/api/src/modules/<module>/

```text
<module>/
├─ <module>.module.ts
├─ manifest.ts
├─ api/               # Controllers, DTOs, and validation
├─ application/       # Use cases and orchestration
├─ domain/            # Entities, policies, and domain events
├─ infrastructure/    # Repositories, persistence, and selected adapters
├─ migrations/        # Module-owned schema migrations
└─ tests/
```

Module names: social, quiz, forum, commerce, jobs, stock-media, blog, and tools. Create a module folder only when that module reaches its implementation phase and the generator is run. Do not scaffold empty modules/services in advance.

## 5.4 Frontend rules

- The app/(shell) layout is the shared App Shell; each module's routes live beneath it.
- Module-specific UI logic belongs in apps/web/src/features/<module>/{components,hooks,api,model}.
- Shared React DOM components belong in packages/ui-web.
- Design tokens and platform-neutral primitives belong in packages/ui-core.
- API calls must use the generated packages/api-client.

## 5.5 Backend rules

- The Kernel contains shared capabilities: Identity, Access, Wallet/Billing, Entitlements, Notifications, Search, Media, Eventing, and Module Registry.
- Each domain module owns its PostgreSQL schema and migrations.
- A module must not query or join another module's tables directly. Communication is through a public interface or domain event.

## 5.6 Package and dependency rules

- packages/contracts contains public OpenAPI, event, and module-manifest contracts. Do not put internal database models or domain entities there.
- packages/api-client is generated from OpenAPI. Do not edit generated files manually.
- Do not create catch-all packages/types or packages/utils. Keep a type/helper in its owning module unless it genuinely has multiple consumers.
- packages/ports contains interfaces; packages/adapters contains vendor-SDK-dependent implementations. Business/domain logic must not call vendor SDKs directly.
- Keep adapters only for selected providers. Do not scaffold every possible alternative in advance.
- apps/web must not import the database or backend modules. It communicates with apps/api through contracts and the API client.
- Keep unit/integration tests beside the relevant app/module; cross-app end-to-end tests belong in tests/e2e.
- Never commit secrets. .env.example contains placeholders only; real secrets belong in Secret Manager.
- The pnpm gen:module <name> generator creates the template, manifest, migration stub, and test skeleton. Dependency-boundary linting runs in CI.

## 5.7 Implementation stages

- **Phase 0/1:** apps/web, apps/api, contracts, generated client, ui-core/ui-web, ports, adapters that are actually used, Docker, docs, and CI. Add worker.main.ts only when a real background-job workload exists. Start with the NestJS modular monolith and PostgreSQL outbox; add a GCP Pub/Sub consumer worker later if needed.
- **Later:** Add apps/mobile when the mobile phase begins. If background workers need independent scaling, use a worker entrypoint in the same NestJS codebase.
- Add Go/Python services (for example, real-time processing, ad decisioning, media/event processing, or ML) only when measured latency/throughput or ML requirements justify them, and only after ADR and contract tests. A service extraction must preserve public APIs/events and data ownership. Do not create a separate service merely for hypothetical future use.
