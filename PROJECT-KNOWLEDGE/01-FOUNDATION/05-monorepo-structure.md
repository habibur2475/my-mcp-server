<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৫ | Preserved verbatim -->

৫. মনোরেপো স্ট্রাকচার 
নীতি ও সিদ্ধান্ত
Monorepo হলো source code, contract ও tooling-এর একটি repository/workspace; এর মানে সবকিছু একই process বা এক deployable service-এ চলতে হবে—এমন নয়।
• Phase 0–1-এ NestJS Modular Monolith: apps/api-তে Platform Kernel ও domain modules থাকবে; module boundary শুরু থেকেই কঠোর হবে।
• Go/Python service বা mobile app প্রথম দিনেই scaffold নয়। Latency/SLO, concurrency, throughput বা ML-এর বাস্তব প্রয়োজন metrics-এ প্রমাণিত হলে ADR, contract test ও data-ownership plan করে আলাদা runtime/service যোগ হবে।
• pnpm workspace + Turborepo; app ও package-এর build, lint, typecheck, test আলাদা target। Repo-wide dependency boundary CI-তে যাচাই হবে।
প্রস্তাবিত প্রাথমিক কাঠামো (Phase 0/1)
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
Backend মডিউল টেমপ্লেট (apps/api/src/modules/<module>/)
├─ <module>.module.ts
├─ manifest.ts
├─ api/               # Controller, DTO ও validation
├─ application/       # Use case ও orchestration
├─ domain/            # Entity, policy ও domain event
├─ infrastructure/    # Repository, persistence ও নির্বাচিত adapter
├─ migrations/        # মডিউল-নিজস্ব Schema migration
└─ tests/
মডিউলের নাম: social, quiz, forum, commerce, jobs, stock-media, blog ও tools। Generator চালিয়ে যে মডিউল বাস্তবায়নের পর্যায়ে আসবে শুধু সেটির ফোল্ডার তৈরি হবে; ফাঁকা module/service আগে থেকে scaffold করা হবে না।
Frontend নিয়ম: app/(shell)-এর layout হবে shared App Shell; প্রতিটি module-এর route তার নিচে থাকবে। apps/web/src/features/<module>/{components,hooks,api,model} থাকবে module-নির্দিষ্ট UI logic-এর জন্য। Shared React DOM component packages/ui-web-এ; design token ও platform-neutral primitive packages/ui-core-এ। API call হবে generated packages/api-client দিয়ে।
Backend নিয়ম: Kernel-এ Identity, Access, Wallet/Billing, Entitlements, Notifications, Search, Media, Eventing ও Module Registry-এর shared capability থাকবে। প্রতিটি domain module নিজের PostgreSQL schema ও migration-এর মালিক; অন্য module-এর table-এ সরাসরি query/JOIN নয়—শুধু public interface বা domain event দিয়ে যোগাযোগ।
Package ও dependency নিয়ম:
• packages/contracts-এ OpenAPI, event ও module-manifest-এর public contract থাকবে; internal database model বা domain entity এখানে রাখা হবে না।
• packages/api-client OpenAPI থেকে generate হবে; generated file হাতে edit নয়। Generic packages/types বা packages/utils catch-all তৈরি না করে type/helper তার owner module-এ রাখুন; সত্যিকারের একাধিক consumer হলে তবেই shared package করুন।
• packages/ports-এ interface; packages/adapters-এ vendor SDK-নির্ভর implementation। Business/domain logic সরাসরি vendor SDK ডাকবে না। কেবল নির্বাচিত provider-এর adapter রাখুন; সম্ভাব্য সব বিকল্প আগে থেকে scaffold নয়।
• apps/web database বা backend module import করবে না; contract ও API client দিয়ে apps/api-র সাথে কথা বলবে।
• Unit/integration test সংশ্লিষ্ট app/module-এর পাশে; cross-app end-to-end test tests/e2e-তে। Secret কখনো commit নয়; .env.example-এ শুধু placeholder, বাস্তব secret Secret Manager-এ।
• pnpm gen:module <name> generator-টি উপরের template, manifest, migration stub ও test skeleton তৈরি করবে; dependency-boundary lint CI-তে চলবে।
বাস্তবায়নের ধাপ:
• Phase 0/1: apps/web, apps/api, contracts, generated client, ui-core/ui-web, ports, ব্যবহৃত adapter, Docker, docs ও CI। worker.main.ts কেবল বাস্তব background-job দরকার হলে যোগ হবে; প্রথমে NestJS modular monolith ও PostgreSQL outbox, পরে দরকার হলে GCP Pub/Sub consumer worker।
• পরের ধাপ: mobile phase এলে apps/mobile; background worker আলাদা scale করতে হলে একই NestJS codebase-এর worker entrypoint।
• Go/Python service (যেমন realtime, ad decision, media/event processing বা ML) কেবল মাপা latency/throughput/ML দরকারে, ADR ও contract test-এর পর যোগ হবে। Service extraction হলে public API/event ও data ownership বজায় থাকবে; কেবল সম্ভাব্য ভবিষ্যৎ ব্যবহারের জন্য আলাদা service নয়।
