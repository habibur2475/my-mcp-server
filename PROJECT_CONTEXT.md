সুপার প্ল্যাটফর্ম — সম্পূর্ণ প্রোডাক্ট ও টেকনিক্যাল ডকুমেন্টেশন
PROJECT_CONTEXT.md ভার্সন 4.2 
মডিউল: Social, Quiz, Forum, message, E-Commerce, Job Marketplace, Stock Media, Blog, Tools (calculator, qr generator etc)
ডকুমেন্ট কনভেনশন: (১) প্রতিটি মডিউল সেকশনের কাঠামো — Roles → Features → Pages → Data/API/Events → Permissions। (২) পারমিশন নাম module:resource:action; Event নাম entity.verb। (৩) 'শুরুর অনুমান' লেখা সংখ্যা (দাম, কমিশন, সময়) Config থেকে বদলযোগ্য। (৪) টুল/ভেন্ডর Port-এর পেছনে, তাই বদলানো যায় (§24)।
সূচিপত্র
ভিত্তি ও আর্কিটেকচার: ১ ওভারভিউ · ২ নীতি · ৩ টেক স্ট্যাক · ৪ আর্কিটেকচার · ৫ মনোরেপো · ৬ UI শেল · ৭ প্ল্যাটফর্ম কোর
মডিউল: ৮ Social · ৯ Quiz · ১০ Forum · ১১ E-Commerce · ১২ Jobs · ১৩ Stock Media · ১৪ Tools · ১৫ Blog
ডেটা ও ইঞ্জিনিয়ারিং: ১৬ ডাটাবেস · ১৭ সার্ভার ও রানটাইম · ১৮ API · ১৯ সিকিউরিটি · ২০ পারফরম্যান্স · ২১ টেস্টিং · ২২ DevOps
প্ল্যাটফর্ম সিস্টেম: ২৩ i18n · ২৪ Ports & Adapters · ২৫ মডিউল লাইফসাইকেল · ২৬ ইকোসিস্টেম · ২৭ রেভিনিউ · ২৮ ইকোনমি · ২৯ রোল · ৩০ নেভিগেশন · ৩১ ব্র্যান্ডিং · ৩২ Ads · ৩৩ অতিরিক্ত সিস্টেম
পরিকল্পনা: ৩৪ রোডম্যাপ · ৩৫ ঝুঁকি ও চেকলিস্ট · ৩৬ পেজ ক্যাটালগ · ৩৭ Implementation Specification & Acceptance Gates
১. প্রজেক্ট ওভারভিউ
লক্ষ্য: একটি ওয়েবসাইটেই সোশ্যাল মিডিয়া, কুইজ, ফোরাম, ই-কমার্স, জব মার্কেটপ্লেস, স্টক মিডিয়া, ম্যাসেজিং সিস্টেম, ব্লগ ও বিভিন্ন টুলস থাকবে — একটি Single Account, একটি Wallet, একটি Notification সিস্টেম ও একটি Search দিয়ে সব চলবে (Facebook/Google এর Ecosystem এর মতো)।
মূল সিদ্ধান্ত (গুরুত্বপূর্ণ):
শুরুতেই ৮টি মডিউল একসাথে ১০০% বানানো ঝুঁকিপূর্ণ। তাই Platform Core আগে, তারপর মডিউল ধাপে ধাপে (রোডম্যাপ শেষ অংশে)।
Walking Skeleton নিয়ম: Phase 0-এ শুধু core stack—Next.js, NestJS modular monolith, PostgreSQL (local Docker; deployed GCP environment-এ Cloud SQL), managed OIDC, CI/CD ও একটি dev deploy—দিয়ে sign-up → profile → post → feed → notification-এর thin end-to-end flow প্রমাণ করুন। Redis, Go/Python, OpenSearch, Temporal, ClickHouse ইত্যাদি Phase 0 gate নয়; concrete feature/metric ও acceptance test ছাড়া যোগ নয়।
Definition of Done: ফিচারটি ডিপ্লয় হচ্ছে, টেস্ট পাস করছে, মনিটরিংয়ে দেখা যাচ্ছে এবং রোলব্যাক কাজ করছে।
Phase 0/1-এ Redis, Go/Python/ML, pgvector, OpenSearch, Temporal, ClickHouse, Kafka/NATS, self-hosted analytics/observability, Argo CD, React Native বা Mux চালাবেন না। কোনোটি যোগের আগে feature trigger, measurable acceptance criterion ও ADR লিখুন। বাস্তবে ব্যবহৃত Port-এর contract test/fake adapter রাখুন; event bus লাগলে GCP Pub/Sub default, Kafka/NATS কেবল মাপা সীমা বা portability requirement প্রমাণিত হলে পুনর্বিবেচনা।
ADR: প্রতিটি টুল বাছাইয়ে একটি ছোট Architecture Decision Record থাকবে — কেন বাছা হলো, বিকল্প কী ছিল, কখন বদলানো হবে।
শুরুতেই Microservices নয়। Modular Monolith (NestJS) দিয়ে শুরু; যেখানে Performance বা ML দরকার শুধু সেখানে Go/Python সার্ভিস আলাদা।
ই-কমার্স ও পেমেন্ট: PaymentPort থাকবে, কিন্তু processor এখনই fixed নয়। Launch country/merchant entity, onboarding eligibility, payout coverage, fees ও local compliance যাচাই করে প্রথম provider নির্বাচন করুন; provider adapter-এ রাখুন এবং raw card number/CVV নিজের database/server-এ রাখবেন না।
৮টি মডিউল, একটি ইকোসিস্টেম: Social, Messenger, Quiz, Forum, E-Commerce, Jobs, Stock Media, Blog, Tools — এক Account, এক Wallet, এক Subscription, এক Search, এক Notification (§26)।
কনটেন্ট-ভিত্তিক মডিউল: Stock Media = Freepik/Adobe Stock-স্টাইল অ্যাসেট মার্কেটপ্লেস (§13); Blog = Medium/Substack-স্টাইল পাবলিশিং ও লেখকের আয় (§15)।
International-first: ডিফল্ট ভাষা English; অন্য ভাষা ঐচ্ছিক (§23)।
Replaceable by Design: Ports & Adapters ও Module Manifest দিয়ে টুল, সার্ভার ও মডিউল সহজে বদল/যোগ/বাদ (§24–25)।
Revenue ও Economy: Freemium/Subscription, Commission, Ads, Wallet, Credits, Payout (§27–28)।
User-generated কনটেন্ট: স্তরভিত্তিক Role ও Permission (§29)।
UX ও ব্র্যান্ড: Dynamic Navigation (§30), Branding ও Color System (§31), Native Ads (§32), অতিরিক্ত সিস্টেম (§33), Roadmap (§34), ঝুঁকি (§35)।
২. ডিজাইন নীতিমালা (জটিলতা এড়ানোর নিয়ম)
One Shell, Many Modules: সব মডিউল একই App Shell-এর ভেতরে চলবে।
Feature-based Structure: কোড ভাগ হবে ফিচার অনুযায়ী (technical layer অনুযায়ী নয়)।
DRY / Reusable: Shared UI Kit, Shared Types, Shared Validation — একবার লিখে সবখানে ব্যবহার।
Contract-First API: OpenAPI স্কিমা থেকে TypeScript ক্লায়েন্ট ও টাইপ অটো-জেনারেট; ফ্রন্টেন্ড-ব্যাকএন্ড টাইপ মিসম্যাচ হবে না।
Single Source of Truth: প্রতিটি ডেটার একটাই মালিক মডিউল; অন্য মডিউল শুধু ID রেফারেন্স রাখবে।
Mobile-First Responsive: ৩২০px থেকে ৪K পর্যন্ত।
Accessible & Fast: WCAG 2.2 AA, Core Web Vitals (LCP < 2.5s, INP < 200ms, CLS < 0.1)।
Observable & Secure by Default: শুরু থেকেই Logging, Metrics, Tracing, Rate Limit, RBAC।
কোডে অপ্রয়োজনীয় কিছু নয়: Dead code, ডুপ্লিকেট লজিক ও অকারণ Comment নিষিদ্ধ — ESLint, Prettier, SonarQube, CI Gate দিয়ে বাধ্য করা হবে।
৩. টেকনোলজি স্ট্যাক ও দায়িত্ব বণ্টন
নীতি: GCP-কে একমাত্র cloud ধরে শুরু করুন; OIDC/OpenAPI/SQL/OpenTelemetry-এর মতো standards ব্যবহার করুন, কিন্তু কেবল বাস্তবে ব্যবহৃত integration-ই Port/Adapter-এর পেছনে রাখুন—সব vendor আগেভাগে abstract বা install নয়। Production edge: Cloudflare DNS/CDN/WAF → GKE Kubernetes Gateway API controller → Google Cloud external Application Load Balancer; আলাদা Envoy Gateway নয়। Google Cloud Identity Platform sign-in/authentication করবে; API authorization, roles ও permissions নিয়ন্ত্রণ করবে। Apache নয়; Nginx শুধু single-VM fallback reverse proxy।
ক্ষেত্র
নির্বাচন
কারণ
Web
Next.js 16.5.1 (exact patch pin verified 2026-12-09; see §37.1) + React + TypeScript strict
SSR/Streaming, SEO, বিশাল ইকোসিস্টেম
Styling/UI
Tailwind CSS + Radix/shadcn + Design Tokens
দ্রুত, Accessible, Reusable
Data Fetching
TanStack Query + Zod + Generated OpenAPI Client
Type-safe, Cache সহজ
Mobile
Responsive Web/PWA প্রথমে; React Native (Expo) validated mobile demand এলে
কোড রিইউজ
Core Backend
NestJS (Fastify Adapter) + TypeScript
Modular, DI, বড় টিমের জন্য উপযুক্ত
ORM/Migration
Prisma + Prisma Migrate; generated SQL review ও প্রয়োজনমতো hand-written SQL
Type-safe Schema, নিয়ন্ত্রিত Migration
High-perf
Phase 0/1-এ নয়; measured CPU/concurrency bottleneck হলে Go service
Profiler/throughput evidence ও ADR থাকলেই; আগে নয়
AI/ML
Phase 0/1-এ নয়; নির্দিষ্ট ML feature প্রমাণিত হলে Python/FastAPI worker
Feature-specific evaluation ও model benchmark পাস হলেই
Database
GCP Cloud SQL for PostgreSQL major 18 (managed minor; see §37.1); pgvector কেবল semantic/vector search-এর প্রমাণিত প্রয়োজন হলে
Transactional source of truth; v1 search PostgreSQL full-text
Cache
প্রথমে cache service নয়; প্রয়োজনে managed Memorystore Redis
Profiling/feature need প্রমাণিত হলে; cache source of truth নয়
Event Bus
Transactional outbox + GCP Pub/Sub যখন decoupled async event দরকার; শুরুতে NATS/Kafka নয়
At-least-once delivery ধরে idempotent consumer; প্রথমে outbox
Workflow
No workflow engine in MVP; Temporal later
শুধু durable retry/compensation জটিল হলে যোগ; business ledger-এর বিকল্প নয়
Search
PostgreSQL full-text/search v1; OpenSearch কেবল search SLO না মিললে
SearchPort
Payments/Payout
PaymentPort; launch-market eligibility, payout coverage ও compliance যাচাইয়ের পর provider নির্বাচন
দেশ/merchant entity ও provider terms যাচাই না করে কোনো নির্দিষ্ট processor নয়
Storage/CDN
Private Google Cloud Storage buckets + signed URLs; Cloudflare CDN/WAF edge
StoragePort
Media
GCS direct upload প্রথমে; ভিডিও feature ship হলে FFmpeg/HLS worker
MediaPort
Auth
Google Cloud Identity Platform (managed sign-in; launch-এর আগে login/MFA/data-processing/cost verify); app owns profiles/roles
AuthPort
Flags
Simple DB/config feature flags in MVP; OpenFeature later if needed
Vendor-neutral
Analytics
প্রথমে minimal first-party events; ClickHouse/self-hosted PostHog নয়
Event volume/privacy need মাপা হলে analytics warehouse নির্বাচন
Observability
OpenTelemetry → GCP Cloud Logging/Monitoring/Trace + Error Reporting
Vendor-neutral Telemetry
Infra
GKE Standard regional Delhi + Terraform + GitHub Actions + Artifact Registry
Argo CD পরে, যদি release/team complexity তা দাবি করে
Email/SMS/Push
Transactional email/SMS: choose one provider after target-country delivery tests; FCM/APNs for push when mobile ships
One tested provider per channel; avoid enabling several vendor integrations early

বাস্তবায়ন সিদ্ধান্ত: Phase 0/1-এ TypeScript end-to-end—Next.js/PWA + NestJS/Fastify modular monolith + Prisma + PostgreSQL। Production target: GCP Cloud SQL + GCS + Identity Platform; Cloudflare edge; GKE Standard regional Delhi (§17); Terraform + GitHub Actions + Artifact Registry; OpenTelemetry + GCP managed observability। Async event দরকার হলে transactional outbox + Pub/Sub। Go/Python আলাদা service কেবল profiler/ML need প্রমাণিত হলে; optional component trigger + ADR পাস করেই একে একে যোগ হবে।
৪. হাই-লেভেল আর্কিটেকচার
[Web (Next.js)/PWA first; React Native mobile later if validated]
            │
     Cloudflare DNS + CDN + WAF (selected edge)
            │
     GKE Gateway API (GKE controller → Google Cloud L7 Load Balancer)  ── TLS, Routing, Health Checks
            │
 ┌──────────┴───────────────────────────────────────────────┐
 │                    PLATFORM KERNEL (NestJS)               │
 │ Identity · Wallet/Billing · Entitlements · Notifications │
 │ Search Gateway · Media · Module Registry · Event Bus API │
 └───────┬──────────────────────────────────────────────────┘
         │  Module Contract: Manifest + Events + Public API
 ┌───────┼────────┬────────┬────────┬────────┬────────┬──────┐
 Social  Quiz    Forum   Shop    Jobs   StockMedia Tools  (Future Module)
(NestJS modules; Go/Python workers only after measured need)
         │
 ┌───────┴──────── PORTS (interfaces) ─────────────────────┐
 │ SearchPort · StoragePort · QueuePort · PaymentPort ·    │
 │ EmailPort · optional Cache/AI/Analytics Port (শুধু ব্যবহার অনুমোদিত হলে)          │
 └───────┬──────────────────────────────────────────────────┘
   CURRENT (only active adapters): PostgreSQL full-text (OpenSearch later only if needed) ·
   Google Cloud Storage · GCP Pub/Sub (only when async events are required) · Payment provider after country/legal eligibility check
   Data: Cloud SQL PostgreSQL; pgvector/Redis/ClickHouse only after measured need
NestJS মডিউল নিয়ম:
প্রতিটি মডিউলের নিজস্ব Schema (যেমন social.*, commerce.*) — অন্য মডিউলের টেবিলে সরাসরি JOIN নয়।
মডিউল-টু-মডিউল যোগাযোগ: Public Interface (Service) অথবা Domain Event।
কোনো মডিউল আলাদা সার্ভিসে তুলতে হলে contract, data ownership, failure/retry ও deployment boundary পুনরায় যাচাই করে ADR করতে হবে; শুধু deployment বদলালেই extraction সম্পন্ন হয় না।
Layering (প্রতিটি মডিউলে একই কাঠামো):
Controller → Service (Use-case) → Repository → Database + DTO/Validation (zod/class-validator) + Events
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
৬. UI শেল (Facebook-স্টাইল লেআউট)
৬.১ লেআউট স্তর
TopBar (সবসময় উপরে, Sticky): লোগো · গ্লোবাল সার্চ · Quick Actions (Create +, Messages, Notifications, Cart, Wallet) · Profile মেনু · Theme/Language Switch।
Module Tab Bar (TopBar-এর ঠিক নিচে): Social · Quiz · Forum · Shop · Jobs · Stock · Blog · Tools — অনুভূমিকভাবে স্ক্রল করা যায় (ডানে-বামে Swipe/Drag, Desktop-এ একই), Active ট্যাব Highlight, ইউজার Drag-and-drop করে ক্রম বদলাতে ও Hide/Show করতে পারবে (Customizable), সেটিংস সেভ হবে ইউজার প্রোফাইলে (Cloud Sync)।
Contextual Bottom Navigation (নিচে): Active ট্যাব অনুযায়ী মেনু বদলাবে।
Active Tab
Bottom Nav আইটেম
Social
Home · Friends · Reels · Messages · Menu
Quiz
Explore · Daily · Leaderboard · My Quizzes · Create
Forum
Latest · Categories · Following · Ask · Me
Shop
Home · Categories · Cart · Orders · Account
Jobs
Find · Saved · Applications · Messages · Profile
Stock
Explore · Collections · Library · Contribute · Account
Tools
Popular · Categories · Recent · Favorites · Settings
Blog
Read · Topics · Write · Library · Studio

Desktop-এ Bottom Nav-এর বদলে বাম Sidebar (Contextual) এবং ডানে Widgets Panel (Trending, Suggestions) দেখাবে।
৬.২ টেকনিক্যাল বাস্তবায়ন
Module Registry: প্রতিটি মডিউল একটি Config দিয়ে নিজেকে Register করে { id, label, icon, route, bottomNav[], permissions, featureFlag } — নতুন মডিউল যোগ = একটি Config ফাইল, Shell কোড বদলাতে হয় না।
Tab Bar: CSS overflow-x: auto; scroll-snap-type: x proximity; + Active ট্যাব অটো-সেন্টার; Customize-এর জন্য dnd-kit।
ট্যাব কাস্টমাইজেশন user_preferences.tab_layout (JSONB) এ সেভ।
Route Prefetch ও Module-wise Code Splitting যাতে ট্যাব বদলালে ইনস্ট্যান্ট লাগে।
Tab বদলালেও আগের ট্যাবের Scroll Position ও State সংরক্ষিত থাকবে।
৬.৩ রেসপন্সিভ ব্রেকপয়েন্ট
Device
Width
লেআউট
Mobile
320–639px
১ কলাম, Bottom Nav, Full-width কার্ড
Tablet
640–1023px
১–২ কলাম, Collapsible Sidebar
Laptop
1024–1439px
৩ কলাম (Sidebar · Content · Widgets)
Desktop/4K
1440px+
Max-width কন্টেইনার, কেন্দ্রীভূত ৩ কলাম

৬.৪ ডিজাইন সিস্টেম
Design Tokens: Color, Spacing (4px গ্রিড), Radius, Shadow, Typography — CSS Variables দিয়ে; Light/Dark/High-contrast থিম।
ফন্ট: UI = Inter, Heading = Plus Jakarta Sans, ফলব্যাক Noto Sans পরিবার (Bengali, Arabic, Devanagari ইত্যাদি); font-display: swap।
কম্পোনেন্ট লাইব্রেরি (packages/ui): Button, Input, Select, Modal, Drawer, Toast, Tabs, Card, Ads Card, Avatar, Badge, Skeleton, Table, DataGrid, Chart, RichTextEditor, ImageUploader, InfiniteList, EmptyState, ErrorState।
সব তালিকায়: Skeleton Loading, Infinite Scroll/Virtualization, Empty State, Error + Retry।
i18n: ডিফল্ট English; বাংলা, Hindi, Arabic, Spanish ইত্যাদি ঐচ্ছিক (next-intl + Translation Management), RTL-ready; তারিখ/সংখ্যা/মুদ্রা লোকালাইজড।
PWA: Installable, Offline Fallback, Web Push।
৭. প্ল্যাটফর্ম কোর (সব মডিউলে শেয়ার্ড)
এগুলো একবার বানিয়ে সব মডিউল ব্যবহার করবে:
Identity: Google Cloud Identity Platform দিয়ে managed email/phone/social sign-in, provider-supported MFA ও recovery; app-side profile, roles, permissions ও account linking। Passkey/device-session feature launch provider-এ যাচাই করুন; app DB-তে password hash বা refresh token নয়।
RBAC + ABAC: স্তরভিত্তিক Role (Base · Capability · Resource-scoped · Entitlement · Staff — §29) + Permission; প্রতিটি রিসোর্সে Ownership চেক।
Unified Profile: একটি প্রোফাইলে সব মডিউলের পরিচয় (Social Bio, Seller Store, Job Resume, Contributor Portfolio, Quiz Badge)।
Wallet ও Ledger: Double-entry Ledger, Top-up, Withdraw, Escrow (ই-কমার্স ও জব পেমেন্টের জন্য), Transaction History।
Notification Hub: In-app, Push, Email, SMS; ইউজার-ভিত্তিক প্রেফারেন্স, Digest, Quiet Hours।
Global Search: সব মডিউল একসাথে (People, Posts, Products, Jobs, Stocks, Tools), Autocomplete, Typo Tolerance, বাংলা + ইংরেজি, Recent/Trending।
Media Service: Upload (Presigned URL), Image Resize/WebP/AVIF, Video Transcode (HLS), Virus Scan, CDN।
Moderation Engine: AI Spam/NSFW/Hate Detection (Python), Report Queue, Appeal, Audit Log।
Feature Flags ও A/B Test, Audit Log, Rate Limit, Webhook, Public API + API Key, Analytics Events।
Admin Panel: User/Content/Order/Payout/Report Management, Dashboard, System Health।
Subscription ও Entitlements: Plan, Trial, Coupon, Seat; Feature Limit ও Access Check সব মডিউলে এক জায়গা থেকে (§27–28)।
Fee Engine ও Payout: Commission, Royalty, Writer Pool বণ্টন, KYC, Tax Form, Payout Schedule (§28)।
Ads Platform: Ad Decision, Native Placement, Ads Manager (§32)।
Module Registry ও Config Center: Manifest, Navigation, Feature Flag, Ad Placement Config (§25, §30)।
Content Platform Services: Rich-text Editor, Embeds, Comments/Reactions Engine — Social, Forum, Blog শেয়ার করে।
Unified Inbox, Reviews/Reputation, KYC (Port): §33।
৮. মডিউল ১: সোশ্যাল মিডিয়া
মৌলিক ফিচার
Post (Text, Image, Video, Poll, Link Preview, Feeling, Location, Tag, Hashtag, Mention)
Like/Reaction (৬টি), Comment (Nested ২ লেভেল), Share/Repost, Save
Friend/Follow সিস্টেম, Friend Request, Block, Mute, Restrict
Profile (Cover, Avatar, Bio, Intro, Photos, Videos, About, Timeline)
News Feed (Ranked), Stories (২৪ ঘণ্টা), Reels (Short Video)
Messenger: 1-to-1, Group Chat, Typing, Seen, Delivery Receipt, Media/Voice Message
Notification, Privacy Settings (Public/Friends/Custom)
অ্যাডভান্সড ফিচার
Ranked Feed v1: deterministic recency/quality rules in NestJS/PostgreSQL with an explainable ranking version; Python/ML recommender only after a scoped feature, privacy review, offline evaluation and measured benefit are approved; Following / Latest / Favorites remain product options।
Fan-out Strategy v1: PostgreSQL-owned feed projection/outbox + TypeScript worker only when needed; pull/merge for high-follower authors when an observed query/latency threshold is approved from load tests. Redis or Go is not the default and requires a measured bottleneck + ADR।
Groups ও Pages (Admin Roles, Post Approval, Rules, Insights), Events (RSVP, Reminder)
Live Video, Voice/Video Call (WebRTC), Disappearing Messages, End-to-End Encryption (পরের ধাপ)
Creator Tools: Insights, Scheduled Post, Monetization/Tips (Wallet)
Marketplace Link: পোস্ট থেকে সরাসরি প্রোডাক্ট/জব শেয়ার
Safety: Report, policy-based moderation and age/guardian controls only as approved for the launch market; data access/export/deletion flows follow the verified jurisdiction matrix (§37.5), not a blanket GDPR assumption
Accessibility: Alt Text Auto-generate, Captions, Dark Mode
৯. মডিউল ২: কুইজ
মৌলিক ফিচার
Quiz Categories/Topics, Multiple Choice, True/False, Fill-in-the-blank, Image-based
Timer, Instant Result, Correct Answer + Explanation
Daily Quiz, Practice Mode, Mock Test, Result History
Leaderboard (Daily/Weekly/All-time), Points, Badges, Level
অ্যাডভান্সড ফিচার
Quiz Builder: Question Bank, Bulk Import (CSV/Excel), Preview, Draft/Publish, Public/Private/Invite-only; AI-generated questions are optional/later, must be labeled and quality-tested, and require an approved model/provider before any Python service।
Live Quiz Battle (later feature): server-authoritative WebSocket through NestJS first; Room Code/Host Mode only after concurrency, abuse, reconnect and latency tests justify release. A Go service is a separate measured/ADR decision, not a prerequisite।
Adaptive Difficulty: ব্যবহারকারীর দক্ষতা অনুযায়ী প্রশ্নের কঠিনতা (IRT মডেল)।
Spaced Repetition (ভুল প্রশ্ন পুনরায় আসবে), Streak, Challenge Friend, Tournament, Certificate (PDF)
Anti-cheat: Question/Option Shuffle, Tab-switch Detection, Time Validation (সার্ভার-সাইড), Rate Limit
Analytics: Creator এর জন্য প্রশ্নভিত্তিক সফলতার হার, Drop-off, Time per Question
Prize/Entry Fee Quiz (Wallet), Sponsored Quiz
১০. মডিউল ৩: ফোরাম
মৌলিক ফিচার
Category → Sub-category → Thread → Reply কাঠামো
Rich Text Editor (Markdown + WYSIWYG), Code Block, Image/File Attach, Mention, Quote
Upvote/Downvote, Best Answer (Q&A মোড), Pin/Lock/Close, Tags, Follow Thread
Search ও Filter (Latest, Top, Unanswered, My Threads)
অ্যাডভান্সড ফিচার
Reputation ও Trust Level: Karma, Badge, Privilege Unlock (যেমন Edit/Close ক্ষমতা)।
Nested Replies (Collapse/Expand), Thread Merge/Split, Duplicate Detection (AI), Similar Question Suggestion
Polls, Wiki Posts, Bounty (Wallet Point), Topic Subscription Digest
Moderation Toolkit: Report Queue, Shadow Ban, Slow Mode, Auto-flag, Mod Log, Appeal
Private Forum/Community (Invite/Approval), Role-based Category Access
SEO: Clean URL, Schema.org (QAPage/DiscussionForumPosting), Sitemap, Canonical
১১. মডিউল ৪: ই-কমার্স
মৌলিক ফিচার
Product Listing, Category, Brand, Search, Filter (দাম, রেটিং, ব্র্যান্ড, ডেলিভারি), Sort
Product Details: Gallery, Variant (Size/Color), Stock, Description, Specs, Review/Rating, Q&A
Cart, Wishlist, Checkout (Guest + User), Address Book, Coupon
Payment methods are TBD per counsel-approved launch market and merchant/provider onboarding; do not promise or enable Card, Apple/Google Pay, PayPal, bKash, UPI, PIX, COD or Wallet rail before eligibility, settlement/payout, fees, refunds and compliance are verified. Never store PAN/CVV in platform DB।
Order Tracking, Invoice (PDF), Return/Refund, Notification
অ্যাডভান্সড ফিচার
Multi-vendor Marketplace: Seller Onboarding (KYC), Store Page, Product/Inventory Management, Bulk Upload, Commission Rule, Payout Schedule।
Order State Machine: Pending → Paid → Processing → Shipped → Delivered → Completed (এবং Cancelled/Returned/Refunded); প্রতিটি ধাপ Event ও Audit সহ।
Inventory Reservation: checkout transaction-এ conditional atomic stock reservation + commerce.inventory_reservations (expiry/state) ও idempotency; release/expiry worker retries are safe. Redis lock is not a source of truth; payment webhook signature, dedupe ও out-of-order handling follows §37.3/§37.8।
Escrow Payment (ডেলিভারি নিশ্চিত হলে Seller পাবে), Dispute Center
Shipping Aggregator (Shippo/EasyPost/ShipEngine) + আঞ্চলিক Courier Adapter, Delivery Fee ও Duties/Tax Calculator
Flash Sale, Bundle, Pre-order, Subscription, Loyalty Points, Referral
Personalized Recommendation, Recently Viewed, Price Drop Alert
Review Verification (শুধু ক্রেতা), Fake Review AI Detection
Seller Analytics, Admin Fraud Detection, Multi-currency/Tax, SEO (Product Schema)
Live Commerce ও Social Share (সোশ্যাল মডিউলের সাথে ইন্টিগ্রেশন)
১২. মডিউল ৫: জব মার্কেটপ্লেস
মৌলিক ফিচার
Job Post (Title, Description, Salary, Location, Type, Skills, Deadline)
Job Search + Filter (Location, Salary, Experience, Category, Remote)
Job Seeker Profile + Resume Upload, Apply, Save Job, Application Status
Company Profile, Recruiter Dashboard, Candidate List
অ্যাডভান্সড ফিচার
AI Matching is a later, opt-in feature: start with explainable rules/search; resume parsing or match scoring needs privacy/consent, bias evaluation, user-visible correction and measurable benefit. Python/FastAPI worker only after a model/service ADR and approved data handling।
Application Pipeline (Kanban): Applied → Screening → Interview → Offer → Hired/Rejected
Interview Scheduler (Calendar Sync, Video Link), In-app Chat, Assessment/Quiz (কুইজ মডিউল ব্যবহার করে)
Freelance Gigs: Proposal, Milestone, Escrow, Contract, Time Tracking, Review
Job Alerts, Company Reviews, Salary Insights, Resume Builder (Template + PDF)
Employer Branding, Sponsored/Featured Job, Subscription Plan, ATS Export
Fake Job/Scam Detection, Verified Company Badge
১৩. মডিউল ৬: Stock Media Marketplace (Freepik / Adobe Stock-স্টাইল)
সংজ্ঞা: এটি ক্রিয়েটিভ অ্যাসেটের মার্কেটপ্লেস, যেখানে Contributor-রা ছবি, ভেক্টর, ভিডিও, অডিও, 3D, টেমপ্লেট ও ফন্ট আপলোড করে এবং Buyer-রা সাবস্ক্রিপশন/ক্রেডিট/একক কেনাকাটায় লাইসেন্স নেয়। Free ও Premium দুই স্তর থাকবে।
সাপোর্টেড অ্যাসেট টাইপ
Photos · Vectors (SVG/AI/EPS) · Illustrations · Icons · Videos/Footage · Audio/Music/SFX · 3D Models · PSD/Figma/Canva টেমপ্লেট · Mockups · Fonts · Presentation/Social Templates · AI-generated Assets (আলাদা লেবেলসহ)।
মৌলিক ফিচার
Search + Filter: Type, Orientation, Color, Size/Resolution, License, Free/Premium, Date, Popularity, AI/Non-AI
Asset Detail: Preview (Watermarked), Metadata, Tags, License Info, Contributor, Related/Similar Assets, Download Button
Collections/Boards, Favorites, Download History, Re-download
Contributor Portal: Upload, Metadata Editor, Submission Status, Earnings, Payout
Licensing: Free (Attribution), Standard, Extended, Editorial; প্রতিটি ডাউনলোডে License Certificate (PDF)
অ্যাডভান্সড ফিচার
Visual Search: ছবি আপলোড করে অনুরূপ অ্যাসেট খোঁজা (CLIP Embedding + pgvector/OpenSearch k-NN), Color Search, Semantic Text Search।
AI Tagging ও Metadata: আপলোডে অটো Title/Tag/Category/Color Extraction (Python)।
Upload Pipeline: Presigned Multipart Upload → Virus Scan → Format/Quality Check → Duplicate Detection (Perceptual Hash) → AI/Human Review Queue → Publish; Watermarked Preview ও Thumbnail Auto-generate।
Secure Delivery: Signed, Expiring Download URL; Original ফাইল Private Bucket-এ; Hotlink Protection।
Credits ও Download Limits: Free = দৈনিক লিমিট; Subscription = মাসিক Credit; Pay-per-asset; Team/Enterprise Seat।
AI Generation Studio: Text-to-Image/Vector/Edit, Background Remove, Upscale, Variation (Credit-ভিত্তিক); Training-opt-out সম্মান ও AI-disclosure।
Legal ও Trust: Model/Property Release Upload, Copyright Claim/DMCA Workflow, Content ID (Fingerprint), Trademark/Logo Detection, Contributor KYC ও Tax Form।
Contributor Growth: Analytics (Views, Downloads, Revenue per Asset), Trending Keyword Insights, Contributor Levels (Commission Tier), Bulk Upload (SFTP/API), Collections Promotion।
Integrations: Figma/Canva/Photoshop Plugin, Public API + API Key (Developer Plan), Social Share ও Forum/Quiz/Jobs Portfolio Link (Ecosystem)।
১৪. মডিউল ৭: টুলস
টুল আর্কিটেকচার: প্রতিটি টুল একটি Plugin (tool.config.ts — id, name, category, inputSchema, run()) — নতুন টুল যোগ = একটি ফোল্ডার; UI কমন ToolLayout (Input → Run → Result → Share/Copy/Download)। ক্লায়েন্ট-সাইড যা সম্ভব সেটি ক্লায়েন্টেই চলবে (প্রাইভেসি + কম সার্ভার খরচ)।
ক্যাটাগরি
টুল উদাহরণ
Text
Word/Char Counter, Case Converter, Diff Checker, Markdown Preview, Unicode ↔ Legacy Font Converter (Bangla, Hindi ইত্যাদি)
Image
Resize, Compress, Crop, Format Converter, Background Remove (AI), QR Generator
PDF/File
Merge, Split, Compress, PDF ↔ Image/Word
Developer
JSON Formatter, Base64, Regex Tester, JWT Decoder, Hash, UUID, Cron Builder
Calculator
EMI/Loan, Zakat, Tax, Currency, Unit, Date, BMI, Percentage
Utility
Password Generator, Link Shortener, Pomodoro Timer, Notes, Color Picker
AI
Summarizer, Translator, Grammar Checker, Content Writer

টুলের ফিচার: Favorites, Recent, History, Share Result, Embed, ফ্রি/প্রিমিয়াম Limit, API Access, Tool Request Form, Usage Analytics।
১৫. মডিউল ৮: Blog & Publishing (Medium/Substack-স্টাইল + লেখকের আয়)
উদ্দেশ্য: যে কেউ ব্লগ/আর্টিকেল লিখবে; পাঠক পড়বে, ফলো করবে, প্রতিক্রিয়া জানাবে; আর Partner লেখকরা একাধিক উৎস থেকে আয় করবে। Social, Forum, Shop, Stock ও Ads-এর সাথে সরাসরি যুক্ত।
১৫.১ রোল
Reader: পড়া, Follow, Bookmark, Comment, Subscribe।
Writer: আর্টিকেল লেখা ও Publish (তাৎক্ষণিক, Verified Email)।
Partner Writer: Partner Program-এ অনুমোদিত; আয় করতে পারে।
Publication Owner/Editor: Publication (ম্যাগাজিন/ব্লগ হাউস) পরিচালনা, লেখক আমন্ত্রণ, Editorial Review।
Staff (Editorial/Moderator): Curation, Takedown, Demonetize (সেকশন ২৯)।
১৫.২ মৌলিক ফিচার
Editor: Block-based Rich-text (Tiptap/ProseMirror), Markdown শর্টকাট, Slash Menu, Floating Toolbar, Image/Video/Code/Table/Callout/Quote, Autosave, Distraction-free Mode।
Draft, Scheduled Publish, Version History ও Restore, Preview (Desktop/Mobile/SEO/Reader View)
Cover Image, Subtitle, Topics/Tags, Series, Reading Time, Table of Contents, Custom Slug
Reactions (Clap/Like), Comments (Nested ২ লেভেল), Highlights ও Private Notes, Bookmark/Reading List, Share
Follow Author/Topic/Publication, Notification, Email Digest
Embeds: YouTube/Vimeo, Social Post, Gist/Code, Quiz, Shop Product, Stock Asset, Map, Poll
১৫.৩ অ্যাডভান্সড ফিচার
Publications: Multi-author, Roles (Owner/Editor/Writer), Editorial Workflow (Draft → Review → Approved → Published), Style Guide, Custom Domain (CNAME + অটো SSL), Branding।
Newsletters: Author-এর Subscriber লিস্ট, Email Broadcast, Free/Paid Tier, Welcome Series, Open/Click Analytics।
Paywall: Free · Members-only · Paid (এককালীন) · Metered (যেমন মাসে ৩টি Free); Server-side Gating, SEO-বান্ধব Teaser।
Co-authoring ও Inline Suggestions, Content Import (Medium/WordPress/Substack/Markdown), Export, Cross-post, Canonical URL।
AI Assist (ঐচ্ছিক, Credit-ভিত্তিক): Outline, Grammar/Style, Title/SEO Suggestion, Summary, Translation, Text-to-Speech Narration; AI ব্যবহার Disclose করার অপশন।
Audio/Podcast Mode, Long-form Series, Collections, Print/PDF/ePub Export।
Comment Moderation Tools, Author Q&A, Audience Insights।
১৫.৪ Writer Studio (লেখকের কেন্দ্র)
Dashboard · Stories (Drafts/Scheduled/Published) · Editor · Stats (Views, Reads, Read Ratio, Followers, Traffic Source, Geography) · Earnings (উৎসভিত্তিক, Pending/Available, Statement) · Subscribers ও Newsletter · Comments · Settings (Pricing, Paywall Defaults, Domain, Payout, Tax)। সব Creator-এর আয় Creator Hub-এও (সেকশন ২৬) দেখা যায়।
১৫.৫ আয়ের মডেল
উৎস
কীভাবে কাজ করে
কে পাবে
Membership Pool
Plus/Pro সদস্যের ফি-এর একটি অংশ ওই সদস্যের পড়া Partner আর্টিকেলগুলোর মধ্যে বণ্টিত
Partner Writer
Paid/Paywalled আর্টিকেল
এককালীন মূল্য বা Members-only/Metered
Partner Writer
Author Subscription ও Newsletter
লেখক নিজে মূল্য ঠিক করেন (মাসিক/বার্ষিক); প্ল্যাটফর্ম ফি ~১০%
যেকোনো Writer (KYC সহ)
Tips/Donation
Wallet থেকে সরাসরি, Credit বা Cash
Writer
Article Ads Revenue Share
আর্টিকেল পেজের In-article Native Ad আয়ের ~৫০%
Partner Writer
Affiliate ও Embeds
Shop Product/Stock Asset Embed; বিক্রি/ডাউনলোডে কমিশনের ভাগ
Writer
Sponsored Post Marketplace
ব্র্যান্ড লেখককে কাজ দেয়; Escrow; প্ল্যাটফর্ম ফি ১০–১৫%
Partner Writer
Commissioned/Bounty Article
Jobs Gig বা Forum Bounty থেকে লেখার কাজ
Writer

শতাংশগুলো শুরুর অনুমান; Fee Engine থেকে কনফিগারযোগ্য (সেকশন ২৮)।
Membership Pool ফর্মুলা (Reader-allocated): প্রতিটি সদস্য m-এর মাসিক Pool অংশ P(m) শুধু ওই মাসে m-এর পড়া Partner আর্টিকেলগুলোর মধ্যে ভাগ হয়: earning(a, m) = P(m) × W(a, m) / Σ W(·, m), যেখানে W = যাচাইকৃত পড়ার সময়, স্ক্রল ডেপথ, সম্পন্ন করা ও রিটার্নিং ফ্যাক্টরের সীমিত (capped) ফাংশন। কিছু না পড়লে P(m) Quality Bonus Pool-এ যায়। এতে ফার্মিং কঠিন, আর পাঠক যা পড়েন তার লেখকই পান।
১৫.৬ Earnings Engine
Reading Events: client sends minimized, visibility/consent-aware batches; heartbeat interval and event thresholds remain TBD after privacy, anti-abuse and product tests → NestJS ingestion + PostgreSQL outbox first. Pub/Sub and an analytics warehouse are added only when volume/DB SLO evidence and an ADR justify them।
Validation: NestJS server validates schema, actor/resource ownership, deduplication, session visibility and configured velocity/risk rules; VPN/proxy alone is not a rejection reason. Advanced model scoring is later and requires bias/privacy review, explainable outcomes and appeal path।
Aggregation: deterministic, replayable TypeScript/SQL batch over validated unique events → versioned earning_snapshots (Estimated); schedule/cadence is an operations setting to approve. No Temporal or ClickHouse requirement in MVP; reassess only on measured complexity/volume।
Close: freeze a versioned attribution/rule set for the approved accounting period → reconcile eligible net pool → create balanced pending ledger postings; fee/tax/withholding rules and any hold/release period require Finance + counsel approval and market evidence. No default hold duration is set here।
Payout: Wallet → only a launch-market-verified provider/local rail; cadence, minimum, statement fields and currency are approved by Finance/legal/provider terms before enabling. Provide a downloadable statement after reconciliation।
Correction: suspected fraud/plagiarism enters review/appeal; approved adjustment posts a linked reversal/adjustment entry and immutable audit event—never edits a posted ledger entry or silently deletes an earning।
সব ধাপ Idempotent ও Replayable (Event থেকে পুনরায় গণনা সম্ভব); লেখক Dashboard-এ Estimated বনাম Final আলাদা দেখায়।
১৫.৭ Partner Program নীতি
যোগ্যতা (শুরুর অনুমান): Verified Account, কমপক্ষে ৩টি প্রকাশিত Original আর্টিকেল, Content Policy মেনে চলা, KYC ও Tax Form, সাপোর্টেড Payout Region।
আবেদন: Auto-check + Editorial Review; ফল ও কারণ জানানো হবে; পুনরায় আবেদন।
শর্ত: শুধু Original কনটেন্ট; AI-সহায়তা Disclose; Policy Strike পেলে Monetization স্থগিত।
Monetization প্রতি আর্টিকেলে অন/অফ ও Free/Members-only/Paid বাছাই লেখকের হাতে।
১৫.৮ কোয়ালিটি, Plagiarism ও Moderation
Plagiarism/Duplicate Detection (Text Fingerprint + Embedding, অভ্যন্তরীণ ও Web), Auto-translated Spam শনাক্ত।
Low-quality/AI-spam, Clickbait, Link Spam, Fake Engagement ডিটেকশন (Python)।
Report → Review → Strike → Appeal; Copyright/DMCA Workflow।
Editorial Curation (Editors' Picks, Featured), Distribution Tier (নতুন লেখক সীমিত → Trust বাড়লে বেশি)।
Content Policy: ঘৃণা, প্রতারণা, ভুল তথ্য, অ্যাডাল্ট, বেআইনি কনটেন্ট নিষিদ্ধ।
১৫.৯ Discovery, SEO ও Distribution
Feed: For You (Recommender), Following, Latest, Topic Feeds; Daily/Weekly Email Digest; Push।
SEO: Next.js SSG/ISR, Schema.org Article/NewsArticle, Canonical, Sitemap, Open Graph/Twitter Card (অটো-জেনারেটেড ছবি), RSS/Atom, Paywall-এর জন্য isAccessibleForFree মার্কআপ।
Publication/Author Custom Domain, Share Card, Embeddable Article Widget।
Search: Article, Author, Topic, Publication — Typo Tolerance ও Semantic Search।
১৫.১০ ইকোসিস্টেম সংযোগ
Forum: জনপ্রিয় থ্রেড/উত্তর এক ক্লিকে আর্টিকেলে সম্প্রসারণ।
Social: নতুন আর্টিকেলের Post Card অটো-শেয়ার; Author Follow উভয় মডিউলে এক।
Shop/Stock: Product/Asset Embed ও Affiliate; Stock-এর Free অ্যাসেট লাইসেন্স-সচেতন Attribution সহ।
Quiz: আর্টিকেলের শেষে Embedded Quiz; Quiz Certificate Author-প্রোফাইলে।
Jobs: Author Portfolio; Commissioned Writing Gig।
Ads: Blog Surface-এ In-article Slot (প্যারাগ্রাফ N-এর পর) ও Feed-এ ৩/৭/১২ ক্যাডেন্সে Promoted Article (সেকশন ৩২)।
১৫.১১ ডেটা মডেল, API, ইভেন্ট ও পারমিশন
কনটেন্ট স্টোরেজ: ProseMirror JSON (মূল) + রেন্ডার করা HTML/Markdown ক্যাশ; প্রতিটি Publish-এ post_versions; মিডিয়া MediaPort দিয়ে।
Schema: blog.* (সেকশন ১৬); validated event storage/warehouse is a later decision based on volume/privacy/DB-SLO evidence; earnings snapshots are estimates and wallet.ledger_entries is financial authority (§37.8)।
API (নমুনা): POST /api/v1/blog/posts · PATCH /api/v1/blog/posts/{id} · POST /api/v1/blog/posts/{id}/publish · GET /api/v1/blog/feed · POST /api/v1/blog/reading-events (ব্যাচ) · GET /api/v1/blog/studio/earnings।
Events: post.published, post.updated, post.unpublished, reading.validated, earnings.accrued, partner.approved, payout.requested।
Permissions: blog:post:create|update|publish|delete, blog:post:monetize, blog:publication:manage, blog:partner:apply, blog:earnings:view, blog:post:takedown (Staff)।
Entitlements: blog.post.max_drafts, blog.newsletter.send_per_month, blog.custom_domain, blog.ai_assist_credits।
১৬. ডাটাবেস ডিজাইন (PostgreSQL)
১৬.১ নকশার লক্ষ্য ও বাস্তব সীমা
এই নকশা হলো প্ল্যাটফর্মের logical source-of-truth schema ও scale path; এটি একটি PostgreSQL সার্ভারেই বিলিয়ন concurrent request চলবে—এমন প্রতিশ্রুতি নয়। §২০-এর approved SLO/load target এখনো TBD; আগের draft-এর সংখ্যা অনুমান ছিল, measured capacity বা contractual guarantee নয়। Product/SRE-কে user journey, region, test profile, owner, evidence ও approval নথিভুক্ত করতে হবে। Registered/active user, peak ও average RPS, read/write mix, burst/hot-key distribution, storage growth, region, retention, RPO/RTO ও p99 target এখনো নির্দিষ্ট করতে হবে; তাই node/shard সংখ্যা বা capacity guarantee বানিয়ে বলা যাবে না।
প্রথম ধাপে HA PostgreSQL cluster-এর ভেতরে module-owned schema দিয়ে শুরু; load বাড়লে পৃথক bounded-context database, তারপর logical shard-এ ভাগ হবে। Query path ও ownership এখন থেকেই shard-ready, কিন্তু প্রমাণের আগে service/database fan-out নয়।
১৬.২ কোন ডেটা কোন স্টোরে থাকবে
PostgreSQL: identity, product, order, wallet ledger, subscription, workflow state ও অন্যান্য transactional source of truth।
Redis/Valkey: Phase 0/1-এ নয়। Read pressure, rate-limit, feed projection বা leaderboard-এর measured need এলে managed Memorystore যোগ করুন; cache হারালেও PostgreSQL থেকে rebuild হতে হবে।
GCP Pub/Sub: প্রথম decoupled async event use case এলে transactional outbox-এর সঙ্গে ব্যবহার; at-least-once delivery ধরে consumer-এ deduplication/idempotency। Phase 0-তে broker deploy বাধ্যতামূলক নয়।
Search: v1-তে PostgreSQL full-text; relevance, filtering বা volume-এর search SLO না মিললে OpenSearch-এ rebuildable projection যোগ করুন; canonical record PostgreSQL-এ থাকবে।
ClickHouse: Phase 0/1-এ নয়; high-volume impression/click/reading analytics-এর storage/queries PostgreSQL SLO-তে প্রভাব ফেললে পরে যোগ করুন। অপ্রয়োজনীয় raw event DB-তে রাখবেন না।
Google Cloud Storage: private bucket-এ encrypted media/document object, signed upload/download URL; PostgreSQL-এ metadata, object key, checksum ও access state। KYC object-এর access/retention আলাদা policy-তে নিয়ন্ত্রণ করুন।
Temporal: প্রথমে PostgreSQL state machine + outbox; payment/payout/moderation/media-এর দীর্ঘ retryable workflow জটিল ও failure-prone হলে durable workflow engine হিসেবে পরে মূল্যায়ন করুন। Ledger-এর বিকল্প নয়।
১৬.৩ সাধারণ column, ID ও type নিয়ম
নিচের table list-এ ID = UUID, TS = TIMESTAMPTZ; যেখানে common field পুনরাবৃত্তি হয়নি সেখানে mutable entity-তে created_at TS NOT NULL এবং updated_at TS NOT NULL থাকবে। Append-only table-এ occurred_at/created_at থাকবে; deleted_at শুধু পুনরুদ্ধারযোগ্য user-content-এ, ledger/audit/event-এ নয়। version INT optimistic update-এর জন্য প্রয়োজনমতো।
UUIDv7 business entity-র distributed ID হতে পারে; ID-তে PII/অর্থপূর্ণ তথ্য encode নয়। UUIDv7-কে shard key ধরে নেবেন না। Range-sharded/high-ingest table-এ high-order monotonic key hot range করতে পারে; shard/distribution key আগে, time/ID পরে রাখুন এবং benchmark করুন।
User-owned row-তে owner_user_id, organization/store-owned row-তে tenant_id/organization_id/store_id; একই query scope-এ থাকা table একই shard key দিয়ে co-locate হবে।
সময় UTC-তে TIMESTAMPTZ; money = amount_minor BIGINT + currency_code CHAR(3), floating point নয়; percentage/commission integer basis point (fee_bps); FX rate-এর জন্য NUMERIC।
Core relation column normalised; JSONB শুধু bounded/flexible metadata-তে, যেটি সাধারণত filter/join/sort করা হয় না। v1-তে full-text search PostgreSQL-এ; query/relevance/volume SLO না মিললে OpenSearch যোগ হবে।
Status TEXT + CHECK/lookup table এবং versioned migration; mutable PostgreSQL ENUM দিয়ে release আটকে রাখবেন না।
Foreign key একই module-owned schema ও একই shard-এর ভেতরে। অন্য schema/module/shard-এর row-তে FK নয়—একই PostgreSQL cluster-এ থাকলেও; public API/event/reference ID ব্যবহার। Sensitivity boundary-র জন্য private_data আলাদা schema, আলাদা role/grant-সহ।
Credential/token raw value নয়—hash/encrypted/tokenized reference। Secret, card PAN/CVV বা raw bank credential PostgreSQL-এ রাখা যাবে না।
১৬.৪ Schema ownership ও প্রধান table catalog
নিচের তালিকা বর্তমান ৮টি module এবং platform-wide identity, finance, ads, trust/support-এর baseline logical schema। প্রতিটি table-এর PK এবং মূল UNIQUE/CHECK boundary স্পষ্ট; একই schema ও shard-এর local entity reference-এ FK migration-এ যোগ হবে, তবে append-only snapshot/projection/retention-sensitive reference-এ relation contract অনুযায়ী ID-reference থাকতে পারে। Cross-schema reference কোনো FK নয়। Common timestamps উপরের নিয়মে প্রযোজ্য। প্রথম matrixটি schema-navigation quick index; critical write/read entity-গুলোর field ও constraint matrixটি এর পর, আর পূর্ণ table catalog ১৬.৫–১৬.১১-তে। API contract, privacy law ও actual query access-pattern অনুমোদনের পর migration-এ final constraint স্থির হবে।

Schema / owner
Core entities / canonical tables
Scale, partition & read-path notes
identity
users, profiles, user_emails, auth_identities, organizations, roles, permissions, preferences
User-owned key = user_id; global username/email uniqueness needs a directory or reservation mechanism once identity is sharded.
private_data
kyc_cases, kyc_documents
Separate grants/encryption and retention; store encrypted object references, not document bytes.
social
posts, comments, reactions, follow edges, friendships, stories, groups, conversations, messages
User/content reads by user_id; chat routes by conversation_id and uses time buckets; feed is an async read projection, not a giant graph join.
quiz
quizzes, versions, questions, options, attempts, answers, badges, leaderboard_projection
Transactional attempts/answers stay in PostgreSQL; leaderboard can be a rebuildable Redis/ClickHouse projection.
forum
categories, threads, replies, votes, tags, reputation_events, reports
Keyset pages by category/thread and activity time; moderation events remain auditable.
commerce
stores, products, variants, inventory balances/reservations, carts, checkout, orders, payment intents, shipments, returns, reviews
Store/order transaction scope; reserve inventory atomically; multi-store checkout fans out to per-store orders.
jobs
companies, job_listings, applications, resumes, skills, interviews, gigs, contracts, milestones
Company/applicant access paths in PostgreSQL; PostgreSQL full-text v1; geo/relevance search SLO না মিললে measured need + ADR-এর পর rebuildable OpenSearch projection।
stock_media
assets/versions/files, licenses, purchases, download grants, submissions, collections, royalty accruals
Binary files in GCS; catalog/rights in PostgreSQL; raw download/impression events are not a Phase 0/1 data store—choose retention/event sink only after volume, privacy and cost review।
blog
publications, posts/versions, series, topics, comments, reactions, bookmarks, subscriptions, newsletter issues, earning snapshots
Author/publication ownership; reading events in ClickHouse; earnings snapshot is not the financial authority.
wallet
accounts, ledger_transactions, ledger_entries, balance_projections, payouts
ACID double-entry append-only ledger; account/currency scope; reconcile projections against ledger.
billing
plans, subscriptions, invoices/lines, entitlement_grants, fee_rules, tax_profiles
Owner-scoped subscription/invoice data; retain invoice snapshots and effective-dated rules.
ads
advertisers, campaigns, ad_sets, ads, ad_reviews, budget_reservations
Campaign/budget/settlement state in PostgreSQL; impression/click/view events use the approved outbox/event pipeline, with a warehouse only after measured volume/privacy need and ADR।
growth
referral_codes, referrals, affiliate_accounts, affiliate_commissions
Enforce idempotent source/reward uniqueness; payable amounts settle through wallet ledger.
support
tickets, ticket_messages, ticket_events
Ticket-scoped chronological reads; enforce staff visibility and retention rules.
trust_safety
reports, moderation_cases, case_events, appeals
Strict least-privilege access; append-only case history and audited decisions.
platform
media_assets, notifications, audit_logs, outbox_events, inbox_dedup, idempotency_keys, feature_flags, module_registry, config_entries, shard_directory
Partition only high-volume time-series tables; media bytes in object storage; use logical-shard routing rather than host modulo.
tools module
No shared tools schema by default; each tool's persistent state belongs to its owning module or an explicitly named schema
Avoid a catch-all schema; define owner, retention, query pattern and migration contract before adding a table.


Critical entity
Primary / unique key
Key columns & invariants
Hot-path / scale handling
identity.users
PK(id)
username_key UNIQUE; display_name, status, home_region, locale, created_at, updated_at, deleted_at, version
UUIDv7 identifier; shard by user_id; globally unique username needs identity-directory coordination after sharding.
identity.user_emails
PK(id); UNIQUE(email_normalized)
user_id, verified_at, is_primary, created_at
Normalize before write; global email uniqueness must be coordinated, not app pre-check only.
social.posts
PK(id)
author_id, group_id, body_text/body_json, visibility, status, published_at, created_at, updated_at, deleted_at, version
Published author/time partial index; feed fan-out projection, with high-follower authors handled by pull/merge.
social.follow_edges
PK(follower_id,followee_id)
status, created_at; CHECK(follower_id <> followee_id)
Canonical edge for follow list; follow_edges_in is an idempotent reverse read projection.
social.messages
PK(conversation_id,bucket_start,message_id)
sender_id, kind, body_text, reply_to_message_id, status, created_at, edited_at, deleted_at
Route by conversation_id; time bucket and partition pruning for recent history; use cursor pagination.
commerce.orders
PK(id)
checkout_id, store_id, buyer_id, status, currency_code, subtotal/tax/shipping/total, placed_at, created_at, updated_at
One order per store in multi-store checkout; separate buyer/store history indexes and ACID order transitions.
commerce.inventory_balances
PK(store_id,warehouse_id,variant_id)
on_hand_qty, reserved_qty, version, updated_at; CHECK quantities >= 0
Reserve with conditional atomic update + idempotent reservation row; avoid oversell and hot-row retries.
commerce.payment_intents
PK(id); UNIQUE(provider,idempotency_key)
order_id, provider_intent_ref, amount_minor, currency_code, status, idempotency_key, created_at, updated_at
Provider calls outside DB transaction; persist retry key; no card PAN/CVV in platform database.
wallet.ledger_transactions
PK(id); UNIQUE(idempotency_scope,idempotency_key)
reference_type, reference_id, status, created_at, posted_at, reversal_of
Idempotent posting; posted transaction immutable; correct errors with a reversal, not edits.
wallet.ledger_entries
PK(entry_id)
transaction_id, account_id, side, amount_minor, currency_code, created_at, reversal_of_entry_id; amount > 0
Append-only double entry; debit=credit per transaction/currency before posting; reconcile projections.
wallet.balance_projections
PK(account_id)
available_minor, pending_minor, reserved_minor, version, updated_at
Derived cache/projection only; rebuild and reconcile from the ledger.
platform.outbox_events
PK(created_at,event_id)
aggregate_type/id/version, event_type, schema_version, payload_json, published_at, attempt_count, next_attempt_at
Commit in same transaction as aggregate; at-least-once relay + consumer inbox dedupe; time partition only when needed.
platform.notifications
PK(created_at,id)
recipient_id, type, entity_type/id, payload_json, read_at, expires_at
Recipient/time keyset reads; partial unread index; consider time partition + retention when volume justifies.
platform.audit_logs
PK(occurred_at,event_id)
tenant_id, actor_id, action, target_type/id, correlation_id, details_json
Append-only, time-partitioned retention; keep secrets and unnecessary PII out of audit payload.
platform.idempotency_keys
PK(scope,key)
request_hash, status, response_ref, created_at, expires_at
Same key + different request hash => reject; TTL/cleanup policy is explicit and auditable.
billing.subscriptions
PK(id)
owner_user_id OR owner_organization_id, plan_id, status, current_period_start/end, cancel_at, provider_subscription_ref
CHECK exactly one owner; index owner/status/period for entitlement and renewal reads.

১৬.৫ identity, access control ও private_data
identity.users: id UUID PK, username_key TEXT UNIQUE, display_name TEXT, status TEXT, home_region CHAR(2), locale TEXT, created_at TS, updated_at TS, deleted_at TS NULL, version INT।
identity.profiles: user_id UUID PK/FK, bio TEXT, avatar_media_id UUID NULL, cover_media_id UUID NULL, visibility TEXT, website_url TEXT NULL, updated_at TS।
identity.user_emails: id UUID PK, user_id UUID FK, email_normalized TEXT UNIQUE, verified_at TS NULL, is_primary BOOL, created_at TS। Email normalise করে lowercase/trim করুন; username/email global uniqueness shard করলে account directory/uniqueness service বা reservation table দরকার—application-only pre-check race-safe নয়।
identity.auth_identities: id UUID PK, user_id UUID FK, provider_code TEXT, provider_subject TEXT, email_snapshot TEXT NULL, linked_at TS, revoked_at TS NULL; UNIQUE(provider_code, provider_subject)।
Credentials/password/MFA/refresh session Google Cloud Identity Platform-এ managed; password hash, MFA secret বা refresh token app database-এ নয়। identity.auth_identities-এ শুধু internal user_id ↔ provider subject mapping রাখা হবে।
নিজস্ব refresh-token/session table নয়। Provider session revoke করতে Identity Platform controls ব্যবহার করুন; প্রয়োজন হলে token ছাড়া security/session audit event সংরক্ষণ করুন।
identity.devices: id UUID PK, user_id UUID, client_type TEXT, push_token_ciphertext BYTEA NULL, last_seen_at TS, revoked_at TS NULL।
identity.user_preferences: user_id UUID PK/FK, timezone TEXT, locale TEXT, privacy_settings JSONB, notification_settings JSONB, updated_at TS।
identity.organizations: id UUID PK, owner_user_id UUID, slug TEXT, name TEXT, status TEXT, home_region CHAR(2), created_at TS; UNIQUE(home_region, slug)।
identity.organization_members: organization_id UUID, user_id UUID, role_code TEXT, status TEXT, joined_at TS; PK(organization_id,user_id)।
identity.roles: id UUID PK, organization_id UUID NULL, scope_type TEXT, code TEXT, name TEXT, status TEXT; UNIQUE(organization_id,code) WHERE organization_id IS NOT NULL; UNIQUE(code) WHERE organization_id IS NULL।
identity.permissions: permission_code TEXT PK, module TEXT, resource TEXT, action TEXT। identity.role_permissions: PK(role_id,permission_code), permission_code TEXT FK। identity.role_assignments: id UUID PK, user_id UUID, role_id UUID, scope_type TEXT, scope_id UUID NULL, granted_by UUID, starts_at TS, expires_at TS NULL, revoked_at TS NULL।
private_data.kyc_cases: id UUID PK, user_id UUID, provider TEXT, country_code CHAR(2), status TEXT, submitted_at TS, reviewed_at TS NULL, retention_until TS। private_data.kyc_documents: id UUID PK, case_id UUID FK, document_type TEXT, encrypted_object_ref TEXT, sha256 BYTEA, uploaded_at TS, deleted_at TS NULL। Private schema-তে আলাদা DB role/field encryption; staff read access audited।
১৬.৬ social ও messaging
social.posts: id UUID PK, author_id UUID, group_id UUID NULL, body_text TEXT NULL, body_json JSONB NULL, visibility TEXT, status TEXT, comments_allowed BOOL, published_at TS NULL, created_at TS, updated_at TS, deleted_at TS NULL, version INT।
social.post_media: post_id UUID, position SMALLINT, media_id UUID, alt_text TEXT NULL; PK(post_id,position)। social.comments: id UUID PK, post_id UUID, author_id UUID, parent_comment_id UUID NULL, body_text TEXT, status TEXT, created_at TS, updated_at TS, deleted_at TS NULL।
social.follow_edges: follower_id UUID, followee_id UUID, status TEXT, created_at TS; PK(follower_id,followee_id), CHECK(follower_id <> followee_id)। social.follow_edges_in: followee_id UUID, follower_id UUID, created_at TS, source_version BIGINT; PK(followee_id,follower_id)। প্রথমটি canonical; দ্বিতীয়টি reverse/follower-list read projection, event থেকে idempotently update/rebuild।
social.friend_requests: id UUID PK, requester_id UUID, recipient_id UUID, status TEXT, created_at TS, responded_at TS NULL। social.friendships: low_user_id UUID, high_user_id UUID, status TEXT, created_at TS, accepted_at TS NULL; PK(low_user_id,high_user_id), low_user_id < high_user_id। social.blocks: blocker_id UUID, blocked_id UUID, created_at TS; PK(blocker_id,blocked_id)।
social.reactions: post_id UUID, actor_id UUID, reaction_type TEXT, created_at TS; PK(post_id,actor_id,reaction_type)। social.post_counters: post_id UUID PK, likes_count BIGINT, comments_count BIGINT, shares_count BIGINT, updated_at TS; rebuildable/approximate projection, প্রতি like-এ single hot counter row synchronously increment নয়।
social.groups: id UUID PK, owner_id UUID, name TEXT, visibility TEXT, status TEXT, created_at TS। social.group_members: group_id UUID, user_id UUID, role TEXT, status TEXT, joined_at TS; PK(group_id,user_id)। social.stories: id UUID PK, author_id UUID, media_id UUID, status TEXT, expires_at TS, created_at TS। High-volume story_view event ClickHouse/event stream-এ।
social.conversations: id UUID PK, conversation_type TEXT, created_by UUID, status TEXT, last_message_id UUID NULL, last_message_at TS NULL, created_at TS। social.conversation_members: conversation_id UUID, user_id UUID, role TEXT, joined_at TS, left_at TS NULL, last_read_message_id UUID NULL, muted_until TS NULL, last_activity_at TS; PK(conversation_id,user_id)।
social.messages: conversation_id UUID, bucket_start DATE, message_id UUID, sender_id UUID, kind TEXT, body_text TEXT NULL, reply_to_message_id UUID NULL, status TEXT, created_at TS, edited_at TS NULL, deleted_at TS NULL; PK(conversation_id,bucket_start,message_id)। Hash-partition/route by conversation_id; bucket_start recent-history query ও future wide-column migration-এ সীমা দেয়। social.message_attachments: conversation_id UUID, bucket_start DATE, message_id UUID, position SMALLINT, media_id UUID; PK(conversation_id,bucket_start,message_id,position)। Per-message read receipt কোটি user-message জুড়ে লিখবেন না; member-এর last_read_message_id watermark যথেষ্ট হলে সেটিই ব্যবহার।
১৬.৭ quiz ও forum
quiz.quizzes: id UUID PK, creator_id UUID, title TEXT, status TEXT, visibility TEXT, current_version_id UUID NULL, created_at TS, published_at TS NULL। quiz.quiz_versions: id UUID PK, quiz_id UUID, version_no INT, settings JSONB, created_at TS; UNIQUE(quiz_id,version_no)।
quiz.questions: id UUID PK, quiz_version_id UUID, position INT, question_type TEXT, prompt_json JSONB, points NUMERIC(8,2), required BOOL। quiz.question_options: id UUID PK, question_id UUID, position SMALLINT, option_json JSONB। quiz.answer_keys: question_id UUID PK, answer_json JSONB, explanation TEXT NULL, updated_at TS; client API-তে কখনো expose নয়।
quiz.attempts: id UUID PK, quiz_id UUID, quiz_version_id UUID, user_id UUID, status TEXT, started_at TS, submitted_at TS NULL, score NUMERIC(10,2) NULL, idempotency_key TEXT। quiz.attempt_answers: attempt_id UUID, question_id UUID, answer_json JSONB, awarded_points NUMERIC(8,2), answered_at TS; PK(attempt_id,question_id)। quiz.leaderboard_projection: quiz_id UUID, period_start TS, user_id UUID, score NUMERIC(12,2), rank BIGINT, updated_at TS; PK(quiz_id,period_start,user_id); high-volume ranking Redis/ClickHouse projection হতে পারে। quiz.badges: id UUID PK, code TEXT UNIQUE, name TEXT, criteria_json JSONB, status TEXT। quiz.user_badges: user_id UUID, badge_id UUID, awarded_at TS, source_attempt_id UUID NULL; PK(user_id,badge_id)।
forum.categories: id UUID PK, slug TEXT UNIQUE, parent_id UUID NULL, name TEXT, status TEXT, sort_order INT। forum.threads: id UUID PK, category_id UUID, author_id UUID, title TEXT, body_text TEXT, status TEXT, pinned_until TS NULL, last_activity_at TS, reply_count BIGINT, created_at TS, deleted_at TS NULL। forum.replies: id UUID PK, thread_id UUID, parent_reply_id UUID NULL, author_id UUID, body_text TEXT, status TEXT, created_at TS, deleted_at TS NULL।
forum.tags: id UUID PK, slug TEXT UNIQUE, name TEXT। forum.thread_tags: thread_id UUID, tag_id UUID; PK(thread_id,tag_id)। forum.thread_votes: thread_id UUID, user_id UUID, value SMALLINT, created_at TS; PK(thread_id,user_id)। forum.reply_votes: reply_id UUID, user_id UUID, value SMALLINT, created_at TS; PK(reply_id,user_id)। forum.reputation_events: id UUID PK, user_id UUID, source_type TEXT, source_id UUID, delta INT, occurred_at TS; UNIQUE(user_id,source_type,source_id)। forum.moderation_reports: id UUID PK, reporter_id UUID, target_type TEXT, target_id UUID, reason_code TEXT, status TEXT, assigned_to UUID NULL, created_at TS।
১৬.৮ commerce
commerce.stores: id UUID PK, owner_user_id UUID, organization_id UUID NULL, slug TEXT, name TEXT, status TEXT, base_currency CHAR(3), created_at TS। commerce.products: id UUID PK, store_id UUID, slug TEXT, title TEXT, description TEXT, category_id UUID NULL, status TEXT, published_at TS NULL, created_at TS, updated_at TS।
commerce.product_variants: id UUID PK, store_id UUID, product_id UUID, sku TEXT, options_json JSONB, price_minor BIGINT, currency_code CHAR(3), status TEXT, updated_at TS; UNIQUE(store_id,sku)। commerce.inventory_balances: store_id UUID, warehouse_id UUID, variant_id UUID, on_hand_qty BIGINT, reserved_qty BIGINT, version INT, updated_at TS; PK(store_id,warehouse_id,variant_id), CHECK(on_hand_qty >= 0 AND reserved_qty >= 0)।
commerce.inventory_reservations: id UUID PK, store_id UUID, order_id UUID, variant_id UUID, quantity BIGINT, state TEXT, expires_at TS, created_at TS। commerce.inventory_movements: id UUID PK, store_id UUID, warehouse_id UUID, variant_id UUID, quantity_delta BIGINT, reason TEXT, reference_type TEXT, reference_id UUID, occurred_at TS; immutable audit trail।
commerce.carts: id UUID PK, buyer_id UUID, store_id UUID, currency_code CHAR(3), status TEXT, expires_at TS, updated_at TS। commerce.cart_items: cart_id UUID, variant_id UUID, quantity INT, price_snapshot_minor BIGINT, currency_code CHAR(3), updated_at TS; PK(cart_id,variant_id)। commerce.checkout_sessions: id UUID PK, buyer_id UUID, idempotency_key TEXT, status TEXT, currency_code CHAR(3), total_minor BIGINT, expires_at TS; UNIQUE(buyer_id,idempotency_key)।
commerce.orders: id UUID PK, checkout_id UUID, store_id UUID, buyer_id UUID, status TEXT, currency_code CHAR(3), subtotal_minor BIGINT, tax_minor BIGINT, shipping_minor BIGINT, total_minor BIGINT, placed_at TS NULL, created_at TS, updated_at TS। Multi-store checkout-এ প্রতিটি store-এর আলাদা order; checkout_session parent। commerce.order_items: order_id UUID, line_no SMALLINT, product_id UUID NULL, variant_id UUID NULL, sku_snapshot TEXT, title_snapshot TEXT, quantity INT, unit_price_minor BIGINT, tax_minor BIGINT, line_total_minor BIGINT; PK(order_id,line_no)। Snapshot fields order time-এর মূল্য/নাম অক্ষত রাখে। commerce.payment_intents: id UUID PK, order_id UUID, provider TEXT, provider_intent_ref TEXT NULL, amount_minor BIGINT, currency_code CHAR(3), status TEXT, idempotency_key TEXT, created_at TS, updated_at TS; UNIQUE(provider,idempotency_key), provider_intent_ref-এ provider-scoped partial UNIQUE। commerce.payment_attempts: id UUID PK, payment_intent_id UUID, provider_reference TEXT NULL, status TEXT, failure_code TEXT NULL, attempted_at TS। commerce.refunds: id UUID PK, payment_intent_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, provider_reference TEXT NULL, idempotency_key TEXT, created_at TS; UNIQUE(payment_intent_id,idempotency_key)।
commerce.shipments: id UUID PK, order_id UUID, carrier TEXT, tracking_code TEXT, status TEXT, shipped_at TS NULL, delivered_at TS NULL। commerce.returns: id UUID PK, order_id UUID, requested_by UUID, reason_code TEXT, status TEXT, requested_at TS, resolved_at TS NULL। commerce.reviews: id UUID PK, product_id UUID, buyer_id UUID, order_item_id UUID, rating SMALLINT, body_text TEXT NULL, status TEXT, created_at TS; এক verified order item-এ সর্বোচ্চ এক review। Payment intent ও attempt commerce schema-তে; settlement-এর authoritative হিসাব wallet ledger-এ।
১৬.৯ jobs, stock_media ও blog
jobs.companies: id UUID PK, organization_id UUID, owner_user_id UUID, name TEXT, slug TEXT, status TEXT। jobs.job_listings: id UUID PK, company_id UUID, author_id UUID, title TEXT, body_text TEXT, status TEXT, employment_type TEXT, location_json JSONB, salary_min_minor BIGINT NULL, salary_max_minor BIGINT NULL, currency_code CHAR(3) NULL, pay_period TEXT NULL, published_at TS NULL, expires_at TS NULL।
jobs.resumes: id UUID PK, user_id UUID, title TEXT, media_object_id UUID, visibility TEXT, created_at TS। jobs.applications: id UUID PK, job_id UUID, applicant_id UUID, resume_id UUID NULL, status TEXT, cover_letter TEXT NULL, created_at TS, updated_at TS; UNIQUE(job_id,applicant_id) যদি পুনরায় apply না লাগে। jobs.skills: id UUID PK, slug TEXT UNIQUE, name TEXT। jobs.job_skills: job_id UUID, skill_id UUID, importance SMALLINT; PK(job_id,skill_id)। jobs.user_skills: user_id UUID, skill_id UUID, proficiency SMALLINT NULL, verified_at TS NULL; PK(user_id,skill_id)। jobs.interviews: id UUID PK, application_id UUID, scheduled_at TS, duration_min SMALLINT, mode TEXT, meeting_ref TEXT NULL, status TEXT, feedback_json JSONB NULL, created_at TS। jobs.application_events: id UUID PK, application_id UUID, actor_id UUID, event_type TEXT, payload_json JSONB, occurred_at TS।
jobs.gigs: id UUID PK, seller_id UUID, title TEXT, category_id UUID, status TEXT, price_minor BIGINT, currency_code CHAR(3), created_at TS। jobs.contracts: id UUID PK, gig_id UUID, buyer_id UUID, seller_id UUID, status TEXT, total_minor BIGINT, currency_code CHAR(3), created_at TS। jobs.milestones: id UUID PK, contract_id UUID, sequence_no SMALLINT, title TEXT, amount_minor BIGINT, status TEXT, due_at TS NULL, accepted_at TS NULL।
stock_media.contributor_profiles: user_id UUID PK, display_name TEXT, status TEXT, payout_account_id UUID NULL, tax_profile_id UUID NULL। stock_media.assets: id UUID PK, contributor_id UUID, title TEXT, description TEXT, asset_type TEXT, category_id UUID, status TEXT, current_version_id UUID NULL, published_at TS NULL।
stock_media.asset_versions: id UUID PK, asset_id UUID, version_no INT, moderation_status TEXT, metadata_json JSONB, created_at TS। stock_media.asset_files: id UUID PK, asset_version_id UUID, rendition TEXT, object_key TEXT, mime_type TEXT, size_bytes BIGINT, checksum BYTEA, width INT NULL, height INT NULL, duration_ms BIGINT NULL।
stock_media.licenses: id UUID PK, code TEXT, terms_version INT, terms_json JSONB, status TEXT। stock_media.collections: id UUID PK, owner_id UUID, title TEXT, visibility TEXT, created_at TS। stock_media.collection_assets: collection_id UUID, asset_id UUID, added_at TS; PK(collection_id,asset_id)। stock_media.asset_purchases: id UUID PK, buyer_id UUID, asset_id UUID, license_id UUID, order_id UUID, amount_minor BIGINT, currency_code CHAR(3), created_at TS। stock_media.download_grants: id UUID PK, purchase_id UUID, user_id UUID, expires_at TS, download_limit INT, remaining_downloads INT। stock_media.submissions: id UUID PK, contributor_id UUID, asset_id UUID, submitted_at TS, moderation_status TEXT, reviewer_id UUID NULL, reviewed_at TS NULL, feedback TEXT NULL। stock_media.royalty_accruals: id UUID PK, contributor_id UUID, asset_purchase_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, ledger_entry_id UUID NULL, created_at TS; UNIQUE(asset_purchase_id,contributor_id)। stock_media.royalty_statements: id UUID PK, contributor_id UUID, period_start DATE, period_end DATE, currency_code CHAR(3), payable_minor BIGINT, status TEXT, created_at TS; UNIQUE(contributor_id,period_start,period_end,currency_code)। Raw download/impression logs ClickHouse-এ; royalty accrual-এর source stock_media.royalty_accruals, final payout wallet ledger-এ; statement rebuildable reconciliation view।
blog.publications: id UUID PK, owner_user_id UUID, slug TEXT, title TEXT, status TEXT, custom_domain TEXT NULL, created_at TS। blog.publication_members: publication_id UUID, user_id UUID, role TEXT, status TEXT, joined_at TS; PK(publication_id,user_id)।
blog.posts: id UUID PK, publication_id UUID NULL, author_id UUID, slug TEXT, title TEXT, excerpt TEXT, content_json JSONB, version_no INT, status TEXT, visibility TEXT, published_at TS NULL, created_at TS, updated_at TS, deleted_at TS NULL। blog.post_versions: id UUID PK, post_id UUID, version_no INT, editor_id UUID, content_json JSONB, created_at TS; UNIQUE(post_id,version_no)।
blog.series: id UUID PK, publication_id UUID NULL, author_id UUID, slug TEXT, title TEXT, status TEXT, created_at TS; UNIQUE(author_id,slug)। blog.series_posts: series_id UUID, post_id UUID, position INT; PK(series_id,post_id), UNIQUE(series_id,position)। blog.topics: id UUID PK, slug TEXT UNIQUE, name TEXT। blog.post_topics: post_id UUID, topic_id UUID; PK(post_id,topic_id)। blog.comments: id UUID PK, post_id UUID, author_id UUID, parent_comment_id UUID NULL, body_text TEXT, status TEXT, created_at TS। blog.bookmarks: user_id UUID, post_id UUID, created_at TS; PK(user_id,post_id)। blog.reactions: post_id UUID, user_id UUID, reaction_type TEXT, created_at TS; PK(post_id,user_id,reaction_type)।
blog.author_subscriptions: id UUID PK, subscriber_id UUID, author_id UUID NULL, publication_id UUID NULL, status TEXT, created_at TS; একই subscriber-target unique; CHECK ঠিক একটি target। blog.newsletter_issues: id UUID PK, publication_id UUID, post_id UUID NULL, subject TEXT, status TEXT, scheduled_at TS NULL, sent_at TS NULL, provider_job_id TEXT NULL। blog.partner_applications: id UUID PK, user_id UUID, status TEXT, applied_at TS, reviewed_by UUID NULL, reviewed_at TS NULL। blog.earning_snapshots: author_id UUID, period_start DATE, period_end DATE, amount_minor BIGINT, currency_code CHAR(3), source_count BIGINT, status TEXT; PK(author_id,period_start); হিসাবের authority wallet ledger, snapshot নয়। Reading heartbeat/event ClickHouse-এ।
১৬.১০ wallet ও billing
wallet.accounts: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, currency_code CHAR(3), status TEXT, created_at TS; CHECK ঠিক একটি owner field non-NULL; partial UNIQUE(owner_user_id,currency_code) WHERE owner_user_id IS NOT NULL এবং partial UNIQUE(owner_organization_id,currency_code) WHERE owner_organization_id IS NOT NULL। wallet.ledger_transactions: id UUID PK, idempotency_scope TEXT, idempotency_key TEXT, reference_type TEXT, reference_id UUID, status TEXT, created_at TS, posted_at TS NULL, reversal_of UUID NULL; UNIQUE(idempotency_scope,idempotency_key)।
wallet.ledger_entries: entry_id UUID PK, transaction_id UUID, account_id UUID, side TEXT CHECK(side IN ('debit','credit')), amount_minor BIGINT CHECK(amount_minor > 0), currency_code CHAR(3), created_at TS, memo TEXT NULL, reversal_of_entry_id UUID NULL। Entry immutable; একই transaction/currency-তে debit ও credit মোট সমান না হলে post হবে না; ভুল ঠিক করতে reversal entry, পুরোনো row edit/delete নয়।
wallet.balance_projections: account_id UUID PK, available_minor BIGINT, pending_minor BIGINT, reserved_minor BIGINT, version BIGINT, updated_at TS; rebuild/reconcile ledger থেকে। Order/payment lifecycle ও provider reference commerce.payment_intents/payment_attempts-এ; wallet ledger-এ settlement ও account-to-account movement-ই authoritative।
Refund lifecycle commerce.refunds-এ। wallet.payouts: id UUID PK, account_id UUID, provider TEXT, provider_payout_ref TEXT NULL, amount_minor BIGINT, currency_code CHAR(3), status TEXT, idempotency_key TEXT, requested_at TS, settled_at TS NULL। wallet.payout_items: payout_id UUID, ledger_entry_id UUID; PK(payout_id,ledger_entry_id), amount_minor BIGINT।
billing.plans: id UUID PK, code TEXT, version INT, price_minor BIGINT, currency_code CHAR(3), interval TEXT, status TEXT, effective_at TS। billing.subscriptions: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, plan_id UUID, status TEXT, current_period_start TS, current_period_end TS, cancel_at TS NULL, provider_subscription_ref TEXT NULL; CHECK ঠিক একটি owner field non-NULL।
billing.subscription_items: id UUID PK, subscription_id UUID, entitlement_code TEXT, quantity BIGINT, source_id UUID। billing.invoices: id UUID PK, customer_user_id UUID NULL, customer_organization_id UUID NULL, status TEXT, currency_code CHAR(3), subtotal_minor BIGINT, tax_minor BIGINT, total_minor BIGINT, issued_at TS, due_at TS NULL, paid_at TS NULL। billing.invoice_lines: invoice_id UUID, line_no SMALLINT, description TEXT, quantity NUMERIC(12,3), unit_price_minor BIGINT, tax_minor BIGINT, total_minor BIGINT, period_start TS NULL, period_end TS NULL; PK(invoice_id,line_no)।
billing.entitlement_grants: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, entitlement_code TEXT, value_json JSONB, source_type TEXT, source_id UUID, starts_at TS, expires_at TS NULL, status TEXT। billing.fee_rules: id UUID PK, module TEXT, category TEXT, level TEXT, plan_id UUID NULL, country_code CHAR(2), fee_bps INT, min_fee_minor BIGINT NULL, currency_code CHAR(3), effective_at TS, expires_at TS NULL, version INT। billing.tax_profiles: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, country_code CHAR(2), tax_id_ciphertext BYTEA NULL, status TEXT, updated_at TS।
১৬.১১ ads, growth, support, trust_safety ও platform
ads.advertisers: id UUID PK, organization_id UUID, billing_account_id UUID, status TEXT। ads.campaigns: id UUID PK, advertiser_id UUID, name TEXT, objective TEXT, budget_minor BIGINT, currency_code CHAR(3), status TEXT, starts_at TS, ends_at TS NULL। ads.ad_sets: id UUID PK, campaign_id UUID, placement TEXT, targeting_json JSONB, bid_minor BIGINT, budget_minor BIGINT, currency_code CHAR(3), status TEXT।
ads.ads: id UUID PK, ad_set_id UUID, media_id UUID, click_url TEXT, status TEXT, review_status TEXT। ads.ad_reviews: id UUID PK, ad_id UUID, reviewer_id UUID NULL, decision TEXT, reason_code TEXT NULL, created_at TS, decided_at TS NULL। ads.placement_rules: id UUID PK, module TEXT, slot TEXT, cadence_json JSONB, frequency_cap INT, status TEXT, version INT। ads.budget_reservations: id UUID PK, ad_set_id UUID, idempotency_key TEXT, amount_minor BIGINT, status TEXT, created_at TS, settled_at TS NULL; UNIQUE(ad_set_id,idempotency_key)। Impression/click/view raw events ClickHouse-এ; PostgreSQL শুধু campaign, budget reservation, settlement ও reconciliation aggregate রাখে।
growth.referral_codes: id UUID PK, owner_user_id UUID, code TEXT UNIQUE, status TEXT, created_at TS। growth.referrals: id UUID PK, code_id UUID, referee_user_id UUID, status TEXT, qualified_at TS NULL, reward_minor BIGINT NULL, currency_code CHAR(3) NULL; referee uniqueness। growth.affiliate_accounts: id UUID PK, user_id UUID UNIQUE, status TEXT, payout_account_id UUID NULL। growth.affiliate_commissions: id UUID PK, affiliate_account_id UUID, source_type TEXT, source_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, ledger_entry_id UUID NULL, created_at TS।
support.tickets: id UUID PK, requester_id UUID, assigned_staff_id UUID NULL, category TEXT, priority SMALLINT, status TEXT, created_at TS, updated_at TS। support.ticket_messages: id UUID PK, ticket_id UUID, author_id UUID, body_text TEXT, visibility TEXT, created_at TS। support.ticket_events: id UUID PK, ticket_id UUID, actor_id UUID, event_type TEXT, payload_json JSONB, occurred_at TS।
trust_safety.reports: id UUID PK, reporter_id UUID, target_type TEXT, target_id UUID, reason_code TEXT, evidence_ref TEXT NULL, status TEXT, created_at TS। trust_safety.moderation_cases: id UUID PK, target_type TEXT, target_id UUID, queue TEXT, severity SMALLINT, assigned_to UUID NULL, status TEXT, created_at TS, closed_at TS NULL। trust_safety.case_events: id UUID PK, case_id UUID, actor_id UUID, action TEXT, reason TEXT NULL, occurred_at TS। trust_safety.appeals: id UUID PK, case_id UUID, appellant_id UUID, status TEXT, reviewer_id UUID NULL, submitted_at TS, decided_at TS NULL।
platform.media_assets: id UUID PK, owner_id UUID, object_key TEXT UNIQUE, storage_provider TEXT, mime_type TEXT, size_bytes BIGINT, checksum BYTEA, scan_status TEXT, created_at TS, retention_until TS NULL। Metadata only; binary object Google Cloud Storage-এ। platform.notifications: created_at TS, id UUID, recipient_id UUID, type TEXT, entity_type TEXT NULL, entity_id UUID NULL, payload_json JSONB, read_at TS NULL, expires_at TS NULL; PK(created_at,id); id UUID globally generated; partitioned table-এ global uniqueness DB constraint-এ enforce হয় না। platform.notification_preferences: user_id UUID, channel TEXT, category TEXT, enabled BOOL, updated_at TS; PK(user_id,channel,category)।
platform.outbox_events: created_at TS, event_id UUID, aggregate_type TEXT, aggregate_id UUID, aggregate_version BIGINT, event_type TEXT, schema_version INT, payload_json JSONB, published_at TS NULL, attempt_count INT, next_attempt_at TS NULL; PK(created_at,event_id); event_id UUIDv7 globally generated, কিন্তু partitioned table-এ global uniqueness আলাদা DB constraint নয়। platform.inbox_dedup: consumer_name TEXT, event_id UUID, processed_at TS; PK(consumer_name,event_id)। platform.idempotency_keys: scope TEXT, key TEXT, request_hash BYTEA, status TEXT, response_ref TEXT NULL, created_at TS, expires_at TS; PK(scope,key)।
platform.audit_logs: occurred_at TS, event_id UUID, tenant_id UUID NULL, actor_id UUID NULL, action TEXT, target_type TEXT, target_id UUID NULL, correlation_id UUID NULL, details_json JSONB; PK(occurred_at,event_id), append-only। platform.feature_flags: flag_key TEXT PK, module TEXT, rule_json JSONB, status TEXT, updated_at TS। platform.module_registry: module_id TEXT PK, version TEXT, manifest_json JSONB, status TEXT, registered_at TS, updated_at TS। platform.config_entries: environment TEXT, config_key TEXT, value_json JSONB, version INT, updated_at TS; PK(environment,config_key); secret নয়। platform.shard_directory: entity_kind TEXT, logical_shard_id INT, cluster_id TEXT, region TEXT, status TEXT, routing_version INT, moved_at TS NULL; PK(entity_kind,logical_shard_id)।
১৬.১২ Index ও query performance
Index query pattern দেখে, প্রতিটি filter/sort column-এ অন্ধভাবে নয়। B-tree composite index-এ leading column equality ও তারপর range/order columns রাখুন; partial index কেবল query predicate-এর সাথে মিলে এমন active/published row-এ। Low-cardinality status একা leading index নয়। GIN/JSONB, trigram বা covering index কেবল measured query-তে; index নিজেও disk/write/vacuum cost বাড়ায়।
প্রধান query-driven index pattern নিচের matrix-এ; measured query ও data distribution দেখে final index বেছে নিন। Unique business rule DB constraint-এও দিন—শুধু application pre-check race-safe নয়।
Deep page-এ OFFSET নয়; cursor/keyset: WHERE (created_at,id) < (:cursor_time,:cursor_id) ORDER BY created_at DESC,id DESC LIMIT :n। SELECT *, N+1 query ও giant unbounded JOIN এড়ান; response-এ দরকারি কলামই পড়ুন। বাস্তব data distribution-এ EXPLAIN (ANALYZE, BUFFERS) ও pg_stat_statements দিয়ে plan/latency দেখুন; index যোগ করে একই traffic-এ before/after তুলনা করুন। Stale-tolerant PostgreSQL reads—যেমন profile/feed metadata ও reporting—read replica-তে route করা যায়; replica lag monitor করুন; read-after-write primary-তে, আর v1-তে user-facing text search PostgreSQL full-text-এ; search SLO ব্যর্থ হলে OpenSearch যোগ করুন।
Feed-এর জন্য read-এ পুরো follow graph × posts JOIN নয়। Post publish event থেকে normal author-এর feed reference asynchronous fan-out; খুব বড় follower account pull/merge path-এ, threshold মেট্রিক দিয়ে tune। Feed entry-তে post_id/author_id/time/score reference থাকবে, full post copy নয়। Counter, leaderboard ও search index rebuildable projection; hot counter-এ write sharding/periodic aggregation।

Query / access pattern
Index shape (example)
Guardrail / why
Identity lookup by normalized email
UNIQUE identity.user_emails(email_normalized)
Global uniqueness across shards needs an identity directory/uniqueness reservation; DB pre-check alone races.
Latest public posts by author
social.posts(author_id, published_at DESC, id DESC) WHERE status='published' AND deleted_at IS NULL
Partial index only helps when query predicate matches; keep index count measured.
Followers of a user
social.follow_edges_in(followee_id, follower_id)
Reverse read projection; rebuild/idempotently update from canonical follow_edges events.
Accounts followed by a user
social.follow_edges(follower_id, followee_id)
Canonical edge key supports a bounded per-user graph lookup.
Recent messages in a conversation
social.messages(conversation_id, bucket_start DESC, message_id DESC)
Use keyset cursor + conversation/time partition pruning; never page deep history with OFFSET.
Buyer order history
commerce.orders(buyer_id, created_at DESC, id DESC)
Cursor on (created_at,id); load only needed columns.
Store order history
commerce.orders(store_id, created_at DESC, id DESC)
Separate buyer and seller/store access paths; avoid one oversized mixed index.
Ledger history by account
wallet.ledger_entries(account_id, created_at DESC, entry_id)
Append-only immutable ledger; reconcile derived balance projection.
Unpublished outbox relay
platform.outbox_events(created_at, event_id) WHERE published_at IS NULL
Partial index keeps poller focused; at-least-once publish + inbox dedupe.
Unread notification inbox
platform.notifications(recipient_id, created_at DESC, id) WHERE read_at IS NULL
Cursor pagination; on time-partitioned table the PK also includes created_at.

১৬.১৩ Partitioning ও horizontal sharding আলাদা
PostgreSQL declarative partitioning একই cluster-এর বড় logical table-কে range/list/hash physical child table-এ ভাগ করে; এটি নিজে নতুন database node যোগ করে না। কেবল সত্যিই বড় append/retention table—যেমন platform.audit_logs, platform.outbox_events, platform.notifications বা short-retention event log—প্রয়োজন হলে partition করুন। বর্তমান §১৬ baseline-এ candles শুধু scaling example; অন্যত্র financial market-data feature/table, instrument, exchange, timeframe বা retention requirement সংজ্ঞায়িত নেই। Stock Media/product inventory-কে securities data ধরে candles schema বানাবেন না; product requirement নিশ্চিত হলে তখন আলাদা domain design করুন। Event/audit-এ occurred_at range এবং notifications-এ created_at range (সাধারণত মাসভিত্তিক); retention অনুমোদিত হলে DROP/DETACH partition। Partition আগেই তৈরি, pruning monitor; notifications ও outbox-এর composite PK-তে partition key বাধ্যতামূলক, external global-ID lookup আলাদা route/index লাগতে পারে। সব table partition করবেন না। Query-তে partition key না থাকলে pruning হবে না। Partitioned table-এ PRIMARY KEY/UNIQUE constraint-এ partition key অন্তর্ভুক্ত করতে হয়—তাই key ও lookup path আগে design করুন।
উদাহরণ audit table:
CREATE TABLE platform.audit_logs (
  occurred_at TIMESTAMPTZ NOT NULL,
  event_id UUID NOT NULL,
  tenant_id UUID,
  actor_id UUID,
  action TEXT NOT NULL,
  target_type TEXT NOT NULL,
  target_id UUID,
  correlation_id UUID,
  
  details_json JSONB NOT NULL DEFAULT '{}',
  PRIMARY KEY (occurred_at, event_id)
) PARTITION BY RANGE (occurred_at);

audit_logs-এর মাসিক child partition নির্দিষ্ট range-এ তৈরি হবে; (occurred_at,event_id) PK partition key অন্তর্ভুক্ত করে। Unique event_id একা database constraint হিসেবে global নয়; event ID generation এবং lookup contract সেটি মাথায় রেখে করতে হবে।
Horizontal sharding হলো rows/traffic একাধিক independent PostgreSQL cluster/node-এ পাঠানো; এটিই write/storage capacity বাড়ায়। Query access pattern অনুযায়ী key: user-owned = user_id; organization/seller data = organization_id/store_id; chat = conversation_id। একই key-র সম্পর্কিত table co-locate করুন; tenant_id/shard key WHERE ও JOIN-এ রাখুন। High-cardinality, মোটামুটি even-distributed key নিন; status/country/timestamp একা distribution key নয়।
Physical server সংখ্যা বদলালে সব row re-hash না করতে stable logical shard রাখুন; platform.shard_directory logical_shard → cluster/region map করবে। Physical host modulo সরাসরি application-এ hard-code নয়। Hot user/tenant/conversation আলাদা shard-এ isolate করা যাবে। Map move-এ backfill/checkpoint → replication catch-up → shadow read/reconcile → controlled route switch → rollback window; সফল validation ছাড়া পুরোনো copy drop নয়। Citus বিবেচনা করলে tenant_id দিয়ে colocate করা table-গুলোকে query-তে একই tenant filter দিতে হবে।
১৬.১৪ Transaction, retry ও consistency boundary
Identity uniqueness, order state, inventory reservation, wallet ledger/payment posting = primary/ACID transaction; read-after-write দরকার হলে primary-তে পড়ুন। Feed, counters, search, analytics, notification delivery ও recommendations = eventual/read projection; replica/cache lag গ্রহণযোগ্য নাকি নয় স্পষ্ট করুন।
HTTP request, GCP Pub/Sub message (when used) ও provider callback retry হবে ধরে নিন। Order/payment/payout/credit posting-এ scope+idempotency_key unique; একই key ভিন্ন request_hash-এ এলে reject। Business row এবং outbox_events একই PostgreSQL transaction-এ commit; relay at-least-once publish; consumer inbox_dedup ও idempotent handler দিয়ে duplicate সামলাবে। Network/API call খোলা DB transaction-এর ভেতরে নয়।
একটি module/shard-এর ভিতরে local transaction; multi-store checkout, payment, payout ও cross-module flow-তে প্রথমে PostgreSQL state machine + outbox, idempotency, compensation ও reconciliation ব্যবহার করুন। Long-running retryable flow জটিল হলে Temporal/Saga যোগ করুন। Distributed two-phase commit/সব module জুড়ে synchronous JOIN নয়। Wallet ledger append-only double-entry; balance projection ledger-এর সাথে দৈনিক/চলমান reconcile; orders ও inventory state workflow দিয়ে সমন্বয়।
১৬.১৫ Connection, security, backup ও operation
প্রতি user-এর জন্য DB connection নয়। Stateless app-এর bounded pool + PgBouncer/managed pool; pool budget = replica-সহ PostgreSQL max_connections-এর নিচে, জরুরি admin slot আলাদা। Transaction pooling চালালে SET, LISTEN, session-level advisory lock, temp table ও prepared statement feature-গুলো compatibility test করুন; pooling mode বদলালে application behavior test বাধ্যতামূলক।
Module/app/worker/operator অনুযায়ী least-privilege DB role; API, migration, worker ও analytics আলাদা credential। In-transit TLS 1.3, at-rest/backup AES-256 বা provider-equivalent encryption, private network, secret manager, PII schema-তে tighter grants, tenant scope সব query-তে। RLS defense-in-depth হতে পারে, কিন্তু connection pooling-এর transaction-scoped context দিয়ে integration test ছাড়া একমাত্র security boundary নয়। Consent, data export/delete, retention ও legal hold-এর workflow আলাদা; deletion request-এ legal/financial retention মানুন, immutable ledger/audit row edit নয়—প্রযোজ্য হলে PII redact/anonymise করুন। Data residency home_region/organization policy দিয়ে স্থির করুন; sensitive audit payload-এ secret/PII নয়।
Backup: encrypted base backup + WAL/PITR, cross-region copy যেখানে আইনসম্মত, নির্ধারিত RPO/RTO, নিয়মিত restore drill। Schema change শুধু versioned Prisma Migrate দিয়ে; generated SQL review, staging rehearsal ও production approval বাধ্যতামূলক; TypeORM/Atlas আলাদা migration path নয়। Migration: expand → backfill → dual-read/validate → cutover → contract; বড় backfill batch/checkpoint/rate-limit-এ, lock দীর্ঘ নয়। Index online করতে CREATE INDEX CONCURRENTLY (transaction block-এর বাইরে); maintenance window ও rollback plan। Autovacuum, bloat, WAL/checkpoint, replica lag, lock wait, connection pool wait, dead tuple, disk growth, per-shard skew ও outbox lag monitor।
১৬.১৬ Build sequence, বড় প্রতিষ্ঠানের pattern ও source
Phase 0/1: একটি HA PostgreSQL primary + standby/read replica, schema/module ownership, PgBouncer, backup/PITR, constraints, query dashboards, migrations ও outbox চালু করুন। Production-like load test-এ peak read/write QPS, p95/p99, hot-key/celebrity tenant, failover, replica lag, storage/index growth মেপে capacity budget নির্ধারণ করুন।
Phase 2: যে bounded context-এর QPS/retention/availability আলাদা, সেটির DB/replica pool আলাদা করুন; API/event contract, data owner, migration ও reconciliation আগে। Phase 3: প্রমাণিত write/storage bottleneck-এ logical shards এবং routing directory; shard placement, hot-shard isolation, online movement drill। Phase 4: শুধু matching workload-এর জন্য Scylla/Cassandra বা distributed SQL/graph/warehouse বিবেচনা; PostgreSQL transactional core ও অন্য module অকারণে migrate নয়। Physical sizing, shard count ও SLO-র সংখ্যা traffic forecast/load test ছাড়া স্থির নয়।
বড় ব্যবস্থার থেকে নেওয়া প্রযোজ্য pattern (copy-paste নয়): Instagram Engineering-এর PostgreSQL sharding write-up-এ logical shard-কে physical server থেকে আলাদা করে map করার পদ্ধতি; Meta TAO-তে read-heavy social graph-এর জন্য typed object/association API, distributed caching ও shard placement; Discord-এর message store-এ channel + time bucket দিয়ে বড় partition সীমিত করা এবং data service/request coalescing দিয়ে hot partition-এর চাপ কমানো; Citus-এ tenant distribution key ও co-location; Google Spanner guidance-এ range-sharded store-এ monotonically increasing leading key থেকে hotspot সতর্কতা। এই নকশায় তাই relational source-of-truth দিয়ে শুরু, hot query-র read projection আলাদা, workload প্রমাণ হলে shard/store extraction।
রেফারেন্স (নীতি যাচাই ও implementation detail):
PostgreSQL 18 (Cloud SQL baseline), Table Partitioning: https://www.postgresql.org/docs/18/ddl-partitioning.html
PostgreSQL 18 (Cloud SQL baseline), Multicolumn Indexes ও Partial Indexes: https://www.postgresql.org/docs/18/indexes-multicolumn.html ; https://www.postgresql.org/docs/18/indexes-partial.html
PgBouncer, Pooling modes & feature compatibility: https://www.pgbouncer.org/features.html
Google Cloud Spanner, Schema design best practices (hotspot/key distribution): https://cloud.google.com/spanner/docs/schema-design
Citus, Choosing Distribution Column / co-location: https://docs.citusdata.com/en/stable/sharding/data_modeling.html
Instagram Engineering, Sharding & IDs at Instagram: https://instagram-engineering.com/sharding-ids-at-instagram-1cf5a71e5a5c
Meta Engineering, TAO: The power of the graph: https://engineering.fb.com/2013/06/25/core-infra/tao-the-power-of-the-graph/
Discord Engineering, How Discord Stores Trillions of Messages: https://discord.com/blog/how-discord-stores-trillions-of-messages
Stripe API, Idempotent requests: https://docs.stripe.com/api/idempotent_requests
১৭. সার্ভার ও রানটাইম আর্কিটেকচার
১৭.১ নির্বাচিত Production Baseline (Phase 0/1)
একটিই বাস্তবায়নযোগ্য baseline: pnpm workspace + Turborepo monorepo; TypeScript strict; Next.js web/PWA; NestJS + Fastify modular monolith; Prisma + Prisma Migrate; PostgreSQL major 18 (GCP Cloud SQL); Cloudflare edge; GKE Standard regional Delhi (asia-south2) target; private Google Cloud Storage; managed Identity Platform; Terraform + GitHub Actions + Artifact Registry; OpenTelemetry → GCP managed Logging/Monitoring/Trace। যাচাইকৃত version pin ও upgrade rule §৩৭.১-এ।
Redis/Memorystore, Go/Python service, pgvector, OpenSearch, Temporal, ClickHouse, Kafka/NATS, self-hosted analytics/observability, Argo CD, React Native ও media vendor Phase 0/1 dependency নয়। কোনোটি চালুর আগে use case, owner, measurable evidence, acceptance test, budget/security impact ও ADR অনুমোদিত হবে; শুধু Port নাম থাকা মানে adapter/service deploy নয়।
Production-এর আগে Delhi region/zone/quota availability, Cloud SQL version/tier, Cloudflare/GCP edge path, Dhaka RTT, data-transfer/cost এবং failover/restore load-test evidence দিয়ে যাচাই করুন; এগুলো design choice বা service SLA থেকে app capacity guarantee হয় না।
১৭.২ Edge, Gateway ও Fallback
Production path: Cloudflare DNS/CDN/WAF → GKE Gateway API (GKE controller) → Google Cloud external Application Load Balancer → stateless Next.js/NestJS workloads। এই path-এ আলাদা Nginx/Envoy gateway deploy নয়। Nginx কেবল আলাদা single-VM prototype/fallback-এর জন্য; এটি নির্বাচিত production ingress নয়। GKE-managed node image ব্যবহার হবে; Ubuntu VM baseline নয়।
১৭.৩ কোন কাজ কোথায় চলবে?

Workload
Runtime / where it runs
Decision
Web / SSR
Node.js LTS container; Kubernetes Deployment
Next.js; stateless; CDN for public/static assets.
Core API
Node.js LTS container; separate Kubernetes Deployment
NestJS + Fastify modular monolith; horizontal pods; bounded DB pool.
Async jobs
Optional worker Deployment/pool only when a distinct background workload exists
NestJS worker when needed; PostgreSQL outbox first, GCP Pub/Sub when decoupling is needed; Temporal/Go/Python only after measured complexity or performance need.
State / data
Private GCP data services, separate from app nodes
Cloud SQL for PostgreSQL (asia-south2, private IP, regional HA) + private Cloud Storage; Pub/Sub managed only when used. Memorystore, OpenSearch, pgvector, Temporal and ClickHouse are deferred until their workload/metrics justify them.


১৭.৪ Autoscale কীভাবে হবে?

Target
Starting rule
How it scales / guardrail
Web + API pods
HPA policy only after load-test; replica bounds, CPU target and any custom metric are TBD, evidence-based release configuration—not approved values in this document
Use only load-tested metrics; configure topology spread across eligible approved zones; SRE/Finance approve capacity cap before production.
Worker pods
No worker deployment until a distinct workload exists; then derive replica bounds, concurrency and scaling metric from a load test, worker SLO and approved budget; no KEDA dependency.
Use CPU only if it predicts the worker bottleneck; add Pub/Sub backlog/oldest-message-age only when the approved worker SLO requires it; set retry/concurrency caps and alert thresholds from evidence.
Kubernetes nodes
Node count, pool types and autoscaler bounds remain TBD until zone/quota checks, representative load tests and budget approval; add a separate workload pool only when that workload is deployed.
GKE Cluster Autoscaler adds nodes for unschedulable Pods; safe drain before scale-in; cap max by CPU quota/budget.
PostgreSQL
Cloud SQL regional HA; no HPA
Cloud SQL resize/read replica only on measured CPU, I/O, pool wait and replica lag; cap connections.


১৭.৫ Production guardrail
Workloads-এ readiness, graceful shutdown ও topology spread থাকবে। GKE regional control-plane SLA হলো provider-এর service-specific শর্ত—deployment sign-off-এ বর্তমান scope/terms যাচাই করুন; এটি application uptime guarantee নয়। Cloud SQL regional HA, zone/quota support, all-in GKE/VM/Cloud SQL/LB/egress/observability price, Dhaka RTT, load test, failover ও restore drill production-পূর্ব evidence gate; কোনো fixed total cost, app-capacity বা app-SLO figure এখানে অনুমান করা হয়নি।
১৭.৬ Official references
GKE Gateway API / Load Balancer: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/gateway-api
Autoscaling (HPA, GKE Cluster Autoscaler): https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/ ; https://docs.cloud.google.com/kubernetes-engine/docs/how-to/cluster-autoscaler
GCP service references: Pub/Sub https://docs.cloud.google.com/pubsub/docs/overview ; Identity Platform https://docs.cloud.google.com/identity-platform/docs ; Cloud Monitoring https://docs.cloud.google.com/monitoring/docs/collect-metrics-overview
Regional GKE / C4 machine family / Delhi zones: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/regional-clusters ; https://docs.cloud.google.com/compute/docs/general-purpose-machines ; https://docs.cloud.google.com/compute/docs/regions-zones
Cloud SQL HA: https://docs.cloud.google.com/sql/docs/postgres/high-availability ; GKE pricing/SLA: https://cloud.google.com/kubernetes-engine/pricing ; Ingress-NGINX retirement: https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/
১৮. API ডিজাইন
স্টাইল: REST (OpenAPI 3.1) /api/v1/<module>/<resource>; Realtime = WebSocket/SSE; Cursor-based Pagination; Consistent Error Format { code, message, details, traceId }।
Versioning: /v1, /v2 — ব্রেকিং চেঞ্জ শুধু নতুন ভার্সনে।
Validation: Shared Schema (zod) — Frontend ও Backend একই নিয়ম।
Idempotency-Key হেডার (Payment, Order, Apply); Rate Limit ইউজার/IP/Endpoint ভিত্তিক।
Internal কমিউনিকেশন: Go/Python service extraction কেবল পরে; synchronous contract হলে HTTP/gRPC, asynchronous domain event হলে GCP Pub/Sub; Frontend → শুধু API Gateway।
Caching Headers: ETag, Cache-Control; Next.js Server Component Cache + TanStack Query Stale-while-revalidate।
১৯. সিকিউরিটি ও প্রাইভেসি
OWASP Top 10: Input Validation, Parameterized Query, Output Encoding, CSRF/XSS Protection, CSP, Secure Cookie (HttpOnly, SameSite)।
Credentials/MFA/refresh tokens: Google Cloud Identity Platform (never in app DB); Secrets: GCP Secret Manager; GKE Workload Identity + GitHub OIDC federation (no long-lived keys), least-privilege IAM; Encryption: TLS 1.3 (Transit), AES-256 (At Rest), Sensitive Field Encryption (NID, Bank Info)।
WAF + DDoS Protection, Bot Detection, Captcha (Turnstile), Brute-force Lockout।
File Upload: Type/Size Whitelist, Virus Scan, সব ফাইল আলাদা ডোমেইন থেকে সার্ভ।
Payment: Tokenization, Webhook Signature Verify, PCI-DSS Scope কমানো।
Privacy: consent, data minimization, access/export/correction/deletion and audit workflows per the counsel-approved market matrix; GDPR-style is not a claim of applicability (§37.5)।
Dependency Scan (Dependabot, Trivy), SAST/DAST, Regular Penetration Test, Bug Bounty (পরে)।
২০. পারফরম্যান্স ও রিলায়েবিলিটি
Frontend: Server Components, Streaming, Route-level Code Splitting, Image Optimization, Font Subsetting (বাংলা), Virtualized List, Prefetch, Service Worker Cache।
Backend: PostgreSQL query/pool ঠিক রাখা, Batch/Bulk Query, N+1 প্রতিরোধ, Circuit Breaker, Retry with Backoff, Graceful Degradation। Redis cache/job queue কেবল profiling বা async use case প্রমাণিত হলে; GCP Pub/Sub managed event bus প্রয়োজনে।
Approved application SLO/load targets: TBD. Values in earlier drafts were hypotheses, not guarantees; Product + SRE must define each user-journey target, region, percentile/window, error budget and load profile from user needs, Dhaka RTT and representative tests, then record owner, evidence and approval before production।
Backup/DR: PITR + encrypted snapshots/retention per approved service-specific RPO/RTO; restore/failover drills before production and on a cadence approved by the service owner; no RPO/RTO value is assumed here।
২১. টেস্টিং ও কোড কোয়ালিটি
Test pyramid Phase 0/1: TypeScript unit (Vitest/Jest) → integration (Testcontainers) → contract (OpenAPI/events/adapter fakes) → E2E (Playwright) → load (k6) → visual/accessibility checks; Go/Python test tools only after that service is approved।
Coverage গেট: Core Logic ≥ 80%; Critical Flow (Payment, Auth, Order, Wallet) ≥ 95%।
Pre-commit/CI: ESLint, Prettier, TypeScript strict, generated-client drift, migration lint, secret/dependency scan and Conventional Commits; add language-specific linters only with an approved Go/Python service।
Definition of Done: টেস্ট + Doc + Accessibility Check + Performance Budget + Security Review।
২২. DevOps ও ডিপ্লয়মেন্ট
Environment: Local (Docker Compose) → Dev → Staging → Production; Infrastructure as Code (Terraform)।
CI/CD (GitHub Actions): Lint → Test → Build → Scan → Deploy; Turborepo Cache; Affected-only Build।
Deploy: Kubernetes, Blue/Green বা Canary, Auto Rollback, Horizontal Pod Autoscaler।
Monitoring: OpenTelemetry instrumentation → GCP Cloud Logging, Cloud Monitoring, Cloud Trace ও Error Reporting; alert routing/config প্রথমে managed GCP tooling-এ। Self-hosted Loki/Prometheus/Grafana/Tempo বা Sentry কেবল operational gap প্রমাণিত হলে।
শুরুর সাশ্রয়ী সেটআপ: Docker Compose + একটি VPS/Managed Postgres কেবল prototype বা ঘোষিত availability-risk-সহ early launch-এর জন্য; production target GKE Standard regional (Delhi) + private Cloud SQL regional HA (§17)।
২৩. ইন্টারন্যাশনাল রিলিজ ও লোকালাইজেশন
Source Language = English: সব UI টেক্সট, Error, Email, Docs, API Message প্রথমে English-এ লেখা হবে; কোডে কোনো হার্ডকোডেড টেক্সট নয় — সব t('key') দিয়ে।
অন্য ভাষা: ICU Message Format (Plural/Gender), next-intl + Translation Management (Crowdin/Lokalise), Locale ফাইল Lazy-load; প্রথম ধাপে English, পরে Bangla, Hindi, Arabic (RTL), Spanish, Portuguese, Indonesian, French।
Content Language: ইউজারের কনটেন্টে lang ফিল্ড; Feed/Search-এ Language Filter ও Auto-translate (AI) অপশন।
Currency ও Tax: launch market, merchant entity, provider settlement ও accounting review না হওয়া পর্যন্ত base/settlement currency TBD; ledger currency-separated, FX policy/effective rate explicitly approved; tax, invoice ও withholding rules counsel/accountant যাচাই করবেন (§37.5)।
Payments: PaymentPort থাকবে; gateway/processor target country, merchant eligibility, payout coverage, fees ও local compliance যাচাই করে নির্বাচন করুন। Global/আঞ্চলিক adapters কেবল বাস্তব launch market-এ প্রয়োজন হলে; card data নিজের server-এ নয়।
Compliance: কোনো বিদেশি বা Bangladesh আইন স্বয়ংক্রিয়ভাবে প্রযোজ্য ধরে নেওয়া নয়; target-country applicability, age, consent, notice/takedown, privacy, retention ও residency counsel-এর evidence-backed matrix-এ নথিভুক্ত হবে (§37.5)।
Performance: Cloudflare edge/CDN as selected; multi-region data replicas only after residency, RTT, failover and cost evidence + ADR; time zone/date/number format follow user locale।
২৪. Ports & Adapters — যেকোনো টুল বা সার্ভার সহজে বদলানো
মূল ধারণা: Business Logic সরাসরি storage, search, queue বা payment provider SDK-এ বাঁধা থাকবে না; ব্যবহৃত integration-ই Port/Adapter-এর পেছনে রাখুন। MVP-তে অকার্যকর provider adapter বা multi-cloud abstraction বানাবেন না; provider বদলাতে হলে Config/ADR দিয়ে adapter পাল্টান।
packages/ports/        # SearchPort, StoragePort, QueuePort, PaymentPort, EmailPort ...
packages/adapters/
   search-postgres/  # OpenSearch adapter later only if search SLO fails
   storage-gcs/  # selected GCP object-store adapter
   payment-provider/  # one launch-market-verified provider only
   queue-pubsub/  # add only when async events are used
# selection:  SEARCH_PROVIDER=postgres_fts  STORAGE_PROVIDER=gcs  QUEUE_PROVIDER=pubsub (শুধু ব্যবহৃত হলে)
নিয়মসমূহ:
প্রতিটি Port-এর একটি Contract Test Suite; নতুন Adapter সব টেস্ট পাস না করলে মার্জ হবে না।
Domain Model-এ ভেন্ডরের টাইপ/ID লিক করবে না; নিজস্ব externalId ফিল্ড।
Data Source of Truth = PostgreSQL। Search/Cache/Analytics সব Rebuildable Projection — যেকোনো সময় Outbox/Events থেকে নতুন করে বানানো যায়।
Managed cloud service (Cloud SQL, GCS, Pub/Sub, Identity Platform) ব্যবহার করা যাবে—এগুলো নির্বাচিত GCP deployment-এর অংশ; security, cost, backup ও exit/adapter plan নথিভুক্ত থাকবে।
ক্ষমতা
ডিফল্ট
বিকল্প
সুইচ করার পদ্ধতি
Search
PostgreSQL full-text v1
OpenSearch/Elasticsearch/Meilisearch only if PostgreSQL search SLO fails
নতুন Index তৈরি → Outbox Replay → Shadow Query তুলনা → Alias Flip
Object Storage
Google Cloud Storage
S3/R2/MinIO only if portability requirement justifies a change
Sync (rclone) + Dual-read → Write Flip → Old Bucket Retire
Cloud/Server
GKE Standard regional (Delhi/asia-south2) — initial target
AWS EKS, Azure AKS, self-managed Kubernetes
Portable images + IaC; Gateway/LB controller migrate, then staged DNS cutover
Database
GCP Cloud SQL PostgreSQL (managed, asia-south2 production target)
অন্য Provider/Self-host
Logical Replication → Read-only Cutover → Promote
Queue
GCP Pub/Sub on need
NATS/Kafka/SQS only if Pub/Sub or portability requirement fails
Dual-publish → Consumer Migrate → Old Retire
Payment
PaymentPort provider TBD
Market-eligible global/local providers after legal and payout checks
Routing Table (Country/Currency অনুযায়ী) — কোড নয়, Config
Email/SMS
One email/SMS provider per channel after delivery tests
Postmark, Vonage ইত্যাদি
Fallback only when delivery SLO and second-provider economics justify it
Flags/Auth/Analytics
Identity Platform (Auth); simple DB/config flags; analytics deferred
OIDC-compatible IdP; OpenFeature/analytics provider later if justified
SDK Standard (OpenFeature, OIDC)

২৫. মডিউল লাইফসাইকেল — যোগ বা বাদ দেওয়া সহজ করা
প্রতিটি মডিউল একটি Module Manifest দিয়ে নিজেকে Platform Kernel-এ Register করে:
export const manifest: ModuleManifest = {
  id: 'stock-media',
  version: '1.0.0',
  nav: { label: 'Stock', icon: 'image', route: '/stock', order: 60 },
  bottomNav: [/* contextual items */],
  permissions: ['stock:asset:read', 'stock:asset:upload', ...],
  entitlements: ['stock.download', 'stock.contribute'],
  events: { publishes: ['asset.published'], consumes: ['user.deleted'] },
  searchIndexes: ['assets'],
  featureFlag: 'module.stock-media',
  settingsSchema: {/* module settings */},
};
নতুন মডিউল যোগ করার চেকলিস্ট:
pnpm gen:module <name> — Template থেকে Backend + Frontend + Schema + Manifest জেনারেট।
নিজস্ব DB Schema ও Migration; অন্য মডিউলের টেবিলে সরাসরি Query নয়।
Kernel Service ব্যবহার: Identity, Wallet/Entitlement, Notification, Search, Media।
Manifest Register → Navigation, Permission, Search, Admin Menu অটো তৈরি।
Feature Flag-এর পেছনে রিলিজ → Beta → GA।
মডিউল বাদ/বন্ধ করার ধাপ: Flag OFF (UI ও API লুকানো) → Event Publish/Consume বন্ধ → Data Export/Archive → Retention Period (যেমন ৯০ দিন) → Schema Drop। অন্য মডিউল ভাঙবে না কারণ তারা শুধু Event/Public API-র মাধ্যমে নির্ভরশীল।
সুরক্ষা ব্যবস্থা:
Dependency Boundary Lint (Nx/dependency-cruiser): মডিউল শুধু kernel ও shared-এর ওপর নির্ভর করতে পারবে।
Event Schema Registry (CloudEvents + JSON Schema/Protobuf), শুধু Backward-compatible পরিবর্তন।
DB Migration = Expand → Migrate → Contract (Zero-downtime)।
API Versioning ও Deprecation Policy (কমপক্ষে ৬ মাস)।
২৬. ইকোসিস্টেম ডিজাইন — সব মডিউল একসাথে
শেয়ার্ড স্তর (একবারই): One Account · One Profile · One Wallet · One Subscription/Entitlement · One Notification Inbox · One Search · One Reputation/XP · One Creator Hub।
ক্রস-মডিউল ফ্লো
ফলাফল
Quiz পাস → Certificate
Jobs Resume-এ Verified Skill ব্যাজ
Forum Best Answer → Reputation
Trust Level বাড়ে → Seller/Contributor Fast-review
Contributor Asset → Social Share
Post-এ Asset Card, Download Link
Shop Product → Social/Forum Mention
Product Card Embed, Affiliate Attribution
Jobs Gig → Stock/Tools
Freelancer ডেলিভারিতে Asset License ও Tool ব্যবহার
Tools Output → Stock Upload
Tool দিয়ে বানানো ফাইল সরাসরি Contributor Upload-এ
Wallet Earnings (Shop/Stock/Gig/Quiz Prize)
এক ব্যালান্স, এক Withdraw
Forum থ্রেড → Blog আর্টিকেল
জনপ্রিয় উত্তর এক ক্লিকে আর্টিকেলে সম্প্রসারণ; দুই দিকে লিঙ্ক
Blog আর্টিকেল → Shop/Stock Embed
Product/Asset কার্ড Embed; Affiliate আয় লেখকের সাথে ভাগ

Creator Hub: কনটেন্ট তৈরিকারী (Quiz Creator, Seller, Contributor, Forum Expert, Freelancer) এক ড্যাশবোর্ডে সব আয়, পারফরম্যান্স ও পেআউট দেখবে।
Unified Graph: user ↔ content ↔ entity রিলেশন; Recommendation ও Search সব মডিউল জুড়ে।
Platform XP/Streak: সব মডিউলে কাজের জন্য XP; Level অনুযায়ী Perk (Fee ছাড়, Badge)।
২৭. রেভিনিউ মডেল ও ফ্রিমিয়াম/সাবস্ক্রিপশন
নিচের সংখ্যাগুলো শুরুর অনুমান — লঞ্চের পর A/B টেস্ট ও বাজার যাচাই করে নির্ধারণ হবে।
২৭.১ আয়ের উৎস
উৎস
মডিউল
মডেল
Platform Plus/Pro Subscription
সব
মাসিক/বার্ষিক; Ad-free, বেশি লিমিট, Badge, Priority Support
Stock Media Subscription ও Credits
Stock
Free (দৈনিক লিমিট) · Pro (মাসিক ডাউনলোড/Credit) · Team/Enterprise (Seat) · Pay-per-asset
Marketplace Commission
Shop
প্রতি অর্ডারে ৫–১৫% (ক্যাটাগরিভেদে) + Payment Fee পাস-থ্রু
Contributor Revenue Share
Stock
ডাউনলোড থেকে Contributor-কে রয়্যালটি (লেভেলভেদে ৩০–৫০%), বাকিটা প্ল্যাটফর্ম
Freelance/Gig Fee
Jobs
Freelancer-এর কাছ থেকে টায়ার্ড ফি (২০% → ১০% → ৫%) + Client Payment Fee
Employer Plans ও Promoted Jobs
Jobs
Job Post Credit, Featured/Boost, ATS/Recruiter Seat
Ads (Self-serve Ads Manager)
Social, Shop, Jobs, Stock, Forum
Promoted Post, Sponsored Product (CPC), Sponsored Asset/Job/Quiz; Pro ইউজারদের জন্য Ad-free
Paid Quiz/Tournament Fee
Quiz
Entry Fee-এর ১০–২০%; Sponsored Quiz; Certificate/Proctored Exam ফি
Creator Subscriptions ও Tips
Social, Forum, Quiz
ক্রিয়েটরের Paid Group/Content থেকে ১০–১৫% কমিশন
Tools Pro ও API
Tools, Stock
Free Daily Limit; Pro = Unlimited/Batch/No-watermark; API Usage-based Billing
AI Credits
Stock, Tools, Jobs
AI Generation/Resume Parsing/Background Remove — Credit-ভিত্তিক
Wallet সংক্রান্ত ফি
Wallet
Instant Payout ফি, Currency Conversion Margin
Affiliate/Referral
Shop, Stock
বাইরের পার্টনার ও ইউজার রেফারাল
Enterprise/White-label
Quiz, Jobs, Stock
Training Portal, Private Marketplace, SSO, SLA
Writer Membership Pool
Blog
Plus/Pro সদস্যপদ আয়ের একটি অংশ (শুরুতে ~৫০%) পাঠকের পড়া অনুযায়ী লেখকদের বণ্টন; বাকিটা প্ল্যাটফর্মের
Author Subscriptions, Paywall, Tips
Blog
লেখকের নির্ধারিত মূল্যে সাবস্ক্রিপশন/আর্টিকেল বিক্রি/টিপ; প্ল্যাটফর্ম ফি ~১০% + Payment Fee
Article Ads Revenue Share
Blog
আর্টিকেল পেজের In-article Native Ad আয়ের ~৫০% Partner লেখককে
Sponsored Post Marketplace
Blog
ব্র্যান্ড–লেখক চুক্তি Escrow-তে; প্ল্যাটফর্ম ফি ১০–১৫%

২৭.২ Freemium ল্যাডার
প্ল্যান
মূল্য (শুরুর অনুমান)
কী পাবে
Free
$0
সব মডিউলে বেসিক ব্যবহার; Stock-এ দৈনিক ২–৩ Free ডাউনলোড; Ads থাকবে; সীমিত AI/Tools
Plus
$4.99/মাস
Ad-free, বড় আপলোড/স্টোরেজ, বেশি Tools, Creator Analytics (বেসিক)
Pro
$14.99/মাস
Stock মাসিক ডাউনলোড/Credit, সব Tools আনলিমিটেড, Seller/Contributor কমিশন ছাড়, AI Credit
Team/Business
$29/Seat/মাস
Shared Library, Team Billing, SSO, Admin Controls, Priority Support

কনভার্সন কৌশল: Free থেকে Pro-তে আপগ্রেড হবে Value Moment-এ (লিমিট শেষ, Premium Asset, Batch Tool); ৭–১৪ দিনের Trial; বার্ষিক ছাড় ১৭–২০%; Dunning (ব্যর্থ পেমেন্টে রিট্রাই), Pause ও Cancel-Save অফার।
২৮. ইকোনমি সিস্টেম — Wallet, Credits, Fees, Payouts
এক অ্যাকাউন্টিং ব্যবস্থা: Double-entry Ledger — প্রতিটি টাকা/Credit-এর চলাচল একটি Immutable Entry; ব্যালান্স সবসময় Ledger থেকে গণনাযোগ্য।
ব্যালান্স টাইপ
অর্থ
Withdraw
Cash
আয় ও Top-up
হ্যাঁ (Payout)
Credits
প্ল্যাটফর্ম মুদ্রা (AI, Download, Boost, Tools)
না (শুধু ব্যয়)
Pending/Clearing
রিফান্ড/চার্জব্যাক উইন্ডোর অধীনে
Hold শেষে Cash
Escrow
Order/Gig চলাকালীন আটকানো
Delivery/Milestone অনুমোদনে
XP/Points
Non-monetary গেমিফিকেশন
না; সীমিত পরিমাণ Credit-এ রিডিম

Fee Engine: Fee Rule = Module × Category × Seller/Contributor Level × Plan × Country — Admin থেকে Config; কোডে হার্ডকোড নয়। প্রতিটি লেনদেনে Fee, Tax, Net আলাদা Ledger Line।
Payout: launch-market-verified provider/local payout rails; KYC/KYB, Tax Form (W-8/W-9 বা সমতুল্য), ন্যূনতম Threshold, সাপ্তাহিক/মাসিক Schedule, Hold Period (যেমন ৭ দিন নতুন Seller-এর জন্য), Reserve (চার্জব্যাক ঝুঁকিতে)।
Anti-abuse ও Risk: server-side rules, idempotency, velocity/fraud signals, duplicate/refund review and maker-checker for sensitive payout approvals; thresholds/retention and any model are TBD with evidence, privacy review and owner approval. Python model only after ADR; never auto-claw back without reviewed policy।
ইনসেনটিভ লুপ: Referral Credit · Creator Fund (Top Contributor/Quiz Creator/Seller বোনাস) · Streak Reward · Level-ভিত্তিক Fee ছাড় — সব Budget Cap সহ।
ফাইন্যান্স অপারেশন: Daily Reconciliation (Gateway ↔ Ledger), Revenue Recognition (Subscription), Invoice/Receipt, VAT/GST, Audit Trail, Financial Reports।
মূল মেট্রিক: MRR/ARR, ARPU, Free→Paid কনভার্সন, Churn, LTV/CAC, GMV, Take Rate, Contributor Earnings, Payout Latency, Refund/Chargeback Rate।
২৯. রোল ও পারমিশন সিস্টেম
কেন আলাদা মডেল: ইউজাররাই কনটেন্ট তৈরি করবে (Quiz Creator, Seller, Contributor), তাই শুধু 'User/Admin' যথেষ্ট নয়। রোল স্তরভিত্তিক ও যোগযোগ্য (additive)।
২৯.১ পাঁচ স্তর
Base Role: Guest → Member → Verified Member (Email/Phone/ID যাচাই)
Capability Role (মডিউলভিত্তিক, আবেদন/আর্জন): Quiz Creator · Forum Trusted/Expert · Seller · Contributor · Employer/Recruiter · Freelancer · Group/Page Admin · API Developer
Resource-scoped Membership: Store (Owner/Manager/Staff) · Company (Owner/Hiring Manager/Interviewer) · Group/Page (Admin/Moderator/Editor) · Forum Category Moderator · Team Workspace (Owner/Admin/Member)
Entitlements (প্ল্যান থেকে): লিমিট ও ফিচার ফ্ল্যাগ — যেমন stock.download.monthly=300, quiz.create.max=50
Staff Role (অভ্যন্তরীণ): Support · Moderator · Reviewer (Content/Asset) · Finance · Admin · Super Admin
২৯.২ কীভাবে রোল পাওয়া যায়
রোল
পাওয়ার পথ
নিয়ন্ত্রণ
Quiz Creator
তাৎক্ষণিক (Verified Email)
নতুন হলে Publish-এর আগে Auto-review; Trust বাড়লে Fast-track
Forum Expert
Reputation থ্রেশহোল্ড বা Admin নির্বাচন
Badge ও Moderation Privilege
Seller
আবেদন + KYC + Store Setup
Product Review, Payout Hold, Level-ভিত্তিক Fee
Contributor
আবেদন + ৫–১০টি স্যাম্পল অ্যাসেট অনুমোদন + KYC/Tax
Upload Review Queue, Royalty Level
Employer/Recruiter
Company Verification
Job Post লিমিট, Scam Check
Freelancer
Profile + Skill Verification
Gig/Contract Escrow
Moderator/Reviewer
Staff নিয়োগ বা Trusted Community
Scope-limited (Category/Queue), সব অ্যাকশন Audit Log-এ
Writer
তাৎক্ষণিক (Verified Email)
নতুন লেখকের Distribution সীমিত; Spam/Plagiarism Check
Partner Writer (আয় করা)
Partner Program আবেদন: কমপক্ষে ৩টি Original আর্টিকেল, KYC/Tax Form, Policy Strike নেই
Earnings Hold, Quality Review; Monetization যেকোনো সময় বন্ধযোগ্য
Publication Editor
Publication Owner-এর আমন্ত্রণ
শুধু ওই Publication-এর Scope; Audit Log

২৯.৩ পারমিশন নামকরণ ও মূল্যায়ন
ফরম্যাট: module:resource:action — যেমন quiz:quiz:publish, shop:product:update, stock:asset:upload, jobs:application:review, wallet:payout:approve।
Decision Rule (fail-closed; server-side): Allow only when authenticated + active principal AND resource/tenant scope matches AND an explicit, current permission grant covers the action AND entitlement/limit is satisfied AND every policy predicate (ownership/status/KYC/region/trust/workflow) passes; explicit deny, scope/role conflict, missing policy data, or required step-up/dual-approval failure => Deny. Entitlement alone never grants permission; no “highest role wins” rule (§37.7)।
Engine: Phase 0/1-এ NestJS-এর in-process authorization module; কোনো আলাদা policy service নয়। Library নির্বাচন ADR/contract test-এ; scoped relationship check ও deny/allow/conflict policy unit-test বাধ্যতামূলক।
২৯.৪ নমুনা মেট্রিক্স
অ্যাকশন
Member
Creator/Seller/Contributor (নিজের)
Moderator
Admin
Quiz খেলা/Report
✔
✔
✔
✔
Quiz তৈরি ও Publish
—
✔ (Entitlement লিমিটে)
Takedown
✔
Product লিস্ট/Order Fulfill
—
✔ (নিজের Store)
Takedown
✔
Asset Upload/Earnings দেখা
—
✔ (নিজের)
Review/Reject
✔
Thread Lock/Move
—
নিজের থ্রেড Close
✔ (Scope)
✔
Payout অনুমোদন
—
—
—
Finance + দ্বি-অনুমোদন
আর্টিকেল লেখা/Publish ও Earnings
—
✔ (নিজের; Earn = Partner)
Takedown/Demonetize
✔

অ্যাডমিন নিরাপত্তা: Least Privilege, Time-bound Elevated Access, Impersonation কেবল লগসহ, সব Staff অ্যাকশনের Immutable Audit Log, Sensitive Action-এ Step-up Auth (2FA)।
৩০. নেভিগেশন সিস্টেম (Top Tabs ↔ Contextual Bottom Nav)
মূল নীতি: নেভিগেশন কোডে লেখা থাকবে না — এটি Module Manifest + User Preference + Admin Config থেকে রানটাইমে তৈরি হবে। ফলে উপরের ট্যাব বদলালে নিচের মেনু স্বয়ংক্রিয়ভাবে বদলায়, এবং নতুন মডিউল যোগ করলে Shell-এ কোড লাগে না।
৩০.১ তিন স্তরের কাঠামো
স্তর
স্থান
কাজ
বৈশিষ্ট্য
L1 — Module Tabs
TopBar-এর নিচে, অনুভূমিক স্ক্রলযোগ্য
কোন মডিউলে আছি
Customizable (Reorder/Hide), Active Accent Color, Badge
L2 — Contextual Nav
Mobile: Bottom Bar · Tablet/Desktop: বাম Sidebar
সেই মডিউলের মূল গন্তব্য
সর্বোচ্চ ৫ আইটেম, L1 বদলালে বদলায়
L3 — In-page Nav
পেজের ভেতরে
Sub-tabs, Filters, Breadcrumb
স্থানীয়; Shell-এর বাইরে

৩০.২ ট্যাব বদলালে কী ঘটে
ইউজার L1 ট্যাবে ট্যাপ করে।
Shell Module Registry থেকে ওই মডিউলের Manifest পড়ে।
Shell-এ data-module="quiz" সেট হয় → Accent Color ও Theme Token বদলায়।
L2 Nav রি-রেন্ডার (Manifest-এর bottomNav), রোল/Entitlement/Flag/Region ফিল্টার সহ।
মডিউল তার শেষ দেখা রুট ও Scroll Position ফিরে পায় (প্রতিটি মডিউলের নিজস্ব History Stack)।
পরের সম্ভাব্য পেজ Prefetch হয়; Skeleton → Content।
৩০.৩ UX নিয়ম
Bottom Nav: ৩–৫ আইটেম; আইকন + লেবেল সবসময়; Active-এ Accent Color + ফিল্ড আইকন; Badge (Unread/Cart/Notifications)।
Active আইটেমে আবার ট্যাপ: প্রথমবার = Scroll to Top; আবার = Refresh; Module Root-এ না থাকলে Root-এ ফেরা।
Center Action (ঐচ্ছিক): Create (+) — Context-aware: Social = Post, Quiz = Create Quiz, Forum = Ask, Shop = List Product, Jobs = Post Job, Stock = Upload।
Scroll আচরণ: নিচে স্ক্রলে TopBar সংকুচিত ও Bottom Nav লুকায়, উপরে স্ক্রলে ফেরে; L1 Tab Bar Sticky থাকে।
Tab Overflow: প্রান্তে Fade, ডেস্কটপে তীর বোতাম, Active ট্যাব অটো-সেন্টার; নতুন ইউজারকে এককালীন Swipe Hint।
Customize: ইউজার L1 ট্যাব Reorder/Hide/Pin করবে (user_preferences.tab_layout); Hide করা ট্যাব 'More' মেনুতে থাকে; কমপক্ষে ১টি ট্যাব বাধ্যতামূলক।
Role-aware আইটেম: Seller হলে Shop-এ Seller Hub; Contributor হলে Stock-এ Contribute; Employer হলে Jobs-এ Hiring — Manifest-এর requires ফিল্ড দিয়ে।
Deep Link ও URL: /{module}/{...} কাঠামো; Browser Back = মডিউলের ভেতরের History; Share Link সবসময় Canonical।
Accessibility: role=tablist/tab, aria-current, Keyboard (←/→, Home/End), Focus Ring, ৪৪px+ Target, Reduced Motion।
কীবোর্ড শর্টকাট (Desktop): g + মডিউলের অক্ষর, / = Search, c = Create, ? = Shortcut Help।
৩০.৪ রেজোলভ করা নেভিগেশন (সূত্র)
resolvedNav = ManifestNav ∩ (Role ∧ Entitlement ∧ FeatureFlag ∧ Region) → AdminDefaultOrder → UserOverride
Admin কন্ট্রোল: ডিফল্ট ট্যাব অর্ডার, মডিউল Enable/Disable (Region/Plan/Role অনুযায়ী), 'New' ব্যাজ, A/B টেস্ট, Announcement Chip।
৩১. ব্র্যান্ডিং ও কালার থিওরি
৩১.১ ব্র্যান্ড আর্কিটেকচার
Master Brand + Module Accent: একটি প্ল্যাটফর্ম ব্র্যান্ড (লোগো, Typography, Component Shape, Motion) সব জায়গায় একই; প্রতিটি মডিউল শুধু একটি Accent Color ও আইকন ধার করে। এতে ইউজার বোঝে 'একটাই ইকোসিস্টেম', আবার মডিউল চেনাও সহজ। ব্র্যান্ড নাম/লোগো পরে চূড়ান্ত হবে — নিচে Token-ভিত্তিক ডিজাইন যাতে নাম বদলালেও সমস্যা না হয়।
ব্র্যান্ড ব্যক্তিত্ব: Modern · Trustworthy · Energetic · Inclusive। টোন: স্পষ্ট, বন্ধুত্বপূর্ণ, আত্মবিশ্বাসী; জটিল শব্দ নয়।
৩১.২ কালার সিস্টেম
ভূমিকা
নাম
HEX (প্রাথমিক)
মনস্তত্ত্ব/ব্যবহার
Brand Primary
Indigo
#4F46E5
বিশ্বাস, প্রযুক্তি — লোগো, গ্লোবাল CTA, TopBar
Neutral Ink
Slate
#0F172A → #F8FAFC
টেক্সট, সারফেস, বর্ডার (৬০% ব্যবহার)
Social
Blue
#2563EB
সংযোগ, বিশ্বাস
Quiz
Violet
#7C3AED
কৌতূহল, খেলা, বুদ্ধি
Forum
Teal
#0D9488
আলোচনা, শান্ত, জ্ঞান
Shop
Orange
#EA580C
তাড়া, কেনাকাটা, উষ্ণতা
Jobs
Green
#16A34A
বৃদ্ধি, কর্মসংস্থান, আয়
Stock Media
Rose
#DB2777
সৃজনশীলতা, আবেগ
Tools
Graphite
#475569
দক্ষতা, নিরপেক্ষতা
Semantic
Success/Warning/Danger/Info
#15803D / #B45309 / #DC2626 / #0369A1
স্ট্যাটাস, সবসময় আইকন সহ
Blog
Gold
#CA8A04 (টেক্সটে #A16207)
জ্ঞান, সম্পাদকীয় উষ্ণতা, পাঠ

তত্ত্বভিত্তিক নিয়ম:
60-30-10: ৬০% Neutral, ৩০% Surface/Brand, ১০% Accent (CTA/Active) — স্ক্রিন ভিড় হবে না।
OKLCH-এ ডিজাইন: সব Accent-এর Lightness/Chroma সমান রাখা হয় যাতে ৭টি রঙ একই পরিবারের মনে হয়; প্রতিটি রঙের ৫০–950 স্কেল (Tint/Shade) জেনারেটেড।
Contrast: সাধারণ টেক্সট ≥ 4.5:1, বড় টেক্সট/UI ≥ 3:1 (WCAG 2.2 AA); Accent-এর ওপর টেক্সট সাদা/কালো যেটি পাস করে।
রঙ একা অর্থ বহন করবে না: সবসময় আইকন/লেবেল/প্যাটার্ন (রঙ-অন্ধ ইউজারদের জন্য, বিশেষ করে Success/Danger ও Teal/Green)।
Accent সীমিত স্থানে: Active Tab, Primary Button, Link, Chart Series, Focus Ring। Card/Background-এ Accent নয়।
Dark Mode: আলাদা Surface স্কেল (#0B1020 → #1E293B); Elevation = হালকা Surface (ছায়া নয়); Accent এক ধাপ হালকা।
Sponsored/Ads লেবেল: নিউট্রাল + স্পষ্ট 'Sponsored' ট্যাগ; ব্র্যান্ড রঙে নয়, যাতে বিভ্রান্তি না হয়।
ডায়নামিক থিমিং: শেলে data-module অ্যাট্রিবিউট → CSS Variables --accent-500, --accent-600, --accent-soft অটো বদলায়; কম্পোনেন্ট শুধু var(--accent-*) ব্যবহার করে — মডিউল ভিত্তিক কোড লাগে না।
৩১.৩ Typography, Icon, Shape, Motion
Typography: UI = Inter; Heading/Display = Plus Jakarta Sans (বা Sora); Code = JetBrains Mono; ফলব্যাক Noto Sans (বাংলা, আরবি, দেবনাগরী)। স্কেল: 12/14/16/20/24/32/48; Line-height 1.4–1.6।
Icon: একটিই লাইব্রেরি (Lucide/Phosphor), ২৪px গ্রিড, ১.৫px Stroke; প্রতিটি মডিউলের ১টি স্বতন্ত্র Glyph।
Shape ও Spacing: ৪px গ্রিড; Radius 8/12/16; Card Elevation ২ স্তর; কনসিস্টেন্ট Padding।
Motion: ১২০–২৪০ms, Ease-out; Tab Switch = Cross-fade + হালকা Slide; prefers-reduced-motion সম্মান।
Imagery/Illustration: একই Illustration Style, Empty/Error State-এ ব্র্যান্ড ক্যারেক্টার; Photography-তে আসল মানুষ ও বৈচিত্র্য।
Brand Assets: Logo (Primary/Mono/Icon-only), Safe Area, Favicon, OG Image Generator, App Icon, Brand Guideline PDF + Figma Library।
৩২. Native Ads System (সব মডিউলের ফিডে)
লক্ষ্য: যেকোনো ইউজার/ব্যবসা Ad দিতে পারবে। Ad দেখাবে প্রতিটি মডিউলের নিজস্ব পোস্ট/কার্ড ডিজাইনে (Social Post, Product Card, Job Card, Quiz Card, Asset Card, Thread Card, Tool Card), ফিডে Admin-অনুমোদিত cadence অনুযায়ী (সংখ্যা TBD; কোনো default অনুমোদিত নয়) — এবং Admin এ সবকিছু কাস্টমাইজ ও চালু/বন্ধ করতে পারবে। সব Ad-এ স্পষ্ট 'Sponsored' লেবেল থাকবে।
৩২.১ কীভাবে কাজ করে
মডিউলের ফিড/লিস্ট API অনুরোধ আসে (যেমন GET /social/feed?cursor=)।
Feed Service Ad Slot Plan জানে: কোথায় কতটি আইটেম পরপর Ad বসবে (Admin Config থেকে)।
প্রতিটি Slot-এর জন্য NestJS AdDecision module in the modular monolith (no approved latency target; define from measured feed SLO); a separate Go service only after profiling + ADR কল হয়: যোগ্য ক্যাম্পেইন ফিল্টার (Targeting, Budget, Pacing, Frequency Cap, Policy Status) → Auction (Score = Bid × Predicted CTR × Quality)।
বিজয়ী Ad ওই মডিউলের Card Schema-তে ফেরত আসে (variant: 'sponsored') এবং ফিডের আইটেমের সাথেই সার্ভার-সাইডে ঢোকানো হয় — আলাদা ক্লায়েন্ট কল নয়, তাই Layout Shift (CLS) নেই।
UI মডিউলের নিজস্ব কম্পোনেন্ট দিয়ে রেন্ডার করে; viewability-qualified impression, click, hide and report use versioned event contracts; threshold/window and analytics sink require product/privacy approval and measured volume (no ClickHouse by default)।
Pacing/Billing/Fraud Check নিয়মিত Event থেকে আপডেট হয়।
৩২.২ মডিউলভিত্তিক Ad ফরম্যাট
মডিউল
Ad কার্ড
বিজ্ঞাপনদাতার লক্ষ্য
Social
Promoted Post (Text/Image/Video/Carousel), Story Ad, Page Promotion
Awareness, Engagement, Follow
Quiz
Sponsored Quiz, Branded Quiz, Prize Sponsor
Engagement, Lead
Forum
Promoted Thread/Announcement, Sponsored Category Banner
Traffic, Brand
Shop
Sponsored Product, Sponsored Store, Search Ad
Sales, Traffic
Jobs
Promoted/Featured Job, Company Spotlight
Applications
Stock Media
Sponsored Asset/Collection, Contributor Spotlight
Downloads, Subscription
Tools
Sponsored Tool/App Listing
Signups, Traffic
Search/Global
Sponsored Result (সব মডিউল)
Sales/Traffic
ঐচ্ছিক
Rewarded Video (দেখে Credit আয়), Interstitial (সীমিত)
Reach
Blog
Promoted Article, In-article Native Slot, Sponsored Newsletter
Traffic, Awareness, Subscribers

Boost (সহজতম পথ): ইউজার নিজের বিদ্যমান পোস্ট/পণ্য/জব/অ্যাসেট/কুইজে 'Boost' চাপে → অডিয়েন্স → বাজেট → পেমেন্ট। কনটেন্ট আগে থেকেই মডিউল-ডিজাইনে থাকায় Ad স্বাভাবিকভাবে Native দেখায়।
৩২.৩ Placement কনফিগারেশন (Admin থেকে)
{
  "module": "social", "surface": "home_feed", "enabled": false,
  "firstAdAfter": 3,
  "pattern": [3, 7, 12],
  "patternMode": "cycle",
  "minGapItems": 3,
  "maxAdsPerSession": 12,
  "floorCpm": 1.5,
  "exclude": { "plans": ["pro", "team"], "ageUnder": 18, "newUserDays": 3 },
  "regions": ["*"], "fallback": "house_ads"
}
প্রদর্শিত sample configuration শুধুই shape/example; সব cadence, frequency cap, floor, age ও region values অননুমোদিত placeholder। বিজ্ঞাপন default OFF থাকবে; privacy/legal/product/finance approval ও measurement plan ছাড়া কোনো value production-এ প্রয়োগ নয়।
সবকিছু Module × Surface × Plan × Region × Role ভিত্তিক; পরিবর্তন তাৎক্ষণিক (Feature Flag/Config Service), A/B টেস্টযোগ্য।
নিষিদ্ধ স্থান: Checkout, Payment/Wallet, Messenger Chat, Account/Security Settings, শিশুদের অ্যাকাউন্ট।
৩২.৪ Admin প্যানেল
Global Kill Switch, Module/Surface-ভিত্তিক On/Off, Cadence ও Density Cap, Floor Price, Fallback House Ads (যেমন 'Pro-তে আপগ্রেড করুন')।
Ad Review Queue (AI + Human), Advertiser Verification, Blocked Categories/Keywords/Domains, Brand Safety Rules।
রিপোর্ট: Fill Rate, eCPM, CTR, Revenue/Session, Hide/Report Rate, ইউজার Retention-এর ওপর প্রভাব।
Billing Control: Advertiser Credit Limit, Refund/Make-good, Invoice, Tax।
৩২.৫ Advertiser Ads Manager
Campaign → Ad Set → Ad: Objective (Awareness, Traffic, Engagement, Leads, Sales, Applications, Downloads)।
Targeting (future, disabled by default): contextual/minimized signals only after market/privacy review; no age-, sensitive-category-, behavior/module-interest-, custom/lookalike-, retargeting- or cross-site-ID targeting until Legal/Privacy approves applicable purpose/consent, age/region controls, opt-out and retention evidence (§37.5, §37.19)।
Budget ও Bidding: Daily/Lifetime, CPM/CPC/CPA, Auto-bid, Schedule, Frequency Cap।
Creative: Module-অনুযায়ী Template + Live Preview (ঠিক যেভাবে ফিডে দেখাবে), Multi-variant A/B।
Reporting: Impressions, Reach, Clicks, CTR, Conversions, CPA, Spend, Frequency; Export ও API।
Billing: Prepaid Wallet/Credits, Card, Invoice (Enterprise); Spend Alert।
৩২.৬ ইউজার কন্ট্রোল ও গোপনীয়তা
User controls: 'Why am I seeing this ad?', Hide/Report Ad and ad-topic/personalization preferences; personalization/retargeting disabled by default, with consent/opt-out withdrawal history and contextual/minimized fallback per approved market policy (§37.19)।
Targeting/consent/age ও sensitive-category restrictions market-specific; counsel/product approval না হওয়া পর্যন্ত contextual/minimized ads only, personalization off; retention ও opt-out evidence (§37.5, §37.17)।
Pro/Team প্ল্যানে Ad-free (সাবস্ক্রিপশন ফানেলের অংশ)।
৩২.৭ Policy, Fraud ও পারফরম্যান্স
Ad Policy: নিষিদ্ধ — প্রতারণা, ভুল তথ্য, অ্যাডাল্ট, অস্ত্র/ড্রাগ, বেআইনি পণ্য, ঘৃণাত্মক কনটেন্ট; Landing Page Scan।
Invalid Traffic: dedupe/idempotent event processing, server-side risk review and auditable billing adjustments; do not auto-refund solely on an unreviewed model. Python scoring only after evaluation/privacy review and ADR।
Quality Score: Hide/Report বেশি হলে Ad-এর Rank ও Delivery কমে — ইউজার অভিজ্ঞতা রক্ষা।
Transparency: clearly label Sponsored and advertiser identity; any ad library, archive and retention duties are market-specific and must be confirmed in the counsel-approved matrix before claiming compliance।
Port: AdDemandPort — নিজস্ব Ad Server ডিফল্ট; বাড়তি Fill-এর জন্য Google Ad Manager/Prebid Adapter যুক্ত বা বন্ধ করা যাবে।
৩৩. অতিরিক্ত গুরুত্বপূর্ণ সিস্টেম (যা বাদ পড়লে প্ল্যাটফর্ম অসম্পূর্ণ)
সিস্টেম
কেন দরকার
মূল বিষয়
ফেজ
Trust & Safety Suite
UGC + পেমেন্ট = অপব্যবহারের ঝুঁকি
Report/Appeal, Auto-moderation, Child Safety, Spam/Scam Detection, Transparency Report
০–১
Support ও Help Center
মার্কেটপ্লেসে বিরোধ অনিবার্য
Ticketing, Live Chat, Dispute Center, Knowledge Base, SLA
১–৪
Unified Inbox
Buyer–Seller, Recruiter–Candidate, Contributor–Support একই জায়গায়
Messenger-এর ওপর ভিত্তি করে Context-linked Thread
১
Unified Reviews ও Reputation
বিশ্বাস গড়ে ওঠে
Product/Seller/Employer/Contributor রিভিউ, Verified Badge, Fake Review Detection
২–৫
Identity Verification (KYC)
Seller/Contributor/Employer যাচাই
KycPort (Persona/Sumsub/Onfido), Tiered Verification
২–৪
Admin Console ও CMS
অপারেশন নিয়ন্ত্রণ
Role-based Admin, Banner/Announcement/Static Page CMS, Config Center, Audit
০
Growth ও Retention
ইউজার আনা ও ধরে রাখা
Onboarding, Referral, Lifecycle Email/Push, Share Card, Programmatic SEO পেজ
১–৩
Developer Platform
ইকোসিস্টেম বাড়ানো
Public API, OAuth Apps, Webhooks, SDK, ভবিষ্যতে Plugin/App Marketplace
৫–৭
Data ও Experimentation
সিদ্ধান্ত ডেটা-ভিত্তিক
Event Taxonomy, A/B Testing, Warehouse, BI Dashboard, Cohort
০–চলমান
Privacy ও Data Governance
আন্তর্জাতিক আইন
Consent, DSR Automation (Export/Delete), Retention Policy, DPA
০–চলমান
IP ও Legal Framework
Stock/UGC-র মূল ঝুঁকি
DMCA Agent, Repeat Infringer Policy, ToS/Privacy/License/Marketplace/Ad Policies, Tax (VAT/GST/1099)
০–২
Search Relevance ও Discovery
ভালো সার্চ = ভালো আয়
Synonyms, Spell-correct, Query Understanding, Personalization, Taxonomy
১–চলমান
Reliability ও DR
বিশ্বাসযোগ্যতা
SLO, Incident Process, Status Page, DR Drill, Multi-region Plan
০–চলমান
FinOps
খরচ নিয়ন্ত্রণ
Cost Dashboard, Budget Alert, Unit Economics (প্রতি ইউজার/ডাউনলোড খরচ)
১–চলমান
Mobile Apps
রিটেনশন
PWA প্রথমে → React Native (Expo)
৭

৩৪. ডেভেলপমেন্ট রোডম্যাপ
ফেজ
সময় (আনুমানিক)
ডেলিভারেবল
0. Foundation
৭–৯ সপ্তাহ
মনোরেপো, Design System, App Shell (TopBar/Tabs/Nav), Identity, Gateway, Ports & Adapters কাঠামো, Wallet/Ledger/Entitlements স্কেলেটন, Admin Console + CMS + Config Center, CI/CD, Observability, Legal/Privacy ভিত্তি; শুধু নির্বাচিত core stack CI/deploy-এ; Walking Skeleton (সাইন-আপ → প্রোফাইল → পোস্ট → ফিড → নোটিফিকেশন); Cloud SQL/GCS/Identity Platform integration proof; async event use case এলে outbox + Pub/Sub; optional stack trigger + ADR হলে একে একে যোগ
1. Social + Platform Core
৮–১০ সপ্তাহ
Profile, Feed, Comment, Friend, Notification, Media, Search v1, Messenger, Trust & Safety v1, Payout MVP, House Ads + Boost
2. Forum + Quiz
৬–৮ সপ্তাহ
Forum, Reputation, Quiz Builder/Play, Leaderboard, Moderation Toolkit
3. Blog & Publishing
৬–৮ সপ্তাহ
Editor, Publish, Topics, Follow, SEO, Writer Studio, Paywall/Membership, Partner Program, Earnings Engine
4. Tools
৩–৪ সপ্তাহ
Tool Plugin Framework + প্রথম ২০টি টুল
5. E-Commerce
৮–১০ সপ্তাহ
Catalog, Cart, Checkout, Payment, Seller Hub, Order, Dispute, Shipping
6. Job Marketplace
৬–৮ সপ্তাহ
Job, Apply, Recruiter Pipeline, AI Match, Gigs
7. Stock Media
৮–১০ সপ্তাহ
Catalog, Upload/Review Pipeline, Search, Licensing, Subscription/Credits, Contributor Payout
8. Ads Platform ও Scale
৮–১০ সপ্তাহ + চলমান
পূর্ণ Auction, Ads Manager, Developer Platform, Visual Search ও AI Studio, Mobile App, Security/Performance Audit

রোডম্যাপ নির্দেশনা:
Economy কোর: Wallet, Ledger, Fee Engine, Entitlements ও Payout Phase 0–1-এ Kernel-এর অংশ, কারণ Blog, Shop, Stock ও Ads সবই এর ওপর নির্ভর করে।
Ads: Phase 1-এ House Ads + Boost; Phase 8-এ পূর্ণ Auction ও Ads Manager। প্রতিটি মডিউলের Ad Card Variant সেই মডিউলের রিলিজের সাথে Manifest-এ যুক্ত হয়।
Legal, Privacy, Trust & Safety: প্রথম পাবলিক লঞ্চের আগে বাধ্যতামূলক।
Feature Flag: প্রতিটি ফেজের ফিচার Flag-এর পেছনে রিলিজ হয় (Beta → GA)।
Phase 0 গেট: নির্বাচিত core Walking Skeleton deploy, test, monitor ও rollback-এর DoD পূর্ণ; optional tool Phase 1-এর gate নয়।
Phase 0/1 core team: 1–2 Frontend, 2–3 NestJS/TypeScript backend, 1 DevOps/SRE (shared/part-time acceptable), UI/UX, QA ও Product coverage; Go/Python/ML specialist কেবল সংশ্লিষ্ট feature/metric প্রমাণিত হলে।
৩৫. সফলতার চেকলিস্ট ও ঝুঁকি
সুবিধা নিশ্চিত করতে:
কোনো মডিউল Shell বা অন্য মডিউলের কোড সরাসরি স্পর্শ করবে না — শুধু Registry ও Public Interface।
প্রতিটি নতুন ফিচারের আগে লিখিত Spec + API Contract + UI Wireframe।
প্রতিটি ফিচার Feature Flag-এর পেছনে রিলিজ।
ADR (Architecture Decision Record) দিয়ে প্রতিটি বড় সিদ্ধান্ত নথিভুক্ত।
সাপ্তাহিক Tech-debt Review; Dead Code/Unused Dependency অটো-চেক।
প্রধান ঝুঁকি ও সমাধান:
ঝুঁকি
সমাধান
একসাথে ৮ মডিউল — স্কোপ ক্রিপ
ফেজ-ভিত্তিক রিলিজ, MVP-first
Copyright/DMCA ও পেমেন্ট আইনি জটিলতা
Review Queue + DMCA Policy + Contributor KYC; Original/Verified Content দিয়ে শুরু
একাধিক ভাষায় জটিলতা
কঠোর ভাষা-বণ্টন নীতি (সেকশন ৩), Shared Contract
Moderation ও Spam
প্রথম দিন থেকে Report + Rate Limit + AI Filter
খরচ বৃদ্ধি
Caching, CDN, Auto-scaling, Cost Dashboard


৩৬. সকল সেকশন ও মডিউল অনুযায়ী পেজ ক্যাটালগ
প্রতিটি পেজের তালিকা, রুট, পেজের ভেতরে কী কী থাকবে এবং ডিজাইন কেমন হবে — গেস্ট/ভিজটর, লগইন করা ইউজার, ক্রিয়েটর/সেলার, প্লার্টফর্মের বিভিন্ন পদের কর্মকর্তা ও অ্যাডমিন ভাগে।
৩৬.০ কীভাবে পড়বেন
প্ল্যাটফর্ম-ব্যাপী পেজগুলো (পাবলিক (গেস্ট), অথেনটিকেশন, অনবোর্ডিং, সকল ফিড, প্রোফাইল, অ্যাকাউন্ট ড্যাশবোর্ড, Affiliate, Support ও প্লার্টফর্মের বিভিন্ন কর্মকর্তাদের পদ অনুযায়ী আইডি থাকবে ও এক্সেস+ড্যাশবোর্ড, সম্পূর্ণ প্ল্যাটফর্মে সুপার অ্যাডমিন কনসোলের পেজ ৩৬.১৫ ও ৩৬.১৬-এ। তারপর প্রতিটি মডিউল চার ভাগে: গেস্ট / পাবলিক, ইউজার, ক্রিয়েটর / সেলার / প্রোভাইডার (Role-gated) এবং অ্যাডমিন ও মডারেটর। প্রতিটি টেবিলের কলাম: প্রয়োজনীয়তা অনুযায়ী বা স্টেপ বাই স্টেপ যে সিরিয়াল অনুযায়ী পেজ তৈরি করলে সবচেয়ে বেশি ভালো হবে সেভাবে পেজের নাম্বার দিতে হবে · পেজ · রুট · যা থাকবে · ডিজাইন নির্দেশনা। 
অ্যাক্সেস
অর্থ
গেস্ট
লগইন ছাড়া দেখা যায়; SEO-র জন্য ইনডেক্সযোগ্য (meta, canonical, structured data)
ইউজার
লগইন লাগবে; noindex
Role
নির্দিষ্ট Role লাগবে (IAM, সেকশন ২৯); না থাকলে “আবেদন করুন” পেজে নিয়ে যাবে
স্টাফ
Moderator / Support / Finance / Admin; আলাদা Admin ডোমেইন, MFA বাধ্যতামূলক

সব পেজে কমন উপাদান:
বিষয়
নিয়ম
কাঠামো
TopBar + Tab Bar (মোবাইলে নিচে), Breadcrumb (গভীর পেজে), Footer (পাবলিক পেজে)
Common state coverage (minimum)
Idle/Loading (Skeleton), Empty/No-results, Stale/Refreshing, Field validation, Saving/Queued/Processing, Success/Receipt, Retryable/terminal Error, Offline/Partial failure, Session expired/Step-up/401, Forbidden/403, Not found/404, Conflict/409, Rate limited/429, Unavailable/503, Locked/Suspended, Expired/Cancelled/Refunded, Quarantined upload; page-family coverage is specified in §৩৭.৪
সার্বজনীন
Language / Theme সুইচ, Offline banner, Consent banner (গেস্ট), Report বাটন (কনটেন্টে)
অ্যাক্সেসিবিলিটি
Focus ring, Keyboard নেভিগেশন, ৪৪px+ ট্যাপ টার্গেট, Alt text
নিরাপত্তা
সংবেদনশীল অ্যাকশনে Step-up (আবার MFA), CSRF সুরক্ষা, পেজ-স্তরে Permission check
কমন ডিজাইন নিয়ম
(১) উপরে TopBar + Tab Bar, (২) প্রথম ভিউপোর্টে মূল কনটেন্ট, (৩) Skeleton → Content, (৪) Empty/Error State, (৫) একটাই প্রাইমারি CTA, (৬) ৪৪px+ ট্যাপ টার্গেট, (৭) কিবোর্ড নেভিগেশন ও Focus Ring, (৮) সকল ড্যাশবোর্ডে লেফ্ট সাইডবার কোলেপসেবল হবে তখন শুধু আইকন শো করবে ও মাউস হোবর করলে সাইডবার খুলে যাবে।

৩৬.১ পাবলিক / গেস্ট পেজ (প্ল্যাটফর্ম-ব্যাপী)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP001PUB01
Landing
/
Hero + Sign Up CTA, ৮ মডিউলের Showcase গ্রিড, Trending কনটেন্ট, আয়ের সুযোগ (Creator / Seller), Social proof, FAQ, Footer, মডিউল Showcase
বড় Typography, মডিউল আইকন গ্রিড, দ্রুত লোড
TP002PUB02
Explore
/explore
মডিউল অনুযায়ী Featured কনটেন্ট (Quiz, Blog, Shop, Jobs, Stock), ক্যাটাগরি চিপস, লগইনের আহ্বান
মডিউল কার্ড গ্রিড, Trending Rails, Lazy-load
TP003PUB03
About
/about
মিশন, টিম, মূল্যবোধ, যোগাযোগ লিংক
Story Section, Team Grid, কম টেক্সট
TP004PUB04
Plans / Pricing
/pricing
Free / Plus / Pro / Team তুলনা টেবিল, Annual toggle, FAQ, CTA
Compare Table, Annual Toggle, Highlighted Plan, FAQ
TP005PUB05
Programs
/programs
Creator, Seller, Affiliate, Instructor প্রোগ্রামের ব্যাখ্যা, যোগ্যতা, আয়ের মডেল, আবেদনের CTA
Program Cards, Eligibility Checklist, Apply CTA
TP006PUB06
Global Search
/search
সার্চ বার, ট্যাব (সব / People / Posts / Quiz / Products / Jobs / Stock / Tools), ফিল্টার, Recent + Trending, Tabs (All/People/Posts/Products/Jobs/Stock Assets/Tools)
Recent + Trending, Highlight Match
TP007PUB07
Help Center
/help
সার্চ, ক্যাটাগরি, জনপ্রিয় প্রশ্ন, Contact বাটন
বড় Search Bar, Category Cards, সার্চযোগ্য FAQ
TP008PUB08
Help Article
/help/[slug]
শিরোনাম, ধাপ, স্ক্রিনশট, “সহায়ক ছিল?” ভোট, সম্পর্কিত লেখা
Readable Column, TOC, Helpful? Vote, Related
TP009PUB09
Contact / Support
/contact
ফর্ম (বিষয়, বার্তা, ফাইল), Captcha, উত্তরের সময়, বিকল্প চ্যানেল
সংক্ষিপ্ত ফর্ম, Category Select, Success Confirmation
TP010PUB10
Terms of Service
/legal/terms
সংস্করণ ও কার্যকর তারিখ, সূচি, সংস্করণ ইতিহাস
Readable Column, Sticky TOC, Version Badge
TP011PUB11
Privacy Policy
/legal/privacy
কী ডেটা, কেন, কতদিন, অধিকার (Export / Delete), যোগাযোগ
Readable Column, Sticky TOC, Version Badge
TP012PUB12
Cookie Policy ও Preferences
/legal/cookies
ধরন অনুযায়ী টগল, সম্মতির তারিখ
Category Toggle Panel, Accept All ও Save সমান গুরুত্বে
TP013PUB13
Community Guidelines
/legal/community
অনুমোদিত / নিষিদ্ধ আচরণ, উদাহরণ, শাস্তির ধাপ, Appeal প্রক্রিয়া
নিয়ম Cards, প্রতিটিতে উদাহরণ
TP014PUB14
Copyright / DMCA
/legal/dmca
Takedown ফর্ম, Counter-notice, Repeat-infringer নীতি
ধাপ-ভিত্তিক ফর্ম, Legal Notice স্পষ্ট
TP015PUB15
Referral Landing
/invite/[code]
আমন্ত্রণকারীর নাম, রিওয়ার্ডের ব্যাখ্যা, Sign Up CTA
Inviter Card, একটাই Sign Up CTA, Reward Preview
TP016PUB16
Status Page
/status
সার্ভিস-ভিত্তিক অবস্থা, চলমান ঘটনা, ইতিহাস, Subscribe
Service List + Status Dot, Incident Timeline, Uptime Bar
TP017PUB17
Sitemap / Robots
/sitemap.xml, /robots.txt
মডিউল-ভিত্তিক sitemap, ইনডেক্সিং নিয়ম
Plain XML/Text, UI নেই

৩৬.২ অথেনটিকেশন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP018AUTH01
Login
/login
Email / Phone + Password, Passkey বাটন, Social login (Google, Apple ইত্যাদি), “পাসওয়ার্ড ভুলে গেছেন?”, Register লিংক, Show password, Inline validation, Captcha (সন্দেহজনক হলে), সাধারণ ত্রুটি বার্তা (enumeration ঠেকাতে), OTP
কেন্দ্রীভূত কার্ড, Inline Validation, Show Password
TP019AUTH02
Register
/register
Email বা Phone, First name, Last name, Gender, Date of Birth, Country, Password + শক্তি মিটার, Terms / Privacy সম্মতি, বয়স নিশ্চিতকরণ, Referral code (ঐচ্ছিক), Social sign-up, Captcha
কেন্দ্রীভূত কার্ড, Inline Validation, Show Password; Password Strength Meter
TP020AUTH03
Social Callback
/auth/callback/[provider]
লোডিং, প্রথমবার হলে প্রোফাইল সম্পূর্ণ করার ধাপ, ব্যর্থতায় কারণ + পুনরায় চেষ্টা
Full-screen Loader, ব্যর্থ হলে Retry
TP021AUTH04
Email Verification
/verify-email
“ইমেইল পাঠানো হয়েছে” বার্তা, Resend (কুলডাউন টাইমার), ইমেইল বদলের লিংক
Code Input, Resend Timer, Success State
TP022AUTH05
Phone / OTP
/verify-otp
৬-ঘর কোড ইনপুট, টাইমার, Resend, ভুল চেষ্টার সীমা
৬-ঘর OTP Input, Auto-advance, Resend Countdown
TP023AUTH06
Forgot Password
/forgot-password
Email / Phone ইনপুট; সবসময় একই বার্তা “নিবন্ধিত হলে নির্দেশনা পাঠানো হয়েছে”
একটি ফিল্ড, নিরপেক্ষ Confirmation বার্তা
TP024AUTH07
Reset Password
/reset-password/[token]
নতুন পাসওয়ার্ড + নিশ্চিত, শক্তি মিটার, breached-password সতর্কতা, সফলে সব সেশন বাতিল
Strength Meter, Show Password, Success → Login
TP025AUTH08
MFA Challenge
/mfa
TOTP কোড বা Passkey, “Recovery code ব্যবহার করুন”, “এই ডিভাইস বিশ্বাস করুন” (সীমিত সময়)
OTP Input, Recovery Code লিংক, Remember Device Toggle
TP026AUTH09
MFA Setup
/settings/security/mfa
পদ্ধতি বাছাই (Passkey / Authenticator app), QR কোড, যাচাই কোড, Recovery codes প্রদর্শন ও ডাউনলোড
QR + Manual Key, ধাপ Stepper, Backup Codes ধাপ
TP027AUTH10
Recovery Codes
/settings/security/recovery
অবশিষ্ট কোড, নতুন সেট তৈরি (Step-up), একবার-দেখানো সতর্কতা
Monospace Code Grid, Copy/Download, Warning Banner
TP028AUTH11
Account Recovery
/recover
MFA হারালে পরিচয় যাচাই ধাপ, কুলিং পিরিয়ডের তথ্য, সাপোর্ট লিংক
ধাপ Stepper, Identity Check, স্পষ্ট ঝুঁকি-নোটিশ
TP029AUTH12
New Device Approval
/auth/device-approve
নতুন ডিভাইসের তথ্য (লোকেশন, ব্রাউজার), অনুমোদন / প্রত্যাখ্যান
Device/Location Card, Approve/Deny সমান গুরুত্বে
TP030AUTH13
Re-authentication
/reauth
সংবেদনশীল কাজের আগে পাসওয়ার্ড / MFA, কাজের বিবরণ
Modal, Password/MFA, সহজ Cancel
TP031AUTH14
Org Invite Accept
/invite/org/[token]
প্রতিষ্ঠানের নাম, প্রস্তাবিত Role, Accept / Decline
Org Card, Role Summary, Accept/Decline
TP032AUTH15
Account Locked / Suspended
/account/status
কারণ, মেয়াদ, Appeal ফর্ম, সাপোর্ট লিংক
কারণ + সময় Banner, Appeal CTA, Support লিংক
TP033AUTH16
Consent / Policy Update
/consent
নতুন Terms / Privacy সারাংশ, সম্মতি বাটন (বাধ্যতামূলক হলে ব্লক)
Summary + Diff, Accept CTA, Full Text লিংক
TP034AUTH17
Logout
/logout
লগআউট নিশ্চিতকরণ, “সব ডিভাইস থেকে লগআউট” অপশন
Confirm Toast, All Devices অপশন

৩৬.৩ অনবোর্ডিং পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP035ONB01
Welcome
/onboarding
স্বাগতম, ৩ ধাপের Stepper, Skip, Interest, মডিউল Pin, Tab Customize
৩ ধাপ Stepper, Skip অপশন
TP036ONB02
Interests
/onboarding/interests
ক্যাটাগরি চিপস (মডিউল অনুযায়ী), ন্যূনতম বাছাই
Chip Multi-select, Min 3 Hint, Skip
TP037ONB03
Modules Pin
/onboarding/modules
কোন মডিউল Tab Bar-এ থাকবে, ড্র্যাগ করে সাজানো
মডিউল Card Toggle, Tab Preview
TP038ONB04
Follow Suggestions
/onboarding/follow
প্রস্তাবিত ক্রিয়েটর / গ্রুপ / টপিক, Follow বাটন
Profile Card List, Follow All / Skip
TP039ONB05
Profile Setup
/onboarding/profile
ছবি, নাম, username, বায়ো, প্রোফাইল সম্পূর্ণতার মিটার
Avatar Upload, Inline Validation, Skip
TP040ONB06
Permissions
/onboarding/permissions
Notification অনুমতি (কেন দরকার), লোকেশন (ঐচ্ছিক)
একটি করে Permission, কেন দরকার ব্যাখ্যা
TP041ONB07
Role Intro
/onboarding/roles
Creator / Seller / Instructor হওয়ার সুযোগ, “পরে করব”
Role Card, Benefits Checklist, Start CTA

৩৬.৪ ইউজারের কমন পেজ (অ্যাকাউন্ট ও প্ল্যাটফর্ম)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP042USR01
Home (Universal)
/home
মডিউল সুইচার, ব্যক্তিগত ফিড / সুপারিশ, দৈনিক Quiz, Streak, Next Best Action, নোটিফিকেশন সারাংশ
Module Tab Bar, Mixed Cards, Skeleton Loading
TP043USR02
Notifications
/notifications
তারিখ অনুযায়ী গ্রুপ, ফিল্টার (সব / মডিউল / অপঠিত), Mark all read, Swipe অ্যাকশন, Group by Date, Filter
Unread Dot, Swipe Action
TP044USR03
Saved / Bookmarks
/saved
মডিউল অনুযায়ী ট্যাব, কালেকশন, সরানো
Grid/List Toggle, Type Filter, Collection Folder
TP045USR04
Activity History
/activity
সাম্প্রতিক কাজ, ফিল্টার, মুছে ফেলার অপশন
Timeline, Type Filter, Delete Item
TP046USR05
My Roles & Workspaces
/roles
আমার Role তালিকা, প্রতিটির Dashboard লিংক, আবেদন-স্টেটাস
Role Switcher Card, Active Badge
TP047USR06
Become a Role
/become/[role]
যোগ্যতা চেকলিস্ট, আবেদন ফর্ম, ডকুমেন্ট আপলোড, স্টেটাস (Pending / Approved / Rejected + কারণ)
Role Cards, Requirement Checklist, Apply Stepper
TP048USR07
Settings — Account
/settings/account
নাম, username, ইমেইল / ফোন বদল (Step-up), ভাষা, টাইমজোন, মুদ্রা, Privacy, Security, Notification, Language, Theme, Tab Layout, Data
বাম মেনু + ডান ফর্ম (মোবাইলে List → Detail)
TP049USR08
Settings — Profile
/settings/profile
ছবি, কভার, বায়ো, লিংক, দৃশ্যমানতা
Live Preview, Inline Edit
TP050USR09
Settings — Security
/settings/security
পাসওয়ার্ড বদল, MFA, Passkeys, সক্রিয় সেশন / ডিভাইস, লগইন অ্যালার্ট, সন্দেহজনক কার্যকলাপ
Session List, Danger Action আলাদা
TP051USR10
Settings — Privacy
/settings/privacy
প্রোফাইল দৃশ্যমানতা, ব্লক তালিকা, Leaderboard-এ নাম লুকানো, Tracking সম্মতি
Toggle + সংক্ষিপ্ত ব্যাখ্যা
TP052USR11
Settings — Notifications
/settings/notifications
ধরন × চ্যানেল ম্যাট্রিক্স, শান্ত সময়, Digest; নিরাপত্তা-বার্তা বন্ধ করা যায় না
Matrix (Channel × Type) Toggle
TP053USR12
Settings — Appearance
/settings/appearance
Theme, Tab Layout, ঘনত্ব, ফন্ট সাইজ
Theme Preview, Font Size Slider
TP054USR13
Settings — Connected Accounts
/settings/connections
Social সংযোগ, সংযুক্ত / বিচ্ছিন্ন করা
App Row, Revoke বাটন
TP055USR14
Settings — Developer
/settings/developer
API keys, Webhooks, ব্যবহার সীমা (Role থাকলে)
API Key Masked, Copy, Rotate Confirm
TP056USR15
Settings — Data & Account
/settings/data
ডেটা Export অনুরোধ, অ্যাকাউন্ট মুছে ফেলা (Step-up + কুলিং পিরিয়ড)
Danger Zone আলাদা, Confirm Modal
TP057USR16
Verification / KYC
/settings/verification
স্তর (Basic / Full), ডকুমেন্ট আপলোড, স্টেটাস, গোপনীয়তার ব্যাখ্যা
Stepper, Document Upload Guide, Status Badge
TP058USR17
Subscription & Billing
/billing
বর্তমান প্ল্যান, আপগ্রেড / ডাউনগ্রেড, ইনভয়েস, পেমেন্ট মেথড, বাতিল
Plan Card, Invoice Table, Cancel Confirm
TP059USR18
Addresses
/settings/addresses
ঠিকানা তালিকা, ডিফল্ট, যোগ / সম্পাদনা
Address Card List, Default Badge
TP060USR19
Referrals
/referrals
আমার কোড / লিংক, ইনভাইট স্টেটাস, আয় করা রিওয়ার্ড, শেয়ার বাটন
Share Card, Progress Bar, Reward List
TP061USR20
Quests & Rewards
/rewards
সক্রিয় কুয়েস্ট, Level / Badge, Streak, রিডিম করা সুবিধা
Quest Cards, Progress Ring, Claim CTA
TP062USR21
My KPI Dashboard
/me/performance
নিজের মেট্রিক্স, টার্গেট বনাম অর্জন, ট্রেন্ড, Next Best Action, র‍্যাঙ্ক
Stat Cards, Trend Chart, Goal Progress

৩৬.৫ Balance Hub পেজ (পেমেন্ট ও আয়)
সব পেজে চারটি ব্যালেন্স আলাদা দেখানো হবে; ক্যাশ ও প্রচারণামূলক ইউনিট যোগ করে একটি মোট নয় (সেকশন ৩৫.২ অনুযায়ী)।
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP063BAL01
Overview
/balance
চার ব্যালেন্স কার্ড (Promotional Credits, Service Balance, Earnings Payable, Cash Reward), Pending / Available / Reserved, সাম্প্রতিক লেনদেন, Transactions, Top-up/Withdraw
Balance Card + Filterable List; চার Balance Card আলাদা রঙে, Quick Actions
TP064BAL02
Earnings
/balance/earnings
উৎস অনুযায়ী আয় (Blog, Shop, Stock, Affiliate), ফিল্টার, চার্ট
Source Breakdown Chart, Pending/Available Tabs
TP065BAL03
Promotional Credits
/balance/credits
তালিকা, মেয়াদ, ব্যবহারের নিয়ম, কোথায় খরচ করা যাবে
Credit Card, Expiry Badge, Usage List
TP066BAL04
Service Balance (Ad budget)
/balance/service
অগ্রিম, ব্যবহৃত / অবশিষ্ট, Top-up (অনুমোদিত হলে), Refund নীতি
Balance Card, Top-up CTA, Spend Chart
TP067BAL05
Transactions
/balance/transactions
ফিল্টারযোগ্য লেজার ভিউ, উৎস মডিউল, স্টেটাস, রসিদ ডাউনলোড
Filterable List, Type Icon, Detail Drawer
TP068BAL06
Statements
/balance/statements
মাসিক / বার্ষিক স্টেটমেন্ট, PDF / CSV
Month Selector, PDF Download
TP069BAL07
Payout Methods
/balance/methods
ব্যাংক / মোবাইল ওয়ালেট, যাচাই স্টেটাস, গন্তব্য বদলের কুলিং বার্তা
Method Cards, Verified Badge, Add Flow
TP070BAL08
Request Payout
/balance/payout
পরিমাণ, পদ্ধতি, ফি, আনুমানিক সময়, Step-up MFA, নিশ্চিতকরণ
Stepper, Fee Preview, Confirm
TP071BAL09
Payout History
/balance/payouts
স্টেটাস (Requested / In transit / Paid / Failed), কারণ, রসিদ
Status Badge Table, Timeline
TP072BAL10
Tax & Invoices
/balance/tax
করের ফর্ম, ইনভয়েস, বার্ষিক সারাংশ
Table + Download, Tax Form Status
TP073BAL11
Refunds & Disputes
/balance/disputes
সক্রিয় বিরোধ, Evidence আপলোড, টাইমলাইন, ফলাফল
Case Cards, Status Timeline, Evidence Upload

৩৬.৬ মডিউল ১ — সোশ্যাল (Social ও Messenger)
৩৬.৬.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP074SOC01
Public Profile
/u/[username]
কভার, ছবি, নাম, বায়ো, Follower / Post সংখ্যা, পাবলিক পোস্ট, Follow বাটন (লগইনে নিয়ে যায়), Report, SEO meta
Cover + Avatar, Public Tabs, Follow/Sign Up CTA
TP075SOC02
Public Post
/p/[id]
পূর্ণ পোস্ট, লেখক, সময়, Reaction সংখ্যা, মন্তব্য (পড়া), Share, লগইনের আহ্বান
Single Card, OG Preview, Login to Interact
TP076SOC03
Public Page
/page/[slug]
কভার, বিবরণ, পাবলিক পোস্ট, যোগাযোগ, Follow
Cover, About, Recent Posts, Follow CTA
TP077SOC04
Public Group
/g/[slug]
নাম, বিবরণ, নিয়ম, সদস্য সংখ্যা, পাবলিক পোস্ট (যদি খোলা গ্রুপ), Join বাটন
Cover, Rules, Join CTA, Sample Posts
TP078SOC05
Public Event
/event/[id]
শিরোনাম, তারিখ-সময়, স্থান / অনলাইন লিংক, আয়োজক, RSVP (লগইনে নিয়ে যায়)
Event Card, Date/Place, RSVP CTA
TP079SOC06
Hashtag
/tag/[tag]
ট্যাগের শীর্ষ ও সাম্প্রতিক পোস্ট, সম্পর্কিত ট্যাগ
Top/Recent Tabs, Post Grid
TP080SOC07
Social Explore
/social/explore
Trending পোস্ট, জনপ্রিয় ক্রিয়েটর, টপিক
Trending Rails, Masonry Grid
TP081SOC08
Public Reel
/reel/[id]
ভিডিও, ক্যাপশন, লেখক, Share
Full-screen Vertical, Sign Up Prompt

৩৬.৬.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP082SOC09
Home Feed
/social
Stories Rail, Composer, Post Cards (টেক্সট / ছবি / ভিডিও / পোল / লিংক), Reaction, Comment, Share, Save, Virtualized list, নতুন-পোস্ট বার
কেন্দ্রে ৬৮০px ফিড, Virtualized List, Optimistic Like
TP083SOC10
Create Post
/social/compose
টেক্সট, মিডিয়া আপলোড, দর্শক নির্বাচন (Public / Friends / Only me), ট্যাগ, লোকেশন, Draft autosave, Schedule
Composer Modal, Audience Selector, Draft Autosave
TP084SOC11
Story Create / View
/social/stories
ক্যামেরা / আপলোড, ফিল্টার, টেক্সট, দর্শক তালিকা, ২৪ ঘণ্টা টাইমার
Full-screen, Progress Segments, Tap Navigation
TP085SOC12
Post Detail
/p/[id]
পূর্ণ পোস্ট, Threaded মন্তব্য, Reaction তালিকা, Edit / Delete (নিজের), Report, Comments
Modal (Desktop) / Full Page (Mobile)
TP086SOC13
My Profile
/me
Cover, Avatar, Stats, ট্যাব (Posts / About / Friends / Photos / Reels), Edit বাটন, Tabs (Posts/About/Friends/Photos)
Sticky Profile Tabs
TP087SOC14
Friends
/social/friends
Requests, Suggestions, সব বন্ধু, খোঁজ, Unfriend / Block, All
কার্ড গ্রিড
TP088SOC15
Followers / Following
/u/[username]/followers
তালিকা, সার্চ, Remove / Unfollow
List + Search, Follow Toggle
TP089SOC16
Photos & Albums
/u/[username]/photos
গ্রিড, অ্যালবাম, Lightbox, ট্যাগ
Photo Grid, Album Cards, Lightbox
TP090SOC17
Reels
/social/reels
পূর্ণ-পর্দা ভার্টিক্যাল ভিডিও, Like / Comment / Share, Swipe, Muted autoplay, Full-screen Vertical Video
Swipe Up/Down, Autoplay Muted
TP091SOC18
Groups
/social/groups
আমার গ্রুপ, আবিষ্কার, আমন্ত্রণ, Create Group
Group Cards, My Groups Tab
TP092SOC19
Group Page
/g/[slug]
কভার, Feed, Members, Rules, Files, About, Role-ভিত্তিক Action Bar, Cover
Role-based Action Bar
TP093SOC20
Create Group
/social/groups/new
নাম, গোপনীয়তা, নিয়ম, কভার, আমন্ত্রণ
Stepper, Privacy Selector
TP094SOC21
Pages
/social/pages
Follow করা পেজ, আবিষ্কার, Create Page
Page Cards, Liked/Managed Tabs
TP095SOC22
Events
/social/events
আসন্ন, আমার, Create Event, RSVP
Calendar/List Toggle, RSVP Chips
TP096SOC23
Messenger — Inbox
/messages
Conversation list, সার্চ, Message requests, Archived, Chat Window
Desktop: Split View; Mobile: List → Chat
TP097SOC24
Messenger — Chat
/messages/[id]
বার্তা, ফাইল / ছবি / ভয়েস, Reaction, Reply, Typing / Seen, Block / Report
Bubble Thread, Typing Indicator, Reply/React
TP098SOC25
New Chat / Group Chat
/messages/new
সদস্য বাছাই, গ্রুপের নাম, ছবি
Recipient Search Chips
TP099SOC26
Chat Settings
/messages/[id]/info
সদস্য, Mute, মিডিয়া ও ফাইল, Leave, Report
Toggle List, Mute/Block Danger
TP100SOC27
Call Screen
/call/[id]
ভয়েস / ভিডিও, Mute, Camera, Screen share, শেষ
Full-screen, বড় End Button, Network Indicator
TP101SOC28
Report Flow
মোডাল
কারণ বাছাই, বিবরণ, Block বিকল্প, নিশ্চিতকরণ
Bottom Sheet, Reason List, ২-৩ ধাপ

৩৬.৬.৩ ক্রিয়েটর / পেজ-গ্রুপ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP102SOC29
Page Manager
/page/[slug]/manage
সারাংশ, Insights, Scheduled পোস্ট, Inbox, Roles, Boost
Tab Bar, Quick Post, Role List
TP103SOC30
Page Insights
/page/[slug]/insights
Reach, Engagement, Follower বৃদ্ধি, সেরা পোস্ট, দর্শক
Chart + Table, Date Range
TP104SOC31
Scheduled Posts
/social/scheduled
তালিকা, সময় বদল, বাতিল, এখনই প্রকাশ
Calendar + List, Edit/Reschedule
TP105SOC32
Reel Studio
/social/reels/studio
আপলোড, ট্রিম, মিউজিক, ক্যাপশন, কভার, Draft
Timeline Editor, Preview Panel
TP106SOC33
Group Admin
/g/[slug]/admin
যোগদান অনুরোধ, Reported content queue, নিয়ম, সদস্য ব্যবস্থাপনা, Insights
Member Table, Rules Editor, Queue Tabs
TP107SOC34
Creator Hub
/social/creator
আয়, Follower বিশ্লেষণ, Content পারফরম্যান্স, Partner Program
Summary Cards, Earnings Chart, Tips

৩৬.৬.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP108SOC35
Reports Queue
/admin/social/reports
অগ্রাধিকার অনুযায়ী সারি, প্রসঙ্গসহ কনটেন্ট, কার্যক্রম (সরানো / সতর্ক / সাসপেন্ড), Bulk action
Queue Table + Filter + Bulk Action, Severity Badge, Detail Drawer
TP109SOC36
User Moderation
/admin/social/users/[id]
ইতিহাস, Strike, সীমাবদ্ধতা, নোট, Appeal
Queue Table + Filter + Bulk Action; Sanction Dialog (কারণ বাধ্যতামূলক)
TP110SOC37
Pages & Groups Review
/admin/social/communities
নতুন / সন্দেহজনক তালিকা, অনুমোদন, বন্ধ
Review Cards, Approve/Reject
TP111SOC38
Hashtag & Trending Control
/admin/social/trending
Trending তালিকা, ব্লক / পিন
Trend Table, Pin/Block Action
TP112SOC39
Spam & Bot Detection
/admin/social/spam
সন্দেহজনক অ্যাকাউন্ট, গতি-সংকেত, কার্যক্রম
Flag Table, Score Badge, Bulk Action
TP113SOC40
Messenger Abuse Reports
/admin/social/messages
কেবল রিপোর্ট-করা বার্তা (গোপনীয়তা-সম্মত), কার্যক্রম
Report Queue, Thread View, Escalate
TP114SOC41
Appeals
/admin/social/appeals
আপিল তালিকা, মূল সিদ্ধান্ত, নতুন সিদ্ধান্ত
Queue Table + Filter + Bulk Action; মূল সিদ্ধান্ত পাশে

৩৬.৭ মডিউল ২ — কুইজ (Quiz)
৩৬.৭.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP115QUIZ01
Quiz Home
/quiz
Daily Quiz, ক্যাটাগরি, Trending, Featured, Leaderboard টিজার, লগইন CTA, Categories, Streak
Horizontal Rails
TP116QUIZ02
Daily Quiz
/quiz/daily
আজকের কুইজের বিবরণ, কাউন্টডাউন, Start (গেস্ট সীমিত)
Streak Banner, বড় Start CTA, Countdown
TP117QUIZ03
Category
/quiz/c/[slug]
কুইজ তালিকা, ফিল্টার (কঠিনতা / সময় / জনপ্রিয়তা), সার্চ
Quiz Card Grid, Difficulty Chips, Filter Bar
TP118QUIZ04
Quiz Detail
/quiz/[slug]
শিরোনাম, বিবরণ, প্রশ্ন সংখ্যা, সময়, কঠিনতা, নিয়ম, রেটিং, নির্মাতা, Start বাটন, Title, Questions Count, Time, Rules
স্পষ্ট Start CTA
TP119QUIZ05
Guest Try
/quiz/[slug]/try
সীমিত নমুনা (৩–৫ প্রশ্ন), ফল, “সম্পূর্ণ ফল সেভ করতে সাইন আপ”
Minimal Play UI, শেষে Sign Up Prompt
TP120QUIZ06
Public Leaderboard
/quiz/leaderboard
Top ১০০ (নাম লুকানো ইউজার বাদ), ক্যাটাগরি ফিল্টার, Podium
Podium (Top 3) + List, Period Tabs
TP121QUIZ07
Creator Public Profile
/quiz/by/[username]
নির্মাতার কুইজ, রেটিং, Follow
Cover, Stats, Quiz Grid, Follow CTA
TP122QUIZ08
Shared Result Card
/quiz/result/share/[id]
স্কোর, ব্যাজ, “তুমিও চেষ্টা করো” CTA
Share-ready Card, OG Image, Try CTA
TP123QUIZ09
Live Event Info
/quiz/live/[id]
সময়, পুরস্কার, নিয়ম, নিবন্ধন (লগইনে নিয়ে যায়)
Countdown, Join/Remind CTA, Rules

৩৬.৭.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP124QUIZ10
Quiz Start (Lobby)
/quiz/[slug]/start
নিয়ম সংক্ষেপ, সময়, চেষ্টার সীমা, “শুরু করুন” (প্রাথমিক CTA)
Rules Summary, বড় Start CTA, Time/Count Badge
TP125QUIZ11
Quiz Play
/quiz/[slug]/play
একটি প্রশ্ন, অপশন, টাইমার, Progress বার, Skip / Flag, বিঘ্নহীন লেআউট, Autosave, নেটওয়ার্ক ছিন্ন হলে পুনরুদ্ধার, Options, Timer
মিনিমাল, Distraction-free, বড় অপশন বাটন
TP126QUIZ12
Result
/quiz/result/[attemptId]
স্কোর, র‍্যাঙ্ক, সময়, সঠিক / ভুল, Confetti, Share, আবার চেষ্টা, Score, Rank, Review
Confetti, Answer-wise Review
TP127QUIZ13
Answer Review
/quiz/result/[attemptId]/review
প্রশ্নভিত্তিক সঠিক উত্তর + ব্যাখ্যা, নিজের উত্তর, Report question
Answer-wise Cards, Correct/Wrong রং + আইকন, Explanation Toggle
TP128QUIZ14
Certificate
/quiz/certificate/[id]
নাম, কুইজ, স্কোর, তারিখ, যাচাই-কোড, PDF ডাউনলোড
Certificate Preview, Download/Share
TP129QUIZ15
My Attempts
/quiz/me/history
সব চেষ্টা, ফিল্টার, স্কোর ট্রেন্ড
Card List, Score Badge, Retake
TP130QUIZ16
My Stats
/quiz/me/stats
Streak, XP, Accuracy, ক্যাটাগরি অনুযায়ী দক্ষতা, Level
Stat Cards, Category Bar Chart
TP131QUIZ17
Leaderboards
/quiz/leaderboards
Global / Category / Friends / Weekly ট্যাব, My Rank, Top 100
Podium (Top 3) + List
TP132QUIZ18
Achievements
/quiz/me/badges
অর্জিত / লক-করা ব্যাজ, শর্ত, অগ্রগতি
Badge Grid, Locked State, Progress
TP133QUIZ19
Bookmarks
/quiz/me/saved
সংরক্ষিত কুইজ ও প্রশ্ন
Question Cards, Remove/Practice
TP134QUIZ20
Challenge a Friend
/quiz/challenge/[id]
বন্ধু বাছাই, কুইজ, ফলাফল তুলনা
Friend Picker, Quiz Preview, Send CTA
TP135QUIZ21
Live Lobby
/quiz/live/[id]/lobby
অংশগ্রহণকারী সংখ্যা, কাউন্টডাউন, নিয়ম, Live Question, Scoreboard
Realtime Animation
TP136QUIZ22
Live Play
/quiz/live/[id]/play
রিয়েল-টাইম প্রশ্ন, টাইমার, লাইভ স্কোরবোর্ড
Realtime Animation, বড় Timer, ৪ অপশন বাটন
TP137QUIZ23
Live Final
/quiz/live/[id]/final
চূড়ান্ত র‍্যাঙ্ক, পুরস্কার, Share
Podium Animation, Rank Card, Share

৩৬.৭.৩ ক্রিয়েটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP138QUIZ24
Creator Dashboard
/quiz/studio
মোট চেষ্টা, গড় স্কোর, শীর্ষ কুইজ, আয়, নতুন তৈরি
Stat Cards, Chart + Table, Quick Create
TP139QUIZ25
My Quizzes
/quiz/studio/quizzes
Draft / Published / Archived, স্ট্যাটাস, Quick actions
Status Tabs, Card/Table Toggle, Row Actions
TP140QUIZ26
Quiz Builder — Basics
/quiz/studio/[id]/edit
শিরোনাম, বিবরণ, কভার, ক্যাটাগরি, ট্যাগ, কঠিনতা
Left Steps, Right Form, Autosave Indicator
TP141QUIZ27
Quiz Builder — Questions
/quiz/studio/[id]/questions
প্রশ্ন তালিকা (বামে), এডিটর (ডানে), ধরন (MCQ / True-False / ছবি / ক্রম / ফাঁকা পূরণ), ব্যাখ্যা, পয়েন্ট, ড্র্যাগ করে সাজানো, Question Editor, Settings, Preview
Left: Question List, Right: Editor
TP142QUIZ28
Quiz Builder — Settings
/quiz/studio/[id]/settings
সময়সীমা, প্রশ্ন / অপশন এলোমেলো, চেষ্টার সংখ্যা, পাস স্কোর, দৃশ্যমানতা, মূল্য (ঐচ্ছিক), Anti-cheat
Grouped Toggles, Advanced Collapse
TP143QUIZ29
Preview
/quiz/studio/[id]/preview
প্লেয়ারের মতো প্রিভিউ, মোবাইল / ডেস্কটপ
Device Frame Toggle, Play-as-Player
TP144QUIZ30
Publish Checklist
/quiz/studio/[id]/publish
যাচাই (ন্যূনতম প্রশ্ন, উত্তর সেট, কভার), Schedule, প্রকাশ
Checklist + Blocker Highlight, Publish CTA
TP145QUIZ31
Question Bank
/quiz/studio/bank
সংরক্ষিত প্রশ্ন, ট্যাগ, পুনর্ব্যবহার
Searchable Table, Tag Filter, Bulk Add
TP146QUIZ32
Import / AI Generate
/quiz/studio/import
CSV আপলোড, টেমপ্লেট ডাউনলোড, AI দিয়ে প্রশ্ন তৈরি (পর্যালোচনা বাধ্যতামূলক)
Upload/Prompt Panel, Save-এর আগে Review
TP147QUIZ33
Quiz Analytics
/quiz/studio/[id]/analytics
চেষ্টা, গড় স্কোর, সবচেয়ে কঠিন প্রশ্ন, Drop-off, সময় বিতরণ
Chart + Table, কঠিন প্রশ্নের Heatmap
TP148QUIZ34
Participants & Results
/quiz/studio/[id]/results
অংশগ্রহণকারী তালিকা, স্কোর, CSV Export
Table + Filter, Export
TP149QUIZ35
Live Host Console
/quiz/studio/live/[id]
প্রশ্ন নিয়ন্ত্রণ, টাইমার, Skip, অংশগ্রহণকারী ব্যবস্থাপনা, চূড়ান্ত ফল
Control Panel, Live Scoreboard, বড় Next বাটন
TP150QUIZ36
Collaborators
/quiz/studio/[id]/team
সহ-সম্পাদক আমন্ত্রণ, Role
Member List, Role Select, Invite
TP151QUIZ37
Earnings
/balance/earnings?source=quiz
কুইজ-সম্পর্কিত আয় (Balance Hub-এ)
Balance Card + Breakdown Chart

৩৬.৭.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP152QUIZ38
Quiz Review Queue
/admin/quiz/review
রিপোর্ট-করা / নতুন কুইজ, অনুমোদন, প্রত্যাখ্যান, কারণ
Queue Table + Filter + Bulk Action
TP153QUIZ39
Reported Questions
/admin/quiz/questions
ভুল উত্তর / আপত্তিকর রিপোর্ট, সংশোধন, সরানো
Queue Table + Filter + Bulk Action
TP154QUIZ40
Categories & Tags
/admin/quiz/categories
ক্যাটাগরি CRUD, ক্রম, ট্যাগ একীকরণ
Tree + Table, Merge/Rename
TP155QUIZ41
Daily Quiz Scheduler
/admin/quiz/daily
ক্যালেন্ডার, কুইজ নির্ধারণ, স্বয়ংক্রিয় বিকল্প
Calendar Grid, Drag-drop Slot
TP156QUIZ42
Anti-cheat Review
/admin/quiz/cheating
সন্দেহজনক চেষ্টা (অস্বাভাবিক গতি, ট্যাব বদল), স্কোর বাতিল, নিষেধাজ্ঞা
Flag Table, Attempt Timeline, Decision Buttons
TP157QUIZ43
Leaderboard Control
/admin/quiz/leaderboards
রিসেট নীতি, অযোগ্য ঘোষণা, ঋতু ব্যবস্থাপনা
Rule Form, Reset Confirm, Audit Note
TP158QUIZ44
XP & Badge Rules
/admin/quiz/gamification
XP সূত্র, ব্যাজ তৈরি / সম্পাদনা, Streak নিয়ম
Rule Table, Version, Preview Impact
TP159QUIZ45
Live Events Manager
/admin/quiz/live
ইভেন্ট তৈরি, পুরস্কার বাজেট, হোস্ট বরাদ্দ
Event Table + Calendar, Status Control
TP160QUIZ46
Featured Quizzes
/admin/quiz/featured
Home-এ পিন / ক্রম
Sortable List, Schedule

৩৬.৮ মডিউল ৩ — ফোরাম (Forum)
৩৬.৮.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP161FOR01
Forum Home
/forum
ক্যাটাগরি + সাম্প্রতিক থ্রেড, Pinned, Trending, Unanswered টিজার, সার্চ, Dense list, Categories, Latest Threads
Dense List (তথ্যঘন)
TP162FOR02
Category
/forum/c/[slug]
বিবরণ, থ্রেড তালিকা, ফিল্টার (Latest / Top / Unanswered / Solved), Sticky filter bar, Thread List, Filters
Sticky Filter Bar
TP163FOR03
Thread
/forum/t/[slug]
প্রশ্ন, উত্তর, Vote, Accepted / Best Answer হাইলাইট, ট্যাগ, সম্পর্কিত থ্রেড, উত্তর দিতে লগইন CTA, Question, Replies
Vote Rail বামে, Best Answer Highlight
TP164FOR04
Tag
/forum/tag/[tag]
ট্যাগ-বিবরণ, থ্রেড, সম্পর্কিত ট্যাগ
Tag Header, Thread List, Follow
TP165FOR05
Unanswered
/forum/unanswered
উত্তরহীন থ্রেড, বয়স, ক্যাটাগরি ফিল্টার
Dense List, Age Filter, Help CTA
TP166FOR06
Forum Search
/forum/search
কীওয়ার্ড, ফিল্টার (ট্যাগ / ক্যাটাগরি / তারিখ / সমাধান-অবস্থা), ফলাফল হাইলাইট
Filters (Solved/Tag/Date), Highlight Match
TP167FOR07
Member Profile
/forum/u/[username]
Reputation, ব্যাজ, শীর্ষ উত্তর, সাম্প্রতিক কার্যক্রম
Karma Badge, Activity Timeline
TP168FOR08
Top Contributors
/forum/top
সাপ্তাহিক / মাসিক / সর্বকালের তালিকা
Leaderboard List, Period Tabs
TP169FOR09
Rules
/forum/rules
আচরণবিধি, কীভাবে ভালো প্রশ্ন করবেন, শাস্তির ধাপ
Numbered Rules, Anchor Links

৩৬.৮.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP170FOR10
New Thread
/forum/new
শিরোনাম, এডিটর (Markdown / Rich), ক্যাটাগরি, ট্যাগ, সম্পর্কিত প্রশ্নের পরামর্শ, Draft autosave, প্রিভিউ, Editor, Tags, Category
Draft Autosave, Similar Questions Suggestion
TP171FOR11
Reply Composer
থ্রেডের ভেতরে
এডিটর, উদ্ধৃতি, ছবি / কোড ব্লক, Draft
Inline Editor, Quote, Draft Autosave
TP172FOR12
Thread Actions
থ্রেডের ভেতরে
Upvote / Downvote (Reputation অনুযায়ী), Accept answer (প্রশ্নকারী), Bookmark, Subscribe, Report, Edit / Delete (নিজের)
Overflow Menu, Destructive-এ Confirm
TP173FOR13
Edit History
/forum/t/[slug]/history
সংস্করণ তালিকা, পার্থক্য (diff), কে বদলেছে
Diff View, Version List
TP174FOR14
My Activity
/forum/me
আমার থ্রেড, উত্তর, Vote, ড্রাফট
Timeline, Type Filter
TP175FOR15
Subscriptions
/forum/me/following
অনুসৃত থ্রেড / ক্যাটাগরি / ট্যাগ, নোটিফিকেশন নিয়ম
List + Unsubscribe, Digest Setting
TP176FOR16
Reputation
/forum/me/reputation
Karma, অর্জিত সুবিধা (থ্রেশহোল্ড), ব্যাজ, টাইমলাইন, Badge, Activity
Timeline
TP177FOR17
Bookmarks
/forum/me/saved
সংরক্ষিত থ্রেড
Saved Thread List, Folder
TP178FOR18
Review Queue
/forum/review
বিশ্বস্ত ইউজারের জন্য: প্রস্তাবিত সম্পাদনা, প্রথম পোস্ট পর্যালোচনা, Approve / Reject
Task Cards, Approve/Reject, Progress

৩৬.৮.৩ ক্রিয়েটর / ক্যাটাগরি-মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP179FOR19
Category Mod Panel
/forum/c/[slug]/mod
Pin, Lock, Move, Merge, Split, রিপোর্ট সারি (শুধু নিজের ক্যাটাগরি)
Queue Tabs, Quick Actions
TP180FOR20
Wiki / Guide Editor
/forum/c/[slug]/wiki
ক্যাটাগরির গাইড সম্পাদনা, সংস্করণ
Rich Editor, Version History, Publish
TP181FOR21
Category Insights
/forum/c/[slug]/insights
সক্রিয় সদস্য, উত্তর-সময়, উত্তরহীন হার
Chart + Table

৩৬.৮.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP182FOR22
Mod Dashboard
/admin/forum
রিপোর্ট সারি, সাম্প্রতিক কার্যক্রম, সতর্কতা, Table + Bulk action, Reports, Actions, Logs
Table + Bulk Action
TP183FOR23
Reports Queue
/admin/forum/reports
কনটেন্ট + প্রসঙ্গ, কার্যক্রম (সরানো / সতর্ক / লক), লগ
Queue Table + Filter + Bulk Action
TP184FOR24
Thread Management
/admin/forum/threads
Merge, Split, Move, Pin, Lock, Delete / Restore
Table + Bulk Action (Move/Lock/Merge)
TP185FOR25
User Sanctions
/admin/forum/users
Warning, Mute, Suspend, Ban, মেয়াদ, কারণ, Appeal
Case Table, Duration Select, Reason Required
TP186FOR26
Spam Filter Rules
/admin/forum/spam
শব্দ / লিংক নিয়ম, নতুন-ইউজার সীমা, পরীক্ষামূলক চালানো
Rule List, Test Input, Hit Count
TP187FOR27
Categories
/admin/forum/categories
CRUD, ক্রম, অনুমতি, মডারেটর বরাদ্দ
Tree + Reorder, Permission Panel
TP188FOR28
Tags
/admin/forum/tags
Synonym, Merge, ব্লক
Table + Merge/Rename
TP189FOR29
Reputation Rules
/admin/forum/reputation
পয়েন্ট সূত্র, থ্রেশহোল্ড-ভিত্তিক সুবিধা
Rule Table, Preview Impact
TP190FOR30
Badges
/admin/forum/badges
ব্যাজ তৈরি / সম্পাদনা, শর্ত
Badge Grid + Criteria Form
TP191FOR31
Audit Log
/admin/forum/audit
মডারেশন কার্যক্রমের অপরিবর্তনীয় তালিকা
Immutable Table, Filter, Export

৩৬.৯ মডিউল ৮ — ব্লগ ও পাবলিশিং (Blog)
৩৬.৯.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP192BLOG01
Blog Home
/blog
ট্যাব (For You / Following / Latest), Topic rail, Editors' Picks, কার্ড (শিরোনাম, সারাংশ, লেখক, পড়ার সময়), Tabs (For You/Following/Latest), Topics Rail
Card List (Title, Excerpt, Author, Read Time), Sticky Topic Chips
TP193BLOG02
Topic
/blog/topic/[slug]
টপিকের পরিচিতি, সেরা লেখক, Latest / Top, Follow, Topic Intro, Top Writers, Latest/Top Articles
Follow Button, Tabs
TP194BLOG03
Article
/blog/[author]/[slug]
শিরোনাম, লেখক, তারিখ, পড়ার সময়, সূচি (TOC), বিষয়বস্তু (~৬৮০px, বড় ফন্ট), Reading progress, Reaction, মন্তব্য, সম্পর্কিত, Subscribe / Paywall কার্ড (Teaser + Fade + Upgrade), Structured data, Title, Date, Read Time, Content, Reactions, Comments, Related, Subscribe/Paywall CTA
কলাম ~৬৮০px, Body 18–20px/Line-height 1.7, Reading Progress Bar, Focus Mode; Paywall = Teaser + Fade + Upgrade Card
TP195BLOG04
Author Profile
/blog/@[username]
বায়ো, লেখা, Series, Follow / Subscribe / Tip, Newsletter signup, Bio, Articles
Tabs, Newsletter Signup
TP196BLOG05
Publication
/blog/pub/[slug]
Masthead, Section, লেখক, About, ব্র্যান্ডিং, Sections, Writers
Editorial Grid, Custom Branding
TP197BLOG06
Series
/blog/series/[slug]
ক্রমিক লেখা, অগ্রগতি, লেখক
Series Header, Ordered Part List, Progress
TP198BLOG07
Writers Directory
/blog/writers
সার্চ, টপিক, জনপ্রিয় লেখক
Card Grid, Topic Filter, Follow
TP199BLOG08
Blog Search
/blog/search
কীওয়ার্ড, ফিল্টার, ফলাফল
Filters (Topic/Date/Author), Highlight Match
TP200BLOG09
Subscribe / Membership
/blog/@[username]/subscribe
Tier, মূল্য, সুবিধা, Checkout-এ নেওয়া
Tier Compare Cards, একটাই CTA
TP201BLOG10
Partner Program Info
/blog/partner
যোগ্যতা, আয়ের ব্যাখ্যা, আবেদনের ধাপ
Checklist + CTA
TP202BLOG11
RSS Feed
/blog/@[username]/feed.xml
লেখার ফিড (paywall-সীমা মেনে)
XML, UI নেই

৩৬.৯.২ ইউজার (পাঠক) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP203BLOG12
Following Feed
/blog/following
অনুসৃত লেখক / টপিকের লেখা
Card List, Unread Marker
TP204BLOG13
Library
/blog/library
Saved, Reading Lists, History, Highlights (Grid / List), Bookmarks
Grid/List Toggle
TP205BLOG14
Reading Lists
/blog/library/lists/[id]
তালিকার লেখা, ক্রম, শেয়ার
List Cards, Reorder, Share
TP206BLOG15
Highlights & Notes
/blog/library/highlights
হাইলাইট, নোট, উৎস লেখা
Quote Cards, Source Link, Export
TP207BLOG16
My Subscriptions
/blog/subscriptions
সক্রিয় সাবস্ক্রিপশন, নবায়ন, বাতিল, রসিদ
List + Manage/Cancel, Renewal Date
TP208BLOG17
My Responses
/blog/me/responses
আমার মন্তব্য, সম্পাদনা / মুছে ফেলা
Comment List, Edit/Delete
TP209BLOG18
Article Focus Mode
Article-এর ভেতরে
বিঘ্নহীন পড়া, ফন্ট / থিম সামঞ্জস্য
Hidden Chrome, Typography Controls, Progress Bar

৩৬.৯.৩ ক্রিয়েটর (লেখক / প্রকাশক) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP210BLOG19
Writer Dashboard
/blog/studio
সারাংশ (Views, Reads, আয়), Drafts / Scheduled, Quick write, Summary Stats, Drafts/Scheduled/Published
Cards + Table, Quick Write
TP211BLOG20
Stories
/blog/studio/stories
Drafts / Scheduled / Published, ফিল্টার, Quick actions
Status Tabs (Draft/Scheduled/Published), Table + Row Actions
TP212BLOG21
Editor
/blog/studio/edit/[id]
শিরোনাম, বডি, Slash menu, Embed, ছবি, Autosave সূচক, Preview toggle, Title, Body, Publish Panel (Cover, Tags, Slug, Paywall, Schedule, SEO)
Distraction-free, Autosave Indicator, Preview Toggle
TP213BLOG22
Publish Panel
Editor-এর ভেতরে
কভার, ট্যাগ, slug, Paywall, Schedule, SEO (title / description / canonical), Series
Side Panel (Cover/Tags/Slug/Paywall/Schedule/SEO), Preview
TP214BLOG23
Series Manager
/blog/studio/series
Series তৈরি, লেখা যুক্ত / ক্রম
Sortable Parts, Add Story
TP215BLOG24
Publication Manager
/blog/studio/pub/[slug]
Masthead, Section, লেখক আমন্ত্রণ, Editorial queue, ব্র্যান্ডিং, Custom domain
Writers Table, Role Select, Branding Form
TP216BLOG25
Stats
/blog/studio/stats
Views, Reads, Read ratio, উৎস, পাঠক বিশ্লেষণ, তারিখ-সীমা, Sources, Audience
Chart + Table, Date Range
TP217BLOG26
Story Stats
/blog/studio/stats/[id]
একটি লেখার পারফরম্যান্স, Drop-off, রেফারার
Chart + Table, Source Breakdown, Read Ratio
TP218BLOG27
Earnings
/balance/earnings?source=blog
উৎসভিত্তিক আয়, Pending / Available (Balance Hub), Statements, Payout
Balance Card + Breakdown Chart
TP219BLOG28
Subscribers & Newsletter
/blog/studio/subscribers
সাবস্ক্রাইবার তালিকা, Tier, Broadcast কম্পোজার, ডেলিভারি রিপোর্ট, Subscriber List, Tiers
Table + Composer
TP220BLOG29
Membership Tiers
/blog/studio/tiers
Tier, মূল্য, সুবিধা, ফ্রি / পেইড কনটেন্ট নিয়ম
Tier Cards, Price Form, Benefits List
TP221BLOG30
Comments Moderation
/blog/studio/comments
মন্তব্য সারি, অনুমোদন / মুছে ফেলা / ব্লক
Queue List, Approve/Hide, Bulk Action
TP222BLOG31
Partner Program
/blog/studio/partner
যোগ্যতা চেকলিস্ট, আবেদন, স্ট্যাটাস
Checklist + CTA
TP223BLOG32
Studio Settings
/blog/studio/settings
প্রোফাইল, SEO ডিফল্ট, Monetization, Embed, Import / Export
Grouped Form, Domain/SEO Section

৩৬.৯.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP224BLOG33
Content Review
/admin/blog/review
রিপোর্ট-করা / ফ্ল্যাগড লেখা, কার্যক্রম
Queue Table, Preview Pane, Approve/Reject
TP225BLOG34
Editors' Picks Scheduler
/admin/blog/featured
পিন, ক্রম, সময়সূচি
Calendar + Drag-drop
TP226BLOG35
Topics Manager
/admin/blog/topics
টপিক CRUD, একীকরণ, Featured
Tree + Merge/Rename
TP227BLOG36
Partner Applications
/admin/blog/partner
আবেদন সারি, যোগ্যতা যাচাই, অনুমোদন / প্রত্যাখ্যান
Queue Table + Filter + Bulk Action
TP228BLOG37
Copyright / DMCA Queue
/admin/blog/dmca
Takedown, Counter-notice, Repeat infringer
Notice Queue, Counter-notice Timeline
TP229BLOG38
Earnings Quality Review
/admin/blog/earnings-quality
সন্দেহজনক Reads / ট্রাফিক, আয় আটকানো, Clawback
Anomaly Table, Chart, Hold/Release
TP230BLOG39
Newsletter Abuse
/admin/blog/newsletters
স্প্যাম রিপোর্ট, প্রেরণ সীমা, নিষেধাজ্ঞা
Report Queue, Sender Stats, Suspend
TP231BLOG40
Publication Verification
/admin/blog/publications
যাচাই অনুরোধ, ব্যাজ
Checklist + Documents, Decision

৩৬.১০ মডিউল ৪ — ই-কমার্স (Shop)
৩৬.১০.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP232SHOP01
Shop Home
/shop
ব্যানার, Flash Sale কাউন্টডাউন, ক্যাটাগরি, Recommended, Trending, Product rails, Banner, Categories
Product Rails
TP233SHOP02
Category
/shop/c/[slug]
সাব-ক্যাটাগরি, পণ্য গ্রিড, ফিল্টার (দাম, ব্র্যান্ড, রেটিং, ডেলিভারি), সর্টিং
Filter + Grid, Breadcrumb
TP234SHOP03
Search Results
/shop/search
ফলাফল, ফিল্টার (ডেস্কটপে বামে, মোবাইলে Bottom-sheet), সার্চ সাজেশন, Filters, Grid
Desktop বামে ফিল্টার; Mobile: Bottom-sheet Filter
TP235SHOP04
Product Detail
/shop/p/[slug]
গ্যালারি, দাম, ছাড়, Variant (সাইজ / রং), স্টক অবস্থা, Add to Cart / Buy now, ডেলিভারি আনুমানিক সময়, বিবরণ, Specs, Reviews, Q&A, সম্পর্কিত, Seller কার্ড, Sticky Buy Bar (মোবাইল), Structured data, Gallery, Price, Buy/Cart
Sticky Buy Bar (Mobile)
TP236SHOP05
Product Reviews
/shop/p/[slug]/reviews
রেটিং বিতরণ, ফিল্টার, ছবিসহ রিভিউ, “সহায়ক” ভোট
Rating Summary, Filter, Helpful Vote
TP237SHOP06
Seller Store
/shop/s/[store]
ব্যানার, বিবরণ, পণ্য, রেটিং, নীতি, Follow
Cover, Rating, Product Grid, Follow
TP238SHOP07
Brand Page
/shop/b/[slug]
ব্র্যান্ড বিবরণ, পণ্য
Hero, Product Rails
TP239SHOP08
Deals
/shop/deals
চলমান অফার, কাউন্টডাউন, ক্যাটাগরি ফিল্টার
Countdown Cards, Discount Badge
TP240SHOP09
Compare
/shop/compare
পণ্য পাশাপাশি, Spec পার্থক্য
Side-by-side Table, Difference Highlight
TP241SHOP10
Cart (Guest)
/cart
আইটেম, পরিমাণ, কুপন, সারাংশ, Live total, Checkout (লগইন / গেস্ট চেকআউট নীতি অনুযায়ী), Items, Coupon, Summary
Live Total
TP242SHOP11
Track Order
/track
অর্ডার নম্বর + ইমেইল / ফোন, স্ট্যাটাস টাইমলাইন
Order No. Input, Status Timeline
TP243SHOP12
Policies
/shop/policies
Shipping, Return, Refund, Warranty নীতি
Readable Column, Sticky TOC

৩৬.১০.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP244SHOP13
Checkout
/checkout
৪ ধাপ: Address → Delivery → Payment → Review; Progress বার, ন্যূনতম ফিল্ড, কুপন, মোট হিসাব, নিরাপদ পেমেন্ট (টোকেনাইজড)
৪ ধাপ, Progress Bar, Minimum Fields
TP245SHOP14
Order Success
/checkout/success/[id]
অর্ডার নম্বর, সারাংশ, আনুমানিক ডেলিভারি, ইনভয়েস, পরবর্তী পদক্ষেপ
Confirmation Card, Next Steps, Track CTA
TP246SHOP15
Orders
/shop/orders
স্ট্যাটাস ট্যাব, সার্চ, ফিল্টার
Status Tabs, Order Cards
TP247SHOP16
Order Detail
/shop/orders/[id]
স্ট্যাটাস টাইমলাইন, আইটেম, ঠিকানা, পেমেন্ট, ইনভয়েস PDF, Cancel (যোগ্য হলে), Return, Seller-কে বার্তা, ট্র্যাকিং, Status Timeline, Invoice
Timeline কম্পোনেন্ট
TP248SHOP17
Return / Refund Request
/shop/orders/[id]/return
আইটেম বাছাই, কারণ, ছবি আপলোড, সমাধান (Refund / Replace), পিকআপ, স্ট্যাটাস
Stepper, Reason Select, Photo Upload
TP249SHOP18
Dispute
/shop/orders/[id]/dispute
বিরোধের কারণ, Evidence, টাইমলাইন, মধ্যস্থতার ফল
Thread + Evidence, Status Timeline
TP250SHOP19
Write Review
/shop/orders/[id]/review
রেটিং, লেখা, ছবি / ভিডিও, পণ্য ও সেবা আলাদা রেটিং
Star Input, Photo Upload, Tips
TP251SHOP20
Wishlist
/shop/wishlist
সংরক্ষিত পণ্য, মূল্য-পতন অ্যালার্ট, Cart-এ সরানো
Grid, Price Drop Badge, Move to Cart
TP252SHOP21
Coupons
/shop/coupons
সক্রিয় / মেয়াদোত্তীর্ণ কুপন, শর্ত, কপি
Coupon Cards, Expiry, Copy
TP253SHOP22
Recently Viewed
/shop/recent
সাম্প্রতিক দেখা পণ্য, মুছে ফেলা
Horizontal Rail, Clear
TP254SHOP23
Product Q&A
Product Detail-এর ভেতরে
প্রশ্ন, Seller / ক্রেতার উত্তর, Vote
Question List, Answer Form, Helpful Vote

৩৬.১০.৩ সেলার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP255SHOP24
Seller Dashboard
/seller
আজকের বিক্রি, নতুন অর্ডার, কম স্টক সতর্কতা, পেআউট সারাংশ, Performance score, Sales, Orders, Products, Payouts, Analytics
Chart + Table
TP256SHOP25
Products
/seller/products
তালিকা, স্ট্যাটাস (Draft / Review / Live / Rejected), Quick edit, Bulk actions
Table + Filter + Bulk Action, Stock Badge
TP257SHOP26
Add / Edit Product
/seller/products/[id]
মৌলিক তথ্য, মিডিয়া, Variant, দাম ও ছাড়, ইনভেন্টরি, শিপিং, SEO, প্রিভিউ, জমা দিন
Tab Form, Image Reorder, Variant Matrix
TP258SHOP27
Bulk Import
/seller/products/import
CSV টেমপ্লেট, আপলোড, ত্রুটি রিপোর্ট
Template Download, Upload, Error Report
TP259SHOP28
Inventory
/seller/inventory
SKU অনুযায়ী স্টক, ইতিহাস, কম স্টক সীমা
Editable Table, Low-stock Highlight
TP260SHOP29
Orders
/seller/orders
সারি (নতুন / প্যাকিং / শিপড / ডেলিভারড), Bulk print label
Status Tabs, Table + Bulk Ship
TP261SHOP30
Order Detail
/seller/orders/[id]
আইটেম, ক্রেতার ঠিকানা, নিশ্চিত করা, প্যাক, Shipment তৈরি, ট্র্যাকিং, বাতিল
Timeline, Label Print, Actions
TP262SHOP31
Returns & Disputes
/seller/returns
অনুরোধ, সিদ্ধান্ত, Evidence, সময়সীমা
Case Table, Evidence View, Decision
TP263SHOP32
Shipping Settings
/seller/shipping
জোন, রেট, ক্যারিয়ার, প্রস্তুতির সময়
Zone Table, Rate Form
TP264SHOP33
Promotions
/seller/promotions
কুপন, ছাড় ক্যাম্পেইন, Flash sale যোগদান
Campaign Cards, Schedule Form
TP265SHOP34
Reviews & Q&A
/seller/reviews
রিভিউ, উত্তর দেওয়া, রিপোর্ট
Inbox List, Reply Box
TP266SHOP35
Analytics
/seller/analytics
বিক্রি, Conversion, শীর্ষ পণ্য, ট্রাফিক উৎস
Chart + Table, Date Range
TP267SHOP36
Store Settings
/seller/store
স্টোর নাম, ব্যানার, নীতি, ছুটি মোড
Grouped Form, Preview
TP268SHOP37
Verification (KYC)
/seller/verification
ব্যবসার নথি, পরিচয়, স্ট্যাটাস
Stepper, Status Badge
TP269SHOP38
Performance
/seller/performance
ডেলিভারি সময়, বাতিল হার, রিটার্ন হার, রেটিং, উন্নতির পরামর্শ
Score Cards, Metric Targets
TP270SHOP39
Team
/seller/team
স্টাফ আমন্ত্রণ, Role (Scoped)
Member Table, Role Select
TP271SHOP40
Payouts
/balance/payouts?source=shop
পেআউট ও আয় (Balance Hub-এ)
Balance Card + Statement Table

৩৬.১০.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP272SHOP41
Product Moderation
/admin/shop/products
নতুন / রিপোর্ট-করা পণ্য, নীতি-ভঙ্গ, অনুমোদন / প্রত্যাখ্যান
Queue Table + Filter + Bulk Action, Preview
TP273SHOP42
Categories & Attributes
/admin/shop/categories
ক্যাটাগরি গাছ, Attribute সেট, কমিশন হার
Tree + Attribute Form
TP274SHOP43
Seller Applications
/admin/shop/applications
আবেদন, নথি যাচাই, অনুমোদন
Queue Table + Filter + Bulk Action
TP275SHOP44
Seller Management
/admin/shop/sellers
তালিকা, সাসপেন্ড, কমিশন বদল, Performance
Table + Detail Panel, Suspend
TP276SHOP45
Orders Overview
/admin/shop/orders
সব অর্ডার, ফিল্টার, হস্তক্ষেপ
Table + Filter, Status Chips
TP277SHOP46
Disputes Center
/admin/shop/disputes
মধ্যস্থতা সারি, Evidence, সিদ্ধান্ত, SLA
Case Table, Evidence Panel, SLA
TP278SHOP47
Refund Approvals
/admin/shop/refunds
সীমার ওপরে Refund, দ্বিতীয় অনুমোদন
Queue Table + Filter + Bulk Action
TP279SHOP48
Fees & Commission
/admin/shop/fees
কমিশন কনফিগ, ফি নিয়ম
Rule Table, Version, Effective Date
TP280SHOP49
Campaigns & Coupons
/admin/shop/campaigns
প্ল্যাটফর্ম ক্যাম্পেইন, Flash sale, কুপন
Campaign Table, Budget Cap
TP281SHOP50
Homepage CMS
/admin/shop/homepage
ব্যানার, Rail, ক্রম, সময়সূচি
Block Editor, Preview, Schedule
TP282SHOP51
Shipping Carriers
/admin/shop/carriers
ক্যারিয়ার সংযোগ, রেট, ট্র্যাকিং ইন্টিগ্রেশন
Carrier Table, Rate Test
TP283SHOP52
Order Fraud Review
/admin/shop/fraud
ঝুঁকি স্কোর, হোল্ড করা অর্ডার, কার্যক্রম
Risk Table, Signals Panel, Hold/Release
TP284SHOP53
Reviews Moderation
/admin/shop/reviews
ভুয়া / আপত্তিকর রিভিউ, সরানো
Queue Table + Filter + Bulk Action
TP285SHOP54
Tax Config
/admin/shop/tax
অঞ্চলভিত্তিক কর নিয়ম
Rule Table (Country অনুযায়ী)

৩৬.১১ মডিউল ৫ — জব মার্কেটপ্লেস (Jobs ও Gigs)
৩৬.১১.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP286JOB01
Jobs Home
/jobs
বড় সার্চ, Recommended, ক্যাটাগরি, জনপ্রিয় কোম্পানি, Smart filters, Search Bar, Categories
বড় সার্চ + Smart Filters
TP287JOB02
Job Search
/jobs/search
ফলাফল + Preview pane (Master-detail), ফিল্টার (ধরন, অভিজ্ঞতা, বেতন, রিমোট, তারিখ), সংরক্ষিত সার্চ (লগইনে), Results, Job Preview Pane
Desktop: Master-Detail (দুই কলাম)
TP288JOB03
Job Detail
/jobs/[slug]
শিরোনাম, কোম্পানি, বেতন (যদি থাকে), বিবরণ, প্রয়োজনীয়তা, সুবিধা, Apply (Sticky), Save, Share, সম্পর্কিত চাকরি, Structured data (JobPosting), Description, Company
Sticky Apply
TP289JOB04
Company Page
/jobs/company/[slug]
পরিচিতি, সংস্কৃতি, খোলা পদ, লোকেশন, Follow
Cover, About, Open Jobs, Reviews
TP290JOB05
SEO: Category / Location
/jobs/c/[cat], /jobs/in/[city]
তালিকা, গড় বেতন, ফিল্টার
Landing List, Filter Chips, Breadcrumb
TP291JOB06
Salary Insights
/jobs/salaries
পদ অনুযায়ী বেতনের পরিসর, ট্রেন্ড
Range Chart, Filter, Source Note
TP292JOB07
For Employers
/jobs/employers
সুবিধা, প্ল্যান ও মূল্য, Post a job CTA
Value Cards, Pricing Teaser, Post Job CTA
TP293JOB08
Gigs Home
/gigs
ক্যাটাগরি, জনপ্রিয় Gig, ফ্রিল্যান্সার
Category Cards, Search, Top Sellers
TP294JOB09
Gig Detail
/gigs/[slug]
প্যাকেজ (Basic / Standard / Pro), বিবরণ, রিভিউ, ফ্রিল্যান্সার, Order
Gallery, Package Tabs (Basic/Std/Premium), Sticky Order
TP295JOB10
Talent Profile
/talent/[username]
দক্ষতা, পোর্টফোলিও, রিভিউ, Hire / Message
Header, Portfolio, Reviews, Contact CTA

৩৬.১১.২ ইউজার (প্রার্থী / ক্রেতা) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP296JOB11
Apply Flow
/jobs/[slug]/apply
ধাপ: Resume → প্রশ্ন → পর্যালোচনা → জমা; Stepper, Draft সংরক্ষণ, Questions, Review
Stepper
TP297JOB12
My Applications
/jobs/me/applications
স্ট্যাটাস ট্যাব (Applied / Viewed / Interview / Offer / Rejected), Status badge, Status Tabs
Status Badge
TP298JOB13
Application Detail
/jobs/me/applications/[id]
টাইমলাইন, বার্তা, Withdraw
Status Timeline, Message Thread
TP299JOB14
Saved Jobs
/jobs/me/saved
সংরক্ষিত চাকরি, মেয়াদ সতর্কতা
Card List, Remove, Alert Toggle
TP300JOB15
Job Alerts
/jobs/me/alerts
সংরক্ষিত সার্চ, ফ্রিকোয়েন্সি, চ্যানেল
Alert Cards, Frequency Select
TP301JOB16
Resume Builder
/jobs/me/resume
সেকশন সম্পাদক, লাইভ প্রিভিউ (Split), টেমপ্লেট, PDF Export, Live Preview
Split Editor
TP302JOB17
My Job Profile
/jobs/me/profile
দক্ষতা, অভিজ্ঞতা, শিক্ষা, পোর্টফোলিও, পছন্দ, দৃশ্যমানতা (Recruiter-দের কাছে)
Section Cards, Completeness Meter
TP303JOB18
Recommended
/jobs/me/recommended
AI-মিল চাকরি, মিলের কারণ, “আগ্রহ নেই”
Match % Badge, Dismiss
TP304JOB19
Interviews
/jobs/me/interviews
সময়সূচি, যোগদান লিংক, প্রস্তুতির টিপস
Calendar/List, Join Button, Reschedule
TP305JOB20
Assessments
/jobs/me/assessments
পরীক্ষা, সময়, ফল
Timer, Progress, Distraction-free
TP306JOB21
Offers
/jobs/me/offers
অফার বিবরণ, গ্রহণ / প্রত্যাখ্যান / আলোচনা
Offer Card, Accept/Decline Confirm
TP307JOB22
Gig Orders
/gigs/me/orders
ক্রয়কৃত Gig, ডেলিভারি, রিভিশন, রিভিউ
Status Tabs, Delivery Timeline, Chat

৩৬.১১.৩ নিয়োগকারী / ফ্রিল্যান্সার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP308JOB23
Employer Dashboard
/employer
সক্রিয় পদ, নতুন আবেদন, ইন্টারভিউ আজ, মেট্রিক্স
Stat Cards, Pipeline Summary
TP309JOB24
Company Profile
/employer/company
লোগো, বিবরণ, সংস্কৃতি, ছবি, যাচাই স্ট্যাটাস
Live Preview, Branding Form
TP310JOB25
Post a Job
/employer/jobs/new
মৌলিক তথ্য, বিবরণ, প্রয়োজনীয়তা, বেতন, Screening questions, Pipeline ধাপ, প্রিভিউ, প্রকাশ / Boost
Stepper, Template Select, Preview
TP311JOB26
My Jobs
/employer/jobs
স্ট্যাটাস, আবেদন সংখ্যা, মেয়াদ, নবায়ন / বন্ধ
Status Tabs, Table, Row Actions
TP312JOB27
Applicant Pipeline
/employer/jobs/[id]/pipeline
Kanban (Applied → Screen → Interview → Offer → Hired), Drag-and-drop, Bulk action, Kanban Board, Candidates
Drag-and-drop
TP313JOB28
Candidate Profile
/employer/candidates/[id]
Resume, উত্তর, নোট, স্কোর, AI মিল (ব্যাখ্যাসহ), বার্তা
Resume Viewer, Notes, Stage Select
TP314JOB29
Talent Search
/employer/talent
দক্ষতা / লোকেশন ফিল্টার, সংরক্ষিত তালিকা, যোগাযোগ
Filters + Result Cards, Save Search
TP315JOB30
Interview Scheduler
/employer/interviews
ক্যালেন্ডার, সময় প্রস্তাব, লিংক, রিমাইন্ডার
Calendar Grid, Slot Picker, Invite
TP316JOB31
Offers
/employer/offers
অফার তৈরি, পাঠানো, অবস্থা
Offer Form, Template, Status
TP317JOB32
Assessments Builder
/employer/assessments
পরীক্ষা তৈরি, বরাদ্দ, ফল
Question Editor, Preview
TP318JOB33
Team & Roles
/employer/team
রিক্রুটার আমন্ত্রণ, Role, পদ-ভিত্তিক অ্যাক্সেস
Member Table, Role Select
TP319JOB34
Analytics
/employer/analytics
আবেদন উৎস, Time-to-hire, Funnel
Chart + Table
TP320JOB35
Plans & Billing
/employer/billing
প্ল্যান, পোস্ট ক্রেডিট, ইনভয়েস
Plan Cards, Invoice Table
TP321JOB36
Gig Studio
/gigs/studio
Gig তৈরি / সম্পাদনা, অর্ডার, প্রস্তাব, আয় (Balance Hub লিংক)
Gig Editor, Package Form, Preview

৩৬.১১.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP322JOB37
Job Moderation
/admin/jobs/review
স্ক্যাম / ডুপ্লিকেট / নীতি-ভঙ্গ চাকরি, কার্যক্রম
Queue Table + Filter + Bulk Action
TP323JOB38
Company Verification
/admin/jobs/companies
যাচাই অনুরোধ, নথি, ব্যাজ
Document Viewer + Checklist
TP324JOB39
Employer Approvals
/admin/jobs/employers
নতুন নিয়োগকারী, সীমা, সাসপেন্ড
Queue Table + Filter + Bulk Action
TP325JOB40
Reports
/admin/jobs/reports
রিপোর্ট-করা চাকরি / প্রোফাইল, কার্যক্রম
Queue Table + Filter + Bulk Action
TP326JOB41
Taxonomy
/admin/jobs/taxonomy
ক্যাটাগরি, দক্ষতা, পদবি, একীকরণ
Tree + Merge
TP327JOB42
Featured Jobs
/admin/jobs/featured
পিন, ক্রম, সময়সূচি
Sortable List, Schedule
TP328JOB43
AI Match Tuning
/admin/jobs/ai-match
ওজন, বৈষম্য-পরীক্ষা (fairness audit), ফল পর্যালোচনা
Weight Sliders, Preview, Version
TP329JOB44
Scam Detection
/admin/jobs/scams
সন্দেহজনক নিয়োগকারী, পদ্ধতি, ব্লক
Flag Table, Signals, Block
TP330JOB45
Pricing & Plans
/admin/jobs/plans
পোস্ট মূল্য, প্ল্যান, প্রমো
Plan Matrix, Inline Edit
TP331JOB46
Gigs Moderation
/admin/jobs/gigs
Gig রিভিউ, নীতি-ভঙ্গ
Queue Table + Filter + Bulk Action
TP332JOB47
Gig Disputes
/admin/jobs/gig-disputes
মধ্যস্থতা, Evidence, সিদ্ধান্ত
Case Table, Evidence
TP333JOB48
Candidate Data Requests
/admin/jobs/privacy
তথ্য Export / Delete অনুরোধ, সময়সীমা
Request Queue, Deadline Badge

৩৬.১২ মডিউল ৬ — স্টক মিডিয়া (Stock Media)
৩৬.১২.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP334STOCK01
Stock Home
/stock
বড় সার্চ + টাইপ চিপস (ছবি / ভেক্টর / ভিডিও / অডিও / 3D / টেমপ্লেট), Trending, Collections, Free Picks, Masonry rails, Hero Search
বড় Search Bar + Type Chips; Masonry Rails
TP335STOCK02
Search Results
/stock/search
Masonry / Justified গ্রিড, ফিল্টার (টাইপ, ওরিয়েন্টেশন, রং, লাইসেন্স, AI-তৈরি, মানুষসহ), Hover quick-actions (Save / Download), Sticky filter bar, Masonry Grid, Filters
Justified/Masonry Grid, Hover Quick-actions (Save/Download), Sticky Filter Bar
TP336STOCK03
Category
/stock/c/[slug]
ক্যাটাগরির সেরা ও নতুন অ্যাসেট, ফিল্টার
Masonry Grid, Filter Bar, Breadcrumb
TP337STOCK04
Asset Detail
/stock/a/[id]
বড় প্রিভিউ (ওয়াটারমার্কসহ), License panel, Download CTA, কীওয়ার্ড, নির্মাতা, সমজাতীয়, Collections, “AI-তৈরি” লেবেল (প্রযোজ্য হলে), Sticky download bar (মোবাইল), Large Preview, Similar
বামে প্রিভিউ, ডানে License + CTA; Mobile: Sticky Download Bar
TP338STOCK05
Collection
/stock/collections/[slug]
কিউরেটেড অ্যাসেট, নির্মাতা, Save collection
Header + Masonry Grid, Save All
TP339STOCK06
Contributor Profile
/stock/by/[username]
পোর্টফোলিও, ডাউনলোড সংখ্যা, Follow
Cover, Stats, Portfolio Grid, Follow
TP340STOCK07
Free Picks
/stock/free
বিনামূল্যের অ্যাসেট, শর্ত
Masonry Grid, Free Badge
TP341STOCK08
Pricing / Plans
/stock/pricing
Free / Pro / Team তুলনা, Credit pack, Annual toggle, FAQ, Free vs Pro vs Team
Compare Table, Annual Toggle
TP342STOCK09
Licenses
/stock/licenses
লাইসেন্সের ধরন ও ব্যবহারের নিয়ম, উদাহরণ, সীমা
Compare Table, Use-case Icons
TP343STOCK10
Visual Search
/stock/visual-search
ছবি আপলোড / লিংক, সদৃশ অ্যাসেট, ফিল্টার
Drag-drop Image, Similar Grid
TP344STOCK11
Contribute
/stock/contribute
কীভাবে আয় করবেন, আয়ের হার, নির্দেশিকা, আবেদনের CTA
Value Cards, Steps, Apply CTA

৩৬.১২.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP345STOCK12
Library
/stock/library
Saved, Boards / Folder tree, Downloads, Licenses (Grid + Folder)
Grid + Folder Tree
TP346STOCK13
Download Center
/stock/library/downloads
পুনরায় ডাউনলোড, ফাইল ফরম্যাট বাছাই, ইতিহাস
Table, Re-download, License Link
TP347STOCK14
License Detail
/stock/licenses/[id]
লাইসেন্স সার্টিফিকেট, অ্যাসেট, ব্যবহারের অধিকার, PDF
Certificate Layout, PDF Download
TP348STOCK15
Plan & Credits
/stock/account
বর্তমান প্ল্যান, বাকি ক্রেডিট / ডাউনলোড, ব্যবহারের ইতিহাস, আপগ্রেড
Plan Card, Credit Meter, Top-up
TP349STOCK16
Checkout
/stock/checkout
প্ল্যান / Credit pack / একক অ্যাসেট, কর, পেমেন্ট, রসিদ
Stepper, Order Summary, Minimal Fields
TP350STOCK17
AI Studio
/stock/ai
Prompt, Style, Aspect, ফলাফল, History, ক্রেডিট ব্যবহার, Library-তে সংরক্ষণ, ব্যবহারের নীতি, Results
Split Canvas
TP351STOCK18
Following
/stock/following
অনুসৃত নির্মাতার নতুন কাজ
Creator Cards, New Uploads Feed
TP352STOCK19
Team Workspace
/stock/team
সিট, ভাগ করা Library, লাইসেন্স বরাদ্দ, ব্যবহার রিপোর্ট
Shared Boards, Member Roles
TP353STOCK20
Report Asset
মোডাল
কারণ (কপিরাইট / অনুপযুক্ত / ভুল ট্যাগ), বিবরণ
Bottom Sheet, Reason, Evidence

৩৬.১২.৩ ক্রিয়েটর (কন্ট্রিবিউটর) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP354STOCK21
Contributor Onboarding
/stock/studio/onboarding
শর্ত, পরিচয় / KYC, কর তথ্য, পেআউট পদ্ধতি, নমুনা কাজ
Stepper, Agreement, Tax Form
TP355STOCK22
Contributor Dashboard
/stock/studio
আয়, আপলোড অবস্থা, ডাউনলোড ট্রেন্ড, Insights, Earnings, Uploads, Status
Chart + Table
TP356STOCK23
Upload Wizard
/stock/studio/upload
ধাপ: ফাইল → মেটাডেটা (শিরোনাম, কীওয়ার্ড, AI-সাজেশন) → Release (মডেল / প্রপার্টি) → জমা; Bulk edit, Files → Metadata → Release → Submit
৪ ধাপ Stepper, Bulk Edit
TP357STOCK24
My Portfolio
/stock/studio/assets
Pending / Approved / Rejected, ফিল্টার, Bulk action
Grid + Status Filter, Bulk Edit
TP358STOCK25
Rejection Feedback
/stock/studio/assets/[id]
প্রত্যাখ্যানের কারণ, উদাহরণ, সংশোধন করে পুনরায় জমা
Reason Cards, Fix Tips, Resubmit
TP359STOCK26
Releases
/stock/studio/releases
Release আপলোড, অ্যাসেটের সাথে যুক্ত, যাচাই-অবস্থা
Table + Upload, Asset লিংক
TP360STOCK27
Sales Insights
/stock/studio/insights
ডাউনলোড, শীর্ষ অ্যাসেট, সার্চ টার্ম, দেশ অনুযায়ী
Chart + Table
TP361STOCK28
Royalty Statements
/balance/statements?source=stock
মাসিক রয়্যালটি (Balance Hub-এ)
Month Table, PDF Download
TP362STOCK29
My Collections
/stock/studio/collections
কালেকশন তৈরি, অ্যাসেট যুক্ত, প্রকাশ
Board Grid, Reorder
TP363STOCK30
Contributor Profile Edit
/stock/studio/profile
বায়ো, ছবি, লিংক, দৃশ্যমানতা
Live Preview Form
TP364STOCK31
Learn
/stock/studio/learn
নির্দেশিকা, প্রত্যাখ্যানের সাধারণ কারণ, চাহিদার ট্রেন্ড
Guide Cards, Video Tutorials
TP365STOCK32
Levels
/stock/studio/levels
স্তর, কমিশন হার, পরবর্তী স্তরের শর্ত
Progress Ring, Level Benefits

৩৬.১২.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP366STOCK33
Asset Review Queue
/admin/stock/review
অ্যাসেট প্রিভিউ, মান / কপিরাইট / Release যাচাই, Approve / Reject + কারণ, Bulk, QA নমুনা
Preview Grid, Approve/Reject Keys, Reason Select
TP367STOCK34
Copyright & IP Reports
/admin/stock/ip
DMCA, Takedown, Counter-notice, Repeat infringer
Case Queue, Side-by-side Compare
TP368STOCK35
Similarity & Duplicates
/admin/stock/duplicates
সদৃশ / চুরি সন্দেহ, তুলনা, কার্যক্রম
Match Pairs View, Similarity Score
TP369STOCK36
AI Content Policy
/admin/stock/ai-policy
AI-তৈরি লেবেল, নীতি যাচাই, নিষিদ্ধ বিষয়
Rule Form, Label Preview
TP370STOCK37
Taxonomy & Keywords
/admin/stock/taxonomy
ক্যাটাগরি, কীওয়ার্ড, Synonym
Tree + Bulk Edit
TP371STOCK38
Licensing Config
/admin/stock/licensing
লাইসেন্স ধরন, শর্ত, সংস্করণ
License Matrix, Version
TP372STOCK39
Plans & Credits
/admin/stock/plans
প্ল্যান, Credit pack, মূল্য
Plan Matrix, Inline Edit
TP373STOCK40
Contributor Management
/admin/stock/contributors
স্তর, কমিশন, সাসপেন্ড, KYC
Table + Detail Panel, Level Control
TP374STOCK41
Royalty Runs
/admin/stock/royalties
মাসিক গণনা, পর্যালোচনা, অনুমোদন (Finance)
Run Table, Preview Totals, Approve
TP375STOCK42
Curation
/admin/stock/curation
Featured Collection, Home ক্রম
Drag-drop Collections, Schedule
TP376STOCK43
Search Tuning
/admin/stock/search
Ranking, Synonym, ব্লক
Boost Rules, Test Query
TP377STOCK44
Fraud Review
/admin/stock/fraud
ডাউনলোড অপব্যবহার, অ্যাকাউন্ট শেয়ারিং, কার্যক্রম
Risk Table, Signals Panel

৩৬.১৩ মডিউল ৭ — টুলস (Tools)
৩৬.১৩.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP378TOOL01
Tools Home
/tools
সার্চ, ক্যাটাগরি গ্রিড, জনপ্রিয় টুল, Favorites (লগইনে)
সার্চ + ক্যাটাগরি গ্রিড + Favorites
TP379TOOL02
Category
/tools/c/[slug]
টুল তালিকা, ফিল্টার
Tool Card Grid, Filter, Favorite Star
TP380TOOL03
Tool Page
/tools/[slug]
বামে Input, ডানে Result (মোবাইলে উপরে-নিচে), ব্যবহার সীমা, গোপনীয়তা নোট (ডেটা কীভাবে প্রক্রিয়া হয়), FAQ, সম্পর্কিত টুল, SEO কনটেন্ট
Input বামে, Result ডানে (মোবাইলে উপরে-নিচে)

৩৬.১৩.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP381TOOL04
Favorites
/tools/me/favorites
প্রিয় টুল, ক্রম
Card Grid, Reorder
TP382TOOL05
History
/tools/me/history
সংরক্ষিত ফলাফল, পুনরায় চালানো, মুছে ফেলা
List, Re-run, Clear
TP383TOOL06
Usage & Limits
/tools/me/usage
ব্যবহারের পরিমাণ, প্ল্যান সীমা, আপগ্রেড
Meter, Plan Compare, Upgrade CTA
TP384TOOL07
Presets
/tools/me/presets
সংরক্ষিত ইনপুট সেটিংস
Preset Cards, Apply/Edit

৩৬.১৩.৩ ক্রিয়েটর (টুল ডেভেলপার) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP385TOOL08
Developer Console
/tools/dev
আমার টুল, স্ট্যাটাস, ব্যবহার, আয়
Stat Cards, Tool List
TP386TOOL09
Create / Edit Tool
/tools/dev/[id]
Manifest, UI schema, Input / Output সংজ্ঞা, Permission ঘোষণা
Form + Schema Editor, Live Preview
TP387TOOL10
Sandbox
/tools/dev/[id]/test
পরীক্ষামূলক চালানো, লগ, ত্রুটি
Split Input/Output, Logs Panel
TP388TOOL11
Submit & Versions
/tools/dev/[id]/versions
পর্যালোচনার জন্য জমা, সংস্করণ ইতিহাস, Rollback
Version Table, Changelog, Submit Stepper
TP389TOOL12
Tool Analytics
/tools/dev/[id]/analytics
ব্যবহার, ত্রুটি হার, রিভিউ
Chart + Table
TP390TOOL13
Dev Docs
/tools/dev/docs
Plugin framework গাইড, উদাহরণ, নীতি
Sidebar TOC, Code Blocks, Search

৩৬.১৩.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP391TOOL14
Tool Registry
/admin/tools
সব টুল, চালু / বন্ধ, Feature flag, সীমা
Table + Status Toggle, Version
TP392TOOL15
Review Queue
/admin/tools/review
জমা-দেওয়া টুলের কোড / আচরণ পর্যালোচনা, অনুমোদন
Queue Table + Filter + Bulk Action
TP393TOOL16
Abuse Monitoring
/admin/tools/abuse
Rate limit লঙ্ঘন, অপব্যবহার প্যাটার্ন, ব্লক
Alert Table, Rate Graph
TP394TOOL17
Categories
/admin/tools/categories
ক্যাটাগরি, ক্রম
Tree + Reorder
TP395TOOL18
Usage Analytics
/admin/tools/analytics
টুল অনুযায়ী ব্যবহার, খরচ
Chart + Table
TP396TOOL19
Limits per Plan
/admin/tools/limits
প্ল্যান অনুযায়ী ব্যবহার সীমা
Matrix Table (Plan × Limit), Inline Edit

৩৬.১৪ বিজ্ঞাপন সিস্টেম (Native Ads ও Boost)
৩৬.১৪.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP397ADS01
Advertise
/ads
কীভাবে কাজ করে, ফরম্যাট, মূল্য, সফলতার গল্প, শুরু করুন CTA
Hero, Format Cards, Start CTA
TP398ADS02
Ad Formats
/ads/formats
মডিউল অনুযায়ী Ad Card নমুনা (Feed, Quiz, Shop, Jobs, Stock, Blog)
Format Gallery, Preview Mockup
TP399ADS03
Ad Policies
/ads/policies
অনুমোদিত / নিষিদ্ধ বিজ্ঞাপন, ল্যান্ডিং-পেজ নিয়ম
Readable Column, Allowed/Not Allowed উদাহরণ
TP400ADS04
Why This Ad
/ads/why/[id]
কেন দেখানো হচ্ছে, লক্ষ্যবস্তুর ধরন, নিয়ন্ত্রণ
Modal, সংক্ষিপ্ত কারণ, Preferences লিংক

৩৬.১৪.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP401ADS05
Ad Preferences
/settings/ads
আগ্রহ সম্পাদনা, বিজ্ঞাপনদাতা লুকানো, ব্যক্তিগতকরণ বন্ধ
Topic Toggles, Reset
TP402ADS06
Report Ad
মোডাল
কারণ, বিবরণ, “এই বিজ্ঞাপন আর দেখাবেন না”
Bottom Sheet, Reason List

৩৬.১৪.৩ বিজ্ঞাপনদাতা পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP403ADS07
Ads Manager
/ads/manager
খরচ, Impressions, Clicks, চলমান ক্যাম্পেইন, সতর্কতা
Summary Cards, Campaign Table, Quick Boost
TP404ADS08
Create Campaign
/ads/manager/new
উদ্দেশ্য, দর্শক, Placement (মডিউল অনুযায়ী), বাজেট ও সময়সূচি, Creative, ফান্ডিং উৎস, পর্যালোচনা
Stepper (Goal → Audience → Budget → Creative → Review), Live Preview
TP405ADS09
Quick Boost
/ads/boost/[type]/[id]
পোস্ট / পণ্য / চাকরি Boost: বাজেট, সময়, আনুমানিক Reach
একটি Screen, Budget Slider, Estimated Reach
TP406ADS10
Campaigns
/ads/manager/campaigns
তালিকা, স্ট্যাটাস, বাজেট ব্যবহার
Status Tabs, Table + Bulk Action
TP407ADS11
Campaign Detail
/ads/manager/campaigns/[id]
Ad set, Ads, পারফরম্যান্স, বিরতি / সম্পাদনা
Chart + Table, Edit Panel
TP408ADS12
Creative Library
/ads/manager/creatives
ছবি / ভিডিও / টেক্সট, অনুমোদন-অবস্থা
Grid, Status Badge, Upload
TP409ADS13
Audiences
/ads/manager/audiences
সংরক্ষিত দর্শক, আকার অনুমান, নিয়ম
Saved Audience Cards, Size Estimate
TP410ADS14
Reports
/ads/manager/reports
Impressions, Clicks, CTR, CPC, Conversions, Spend, Export
Chart + Table, Export, Schedule
TP411ADS15
Billing & Funding
/ads/manager/billing
Service Balance, ইনভয়েস, Top-up (অনুমোদিত হলে)
Balance Card, Top-up, Invoice Table
TP412ADS16
Review Status
/ads/manager/review
প্রত্যাখ্যানের কারণ, সংশোধন, আপিল
Status Timeline, Fix Suggestions
TP413ADS17
Team Access
/ads/manager/team
সহকর্মী আমন্ত্রণ, Role
Member Table, Role Select

৩৬.১৪.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP414ADS18
Ads Review Queue
/admin/ads/review
নতুন Creative, নীতি যাচাই, Approve / Reject
Creative Preview + Checklist, Approve/Reject
TP415ADS19
Violations & Appeals
/admin/ads/appeals
নীতি-ভঙ্গ, আপিল, সিদ্ধান্ত
Queue Table + Filter + Bulk Action
TP416ADS20
Auction & Pricing
/admin/ads/pricing
Bid floor, Ad load সীমা (মডিউল অনুযায়ী)
Rule Form, Simulation, Version
TP417ADS21
Placements
/admin/ads/placements
Slot তালিকা, চালু / বন্ধ, ফরম্যাট
Placement Map, Toggle, Frequency Cap
TP418ADS22
House Ads
/admin/ads/house
নিজস্ব বিজ্ঞাপন, সময়সূচি
Campaign Table, Schedule
TP419ADS23
Invalid Traffic
/admin/ads/fraud
অবৈধ ক্লিক / Impression, Refund
Anomaly Chart, Refund Action
TP420ADS24
Advertiser Accounts
/admin/ads/advertisers
তালিকা, সীমা, সাসপেন্ড
Table + Detail Panel, Limits
TP421ADS25
Billing & Limits
/admin/ads/billing
ঋণ-সীমা (শুধু অনুমোদিত চুক্তিতে), ইনভয়েস
Limit Form, Invoice Table
TP422ADS26
Brand Safety
/admin/ads/brand-safety
নিষিদ্ধ ক্যাটাগরি, বিষয়-ভিত্তিক বাদ
Category Toggles, Keyword Block List

৩৬.১৫ Affiliate ও Support পেজ (প্ল্যাটফর্ম-ব্যাপী)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP423AFF01
Affiliate Program
/affiliate/join
প্রোগ্রামের ব্যাখ্যা, কমিশন হার (Config থেকে), Cookie মেয়াদ, শর্ত, আবেদন বা যোগ দেওয়ার CTA
Hero, Commission Table, Apply CTA
TP424AFF02
Affiliate Dashboard
/affiliate
ক্লিক, কনভার্শন, আয় (Pending / Available), শীর্ষ লিংক, সাম্প্রতিক কার্যক্রম; পেআউট Balance Hub-এ (৩৬.৫)
Stat Cards, Chart, Top Links
TP425AFF03
Affiliate Links
/affiliate/links
মডিউল, পণ্য বা পেজ অনুযায়ী লিংক তৈরি, UTM, QR কোড, কপি / শেয়ার, লিংক বন্ধ করা
Link Table, QR, Copy Button
TP426AFF04
Campaigns & Assets
/affiliate/campaigns
ক্যাম্পেইন তালিকা, প্রচারের সামগ্রী (Banner, ক্যাপশন), পারফরম্যান্স তুলনা
Asset Gallery, Download, Performance
TP427AFF05
Affiliate Reports
/affiliate/reports
Clicks, Conversions, Refund-এ বাদ যাওয়া আয়, তারিখ ফিল্টার, Export
Chart + Table, Date Range, Export
TP428AFF06
Affiliate Terms
/affiliate/terms
নীতি, বিজ্ঞাপন-প্রকাশের নিয়ম, নিষিদ্ধ প্রচার (Spam, Self-referral), সংস্করণ
Readable Column, Do/Don't উদাহরণ
TP429SUP01
Support Home
/support
চলমান টিকিট, নতুন টিকিট, Help Center সার্চ, যোগাযোগের সময় ও উত্তরের আনুমানিক সময়
Search Bar, Open Tickets, New Ticket CTA
TP430SUP02
New Ticket
/support/new
বিষয় ও মডিউল, বার্তা, ফাইল সংযুক্তি, সংশ্লিষ্ট Order / Payout / Report লিংক
সংক্ষিপ্ত ফর্ম, Category Select, File Upload
TP431SUP03
My Tickets
/support/tickets
স্টেটাস (Open / Waiting / Resolved), ফিল্টার, সার্চ
Status Tabs, Search
TP432SUP04
Ticket Detail
/support/tickets/[id]
কথোপকথন, ফাইল, স্টেটাস টাইমলাইন, Reopen, সমাধানের পর রেটিং
Thread, Status Timeline, Reopen/Rate
TP433SUP05
Decision Appeal
/appeals/[id]
কনটেন্ট বা অ্যাকাউন্টের সিদ্ধান্তের কারণ, আপিল ফর্ম, সময়সীমা, ফলাফল
Decision Summary, Appeal Form, Deadline

৩৬.১৬ প্ল্যাটফর্ম অ্যাডমিন কনসোল (স্টাফ)
স্টাফ পেজ আলাদা Admin ডোমেইনে চলে, MFA বাধ্যতামূলক এবং Role অনুযায়ী মেনু বদলায় (সেকশন ২৯)। প্রতিটি স্টাফ অ্যাকশন Audit Log-এ যায়। মডিউল-ভিত্তিক অ্যাডমিন পেজ প্রতিটি মডিউলের চতুর্থ ভাগে আছে; এখানে শুধু প্ল্যাটফর্ম-ব্যাপী পেজ।
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP434ADM01
Admin Home
/admin
Role অনুযায়ী Dashboard, মূল KPI, অপেক্ষমাণ কাজের সারি (Review, Payout, Report, Ticket), সিস্টেম অ্যালার্ট
Role-aware Widgets, Work Queues, Alerts
TP435ADM02
Users
/admin/users
সার্চ ও ফিল্টার (Role, Status, Country, Trust Level), Bulk action, Export
Table + Filter + Bulk Action + Export
TP436ADM03
User Detail
/admin/users/[id]
প্রোফাইল, Role ও Entitlement, ডিভাইস / সেশন, KYC স্টেটাস, Strike ইতিহাস, লেনদেনের সারাংশ, Suspend / Restore, Impersonation (কারণসহ, লগে রেকর্ড)
Tabs (Profile/Roles/Security/Activity), Action Menu
TP437ADM04
Roles & Permissions
/admin/iam/roles
Role তৈরি / সম্পাদনা / নিষ্ক্রিয়, Permission ম্যাপ (module:resource:action), Scope
Role List + Permission Matrix, Version Diff
TP438ADM05
Role Applications
/admin/iam/applications
আবেদনের সারি, যোগ্যতা যাচাই, ডকুমেন্ট, Approve / Reject ও কারণ
Queue Table + Filter + Bulk Action
TP439ADM06
Organizations & Teams
/admin/iam/organizations
প্রতিষ্ঠান, Store ও Company তালিকা, সদস্য ও Scoped Role
Table + Detail Panel
TP440ADM07
Access Review
/admin/iam/review
কার কী Access আছে, মেয়াদোত্তীর্ণ Elevated Access, প্রত্যয়ন বা Revoke
Certify/Revoke Table, Expiry Highlight
TP441ADM08
KYC Review
/admin/kyc
যাচাইয়ের সারি, ডকুমেন্ট, Provider-এর ফলাফল, Tier অনুমোদন / প্রত্যাখ্যান
Document Viewer + Checklist, Decision Buttons
TP442ADM09
Plans & Entitlements
/admin/plans
Free / Plus / Pro / Team প্ল্যান, Entitlement সীমা, মূল্য, Trial ও Coupon
Plan Matrix, Inline Edit
TP443ADM10
Ledger & Reconciliation
/admin/finance/ledger
Double-entry Ledger ভিউ, Daily Reconciliation, অমিল (Break) তালিকা, Source-of-funds Chain
Ledger Table, Break Highlight, Drill-down
TP444ADM11
Payout Approvals
/admin/finance/payouts
সারি, Risk Score, Threshold অনুযায়ী দ্বি-অনুমোদন (Maker-Checker), Hold / Release
Queue + Risk Badge, দ্বি-অনুমোদন
TP445ADM12
Fee Rules
/admin/finance/fees
Module × Category × Level × Plan × Country নিয়ম, কার্যকর তারিখ, সংস্করণ
Rule Table, Effective Date, Version Diff
TP446ADM13
Refunds & Disputes
/admin/finance/disputes
সব মডিউলের বিরোধ, Escrow অবস্থা, Evidence, সিদ্ধান্ত, SLA
Case Table, Evidence Panel, SLA Timer
TP447ADM14
Credits & Reward Budget
/admin/finance/credits
Promotional Credit ইস্যু, Reward Budget Cap, ব্যবহার ও মেয়াদ
Budget Meter, Issue Form, Usage Table
TP448ADM15
Tax & Invoices
/admin/finance/tax
VAT / GST নিয়ম, Tax Form, ইনভয়েস, রিপোর্ট
Rule Table, Invoice List, Export
TP449ADM16
Support Desk
/admin/support
টিকিট সারি, SLA টাইমার, ম্যাক্রো, অ্যাসাইন, Escalation
Inbox Layout, SLA Timer, Macros
TP450ADM17
Trust & Safety
/admin/safety
সব মডিউলের রিপোর্ট একসাথে, Auto-moderation নিয়ম, Child Safety, Spam / Scam সংকেত, Transparency Report
Unified Queue, Severity Filter, Bulk Action
TP451ADM18
Appeals
/admin/appeals
আপিলের সারি, মূল সিদ্ধান্ত, নতুন সিদ্ধান্ত (ভিন্ন Reviewer)
Queue Table + Filter + Bulk Action; মূল সিদ্ধান্ত পাশে
TP452ADM19
DMCA & IP
/admin/legal/dmca
Takedown নোটিশ, Counter-notice, Repeat-infringer তালিকা
Notice Queue, Timeline, Templates
TP453ADM20
CMS
/admin/cms
Banner, Announcement, Static Page, Help Article, সংস্করণ ও প্রকাশের সময়সূচি
Editor + Preview, Schedule, Version
TP454ADM21
Notifications & Campaigns
/admin/notifications
Template, Lifecycle Email / Push, দর্শক, সময়সূচি, ফলাফল
Template Editor, Audience Builder, Schedule
TP455ADM22
Referral & Affiliate Control
/admin/growth
রেফারেল রিওয়ার্ড নিয়ম, Affiliate আবেদন, কমিশন, Self-referral ও Fraud চেক, Payable
Rule Form, Application Queue, Fraud Flags
TP456ADM23
KPI & Gamification
/admin/kpi
KPI সংজ্ঞা ও টার্গেট, Level / Badge / Streak নিয়ম, Leaderboard, Budget Cap
Rule Table, Preview Impact, Budget Cap
TP457ADM24
Config & Feature Flags
/admin/config
Environment অনুযায়ী Config, Feature Flag (Rollout %), Kill switch, পরিবর্তনের ইতিহাস
Key-Value Table, Env Tabs, Rollout Slider, Change Log
TP458ADM25
Module Manager
/admin/modules
মডিউল চালু / বন্ধ, Manifest, Version, নির্ভরতা (সেকশন ২৫)
Module Cards, Toggle + Dependency Warning
TP459ADM26
Localization
/admin/i18n
ভাষা তালিকা, অনুবাদ কী, অনুপস্থিত অনুবাদ, মুদ্রা ও টাইমজোন
Key Table, Missing Filter, Inline Edit
TP460ADM27
Search & Discovery
/admin/search
Synonyms, Pinned ফলাফল, নিষিদ্ধ শব্দ, Index অবস্থা
Synonym Table, Pin Rules, Test Search
TP461ADM28
Analytics & Experiments
/admin/analytics
MRR, GMV, Churn, Take Rate, Cohort, A/B Test ফলাফল
Dashboard Cards, Cohort Chart, A/B Result Table
TP462ADM29
Audit Logs
/admin/audit
অপরিবর্তনীয় লগ, ফিল্টার (স্টাফ / অ্যাকশন / সময়), Export
Immutable Table, Filter, Export
TP463ADM30
Privacy & Data Requests
/admin/privacy
Export / Delete অনুরোধের সারি, Legal Hold, Retention নীতি, Consent রেকর্ড
Request Queue, Deadline Badge, Legal Hold Flag
TP464ADM31
System Health
/admin/system
Service অবস্থা, Queue, Error হার, Incident, Status Page আপডেট
Status Grid, Alert List, Incident Timeline
TP465ADM32
Developer Platform
/admin/developers
API key ও OAuth App, Rate limit, Webhook ব্যর্থতা, অ্যাপ পর্যালোচনা
App Table, Rate Limit Chart, Webhook Failures
TP466ADM33
Staff & Security
/admin/staff
স্টাফ তালিকা, Role, MFA অবস্থা, Time-bound Elevated Access অনুরোধ
Staff Table, MFA Badge, Access Request Queue


৩৭. Implementation Specification & Acceptance Gates (v4.2)
৩৭.০ Scope ও status convention
এই সংযোজনটি §৩–৩৬-এর lean-stack সিদ্ধান্তকে বদলায় না; implementation contract, acceptance criteria ও release gate স্পষ্ট করে। DECIDED = baseline বেছে নেওয়া হয়েছে; CONDITIONAL = কেবল প্রমাণ/ADR-এর পরে; TBD/OPEN = owner, evidence ও approval না আসা পর্যন্ত production decision নয়। কোনো ড্রাফটের সংখ্যা, উদাহরণ config বা market/law name-কে অনুমোদিত target/আইনি সিদ্ধান্ত ধরা যাবে না। Phase 0/1-এর বাইরে থাকা HRMS, LMS, Ads scale, warehouse, Redis, OpenSearch, Temporal, Go/Python ইত্যাদি এই সংযোজনের কারণে MVP-তে ঢুকবে না।
৩৭.১ যাচাইকৃত technology pin ও upgrade policy
তারিখ-সীমা: version evidence 09 Dec 2026-এ যাচাই করা; provisioning/release freeze-এর দিন upstream/provider status আবার পরীক্ষা করতে হবে।
• Web framework — Next.js 16.5.1 exact pin, pnpm-lock.yaml-এ patch pin; অফিসিয়াল npm package page-এ 09 Dec 2026-এ 16.5.1 বর্তমান stable ছিল এবং Next.js support policy-তে 16.x Active LTS। Canary/RC production-এ নয়। Next.js-এর 15 Dec 2026 security release তখনো upcoming ছিল; সেই patch প্রকাশিত হলে প্রভাবিত production code-কে patched 16.5.x-এ test+upgrade না করে production sign-off নয়। “16.5.1” স্থায়ী latest দাবি নয়।
• Database — Cloud SQL-এর explicit major PostgreSQL 18। Google Cloud-এর version table (03 Dec 2026) PostgreSQL 18.6-কে default/current supported entry হিসেবে দেখায়; Cloud SQL minor/maintenance patch নিজে আপডেট করতে পারে, তাই major 18 pin করুন, সক্রিয় minor instance inventory/deploy record-এ capture করুন এবং maintenance policy যাচাই করুন। Upstream PostgreSQL 19 19 Nov 2026-এ GA হলেও ঐ Cloud SQL support list-এ 19 ছিল না; তাই Cloud SQL target-এ PostgreSQL 19 নির্বাচন/প্রতিশ্রুতি নয়। Provider support যোগ হলে আলাদা compatibility, extension, migration, backup-restore ও load-test ADR ছাড়া major বদল নয়।
• ORM — Prisma + Prisma Migrate একমাত্র selected migration path; generated SQL review হবে। TypeORM/Atlas parallel path নয়। Prisma/React/NestJS/Node/pnpm-এর exact compatible patches repository bootstrap-এ official compatibility check করে lockfile-এ pin হবে; এই নথিতে অযাচাইকৃত patch বানানো হচ্ছে না। Container base image digest-এ pin, security patch policy ও rollback test CI-তে।
• Conditional-only — Redis/Memorystore, Pub/Sub broker (outbox first), OpenSearch, ClickHouse, Temporal, pgvector, Go/Python service, separate worker pool, mobile runtime—প্রতিটির আগে feature trigger + measured evidence + owner + budget/security/privacy review + ADR + acceptance test। কোনো interface/Port লেখা থাকলেই vendor deployment নয়।
Official evidence: Next.js package https://www.npmjs.com/package/next ; LTS https://nextjs.org/support-policy ; scheduled security release https://nextjs.org/blog/upcoming-nextjs-security-release-december-2026 ; Cloud SQL versions https://docs.cloud.google.com/sql/docs/postgres/db-versions ; PostgreSQL 19 announcement https://www.postgresql.org/about/news/postgresql-19-released-3449/ ।
৩৭.২ Database ERD, schema ownership, migration ও seed order
§১৬.৩–১৬.১৫-এর type, entity ও index rules baseline; §১৬.৫–১৬.১১ table catalog canonical logical schema। Migration-ready DDL-এ প্রতিটি table-এর column, PostgreSQL type, nullability, default, PK/FK, UNIQUE/CHECK, index, owner, retention/data class ও query pattern থাকতে হবে। এই তথ্য ছাড়া migration merge নয়। PK/unique business rule শুধু app pre-check নয়, database constraint-এ enforce হবে। Cross-module/shard FK নয়; একই owner schema ও একই shard-এর সত্যিকারের child relation-এ FK। Financial/audit/history row soft-delete করে “মুছবেন” না; source-of-truth row immutable, correction compensating event/entry।
Text ERD (1:N unless stated): identity.users → profiles (1:1), user_emails/devices/preferences (1:N); organizations ↔ users through organization_members (N:N), scoped grants through role_assignments; social.posts → post_media/comments/reactions (1:N); conversations → members/messages (1:N, conversation-scoped); commerce.checkout_sessions → orders → order_items/payment_intents → payment_attempts/refunds; wallet.accounts → ledger_entries and ledger_transactions → ledger_entries; blog.posts → post_versions; validated earnings snapshots → wallet ledger through reference ID; platform.outbox_events → consumer inbox_dedup. Cross-schema link is an owner-defined ID/API/event contract, not an FK or direct JOIN. Provider callback keys and financial source IDs are unique/idempotent.
Module ownership: identity = users/profiles/auth mapping/devices/preferences/organizations/membership/roles; private_data = KYC documents and restricted PII; social = posts/graph/chat; quiz = quizzes/versions/attempts/answers; forum = categories/threads/votes/reputation; commerce = catalog/cart/checkout/orders/inventory/payment intents/refunds; wallet = accounts/ledger/payout/reconciliation; billing = plans/subscriptions/invoices/fees/tax profiles; jobs = companies/jobs/applications/contracts; stock_media = assets/licenses/purchases/royalties; blog = publications/posts/reading-earning snapshots; ads = campaigns/placements/budget reservations/billing attribution; support = tickets; trust_safety = reports/cases/appeals; platform = outbox/inbox/idempotency/audit/notifications/config/module registry. Analytics/search/feed/counters are projections, never financial authority. A module owns its migrations and repository; no other module writes its tables.
Migration order: (A) create only required schemas/roles/grants and migration ledger; do not install optional extensions pre-approval; (B) identity principal/profile/email/device and private-data boundary; (C) org membership, permission catalog and role assignments; (D) platform idempotency/outbox/inbox/audit/notification foundation; (E) in-scope domain schemas in roadmap order; (F) wallet accounts/ledger posting controls, billing and finance constraints before any money flow; (G) indexes/partitions only from query/retention evidence; (H) backfills with checkpoints, validation/reconciliation, then cutover. Each release follows expand → backfill → validate → switch → later contract; production rollback is app rollback/forward-fix, not destructive down-migration.
Seed order: permission codes → global roles/role-permission mapping → system ledger accounts/currency definitions (finance owner approves) → feature flags/module registry → reference taxonomies → non-production fixtures. Seeds are versioned, idempotent upserts with owner/reason; no production demo users, guessed fee/rate/tax seed, credential, payment provider or secret. Secrets live only in Secret Manager. Keep indexes query-driven: unique keys + FK lookup + approved hot-path composite/partial indexes; add GIN/trigram/partition after EXPLAIN and workload evidence.
Additional required webhook/reconciliation records: platform.webhook_inbox(provider_code TEXT, provider_event_id TEXT, received_at TIMESTAMPTZ, payload_hash BYTEA, signature_verified_at TIMESTAMPTZ NULL, state TEXT, attempt_count INT, next_attempt_at TIMESTAMPTZ NULL, processed_at TIMESTAMPTZ NULL; UNIQUE(provider_code,provider_event_id)); index state/next_attempt_at for pending processing. wallet.reconciliation_runs(id UUID PK, provider_code TEXT, statement_ref TEXT, currency_code CHAR(3), period_start/end TIMESTAMPTZ, status TEXT, started_at/completed_at TIMESTAMPTZ); wallet.reconciliation_items(run_id UUID, external_ref TEXT, internal_ref UUID NULL, expected_minor BIGINT NULL, observed_minor BIGINT NULL, currency_code CHAR(3), category TEXT, status TEXT, resolution_ref UUID NULL; PK(run_id,external_ref)). Store only required/redacted callback data or payload hash; retention and raw-body access need privacy/security approval.
৩৭.৩ API, event ও webhook contracts
Contract source = packages/contracts/openapi + packages/contracts/events; OpenAPI generates the TypeScript client. Every endpoint declares method/path, authn, authz permission/scope, request/response JSON Schema, validation, status/error codes, idempotency, pagination, side effects, event producer/consumer, PII class and owner. Success: {"data":<resource-or-list>,"meta":{"nextCursor":<opaque-or-null>}}. Error (existing §১৮ shape): {"code":"ORDER_STATE_CONFLICT","message":"...","details":{},"traceId":"..."}. Error codes are stable machine names; never reveal whether an account/email exists. 400 validation, 401 unauthenticated, 403 forbidden, 404 absent/not visible, 409 state/idempotency conflict, 429 rate-limited, 5xx transient/unavailable; OpenAPI documents exact endpoint behavior.
Core contract examples:
• POST /api/v1/social/posts — bearer identity token; `social:post:create`; request {"body":{"text":"string","mediaIds":["UUID"],"visibility":"public|followers|private"}} + Idempotency-Key. Response 201 {"data":{"id":"UUID","authorId":"UUID","status":"draft|pending_review|published","createdAt":"RFC3339","version":1},"meta":{}}. Server derives author from verified identity; client cannot set owner, moderation status or ledger field.
• GET /api/v1/social/feed?cursor=<opaque>&limit=<contract-bounded> — authz filters visibility/block/mute before ranking; response {"data":[{"postId":"UUID","authorId":"UUID","publishedAt":"RFC3339","rankReason":"enum-or-null"}],"meta":{"nextCursor":"opaque-or-null"}}. Cursor is opaque, scoped to user/filter/version; stale cursor returns documented restart behavior.
• POST /api/v1/commerce/checkouts — request {"storeId":"UUID","currency":"ISO-4217","items":[{"variantId":"UUID","quantity":"positive-integer"}],"shippingAddressRef":"UUID-or-null"} + Idempotency-Key. Response returns checkoutSessionId, server-priced order summary, currency, totalMinor and paymentIntent state; client-supplied price/tax/total is ignored. Provider redirect/token fields are adapter-specific and do not store PAN/CVV.
• POST /api/v1/wallet/payouts — only after market/provider/KYC eligibility is approved; request {"accountId":"UUID","amountMinor":"positive-integer","currency":"ISO-4217","destinationRef":"verified-token-reference"} + Idempotency-Key + step-up. Response state requested/review; no promise of payout timing. Finance approval and maker-checker are server-side.
• GET /api/v1/commerce/orders/{id} — response includes order state, item snapshots, totals/currency, payment/refund/dispute status and timestamps; access is buyer or scoped store staff. State transition endpoints use explicit command, expectedVersion and idempotency.
Shared rules: verify token issuer/audience/expiry; derive actor/tenant from server context; validate scope on every object; normalized input, body-size cap, allowlisted sort/filter, cursor pagination, CSRF protection if cookie-auth, rate limiting, trace/correlation ID. Idempotency key scope = actor + operation/resource; persist request hash and terminal response/reference; same key/different hash → 409; same request retry → same outcome. External provider call never occurs inside a DB transaction. Breaking contract gets a new /vN; deprecation has owner, migration note and usage telemetry.
Events use a versioned CloudEvents-compatible envelope: specversion, id, source, type (entity.verb), subject, time, datacontenttype, dataschema/schemaVersion, data; ID unique and consumer-safe. Business row + outbox row commit in one PostgreSQL transaction. Example flows: social.post.published (social → feed/search projections, notification); commerce.order.paid (commerce/payment adapter → fulfillment, wallet settlement, notification); wallet.ledger.posted (wallet → balance/statement projections); identity.user.status_changed (identity → modules/revocation); trust_safety.case.decided (trust_safety → owner module/notification). Each event lists owner, schema version, producer, consumer, PII class, replay rule and deprecation policy. Event payload carries IDs and minimum fields, not email/phone, tokens or raw financial credentials.
Delivery is at-least-once: consumer inbox_dedup(consumer_name,event_id) + idempotent handler; ack only after durable state. Use bounded exponential backoff with jitter; attempt/age caps and alert thresholds are config decisions with owner/SLO evidence, not guessed here. On poison event, preserve sanitized error, route to DLQ only if Pub/Sub is enabled, alert, inspect, then audited redrive; never silently drop. Pub/Sub is not required for the first outbox consumer.
Incoming payment/provider webhook: POST /api/v1/webhooks/{providerCode}; verify signature using provider’s current official algorithm against raw bytes before parsing; validate timestamp/replay rules; unique provider_code+provider_event_id; persist durable inbox and status history before 2xx; duplicate event returns idempotent acknowledgement; out-of-order event reconciles against current provider/object state rather than regressing terminal state. No business settlement before verified event + internal state validation. Provider choice, signature format and retention remain TBD until provider selected.
Outgoing customer webhooks are Developer Platform/later, not MVP: endpoint secret shown once and stored encrypted/managed; signed timestamp + raw-body HMAC, constant-time verification on receiver guidance, event ID for dedupe, endpoint ownership/consent, retry schedule configurable, pause/delete controls, sanitized delivery attempt history and replay audit. No webhook secret or full sensitive response in logs.
৩৭.৪ Page ID ও UI-state coverage
§৩৬-এর বিদ্যমান TP001–TP466 IDs অপরিবর্তনীয়; পুরোনো ID পুনর্ব্যবহার/renumber নয়। নতুন page ID append-only। সেশন/ডিভাইস স্ক্রিন এবং organization/HRMS/LMS/developer/admin workflow-গুলো নতুন surface; HRMS, LMS ও Developer Platform phase/product approval ছাড়া scaffold বা MVP scope নয়।
নতুন page catalog rows:
TP467AUTH18 | Active Sessions & Devices | /settings/security/sessions | provider capability সমর্থন করলে সক্রিয় session/device metadata, last seen, revoke; পূর্ণ session visibility সমর্থিত না হলে তা স্পষ্ট label।
TP468AUTH19 | Device Detail / Revoke | /settings/security/sessions/[deviceId] | device/session তথ্য, sign-in history, step-up, revoke-one/revoke-all; precise location ডিফল্টে নয়।
TP469ORG01 | Organization Overview | /org/[orgSlug] | org status, teams, pending approvals, scoped role navigation।
TP470ORG02 | People & Teams | /org/[orgSlug]/people | সদস্য/employee directory, status, team/manager, scope-filtered access।
TP471ORG03 | Invite & Membership | /org/[orgSlug]/people/invite | invitee, minimum role/scope, expiry policy (approved config), review, pending/accepted/expired/revoked state।
TP472HRMS01 | Employee Record | /org/[orgSlug]/hr/people/[employeeId] | minimum HR profile, manager/team/employment status; highly restricted fields, audit and retention।
TP473HRMS02 | HR Workflow Inbox | /org/[orgSlug]/hr/workflows | joiner/mover/leaver and leave/request approvals; status, approver, evidence, audit।
TP474LMS01 | Learning Catalog | /learn | published courses, accessibility/language, filters, enrollment state।
TP475LMS02 | Course Detail | /learn/courses/[slug] | version, outcomes, lessons, access/price only if approved, enrollment CTA।
TP476LMS03 | Course Player & Progress | /learn/courses/[courseId]/learn | lesson, save/resume, progress, offline/error state।
TP477LMS04 | Assessment | /learn/assessments/[assessmentId] | versioned questions, attempts, server-side result, retry/appeal rules।
TP478LMS05 | Certificate Detail | /learn/certificates/[certificateId] | issuer, course version, issue/revoke status, verification/download।
TP479LMS06 | Instructor Course Studio | /learn/studio/courses | draft/version/review/publish, enrollment and earnings only if approved।
TP480DEV01 | Developer Apps | /developers/apps | OAuth/app registrations, scopes, ownership, revoke; later phase।
TP481DEV02 | Webhook Endpoints | /developers/webhooks | endpoint, event selection, secret rotate, pause/delete, test event; later phase।
TP482DEV03 | Webhook Delivery History | /developers/webhooks/[endpointId]/deliveries | attempt status, redacted response, replay with audit; later phase।
TP483ADM34 | Launch Readiness & Compliance | /admin/launch-readiness | Bangladesh/market matrix, owner, evidence URL, status, reviewer/sign-off, change history; staff-only + MFA।
Common state set is expanded in §৩৬.০. Page-family acceptance: auth = field errors, enumeration-safe response, throttled, expired session, MFA/recovery/locked; feed/search = first load, no results vs no access, stale cursor, offline/partial failure, retry; money = price/state conflict, pending provider, duplicate submission, delayed callback, success receipt, refund/dispute/chargeback/failed payout; media/UGC = upload progress, quarantined, rejected, edit/resubmit, deleted/restricted; admin/moderation = role denied, stale version, dual approval pending, appeal submitted/decided. Loading/empty/error/403/404 alone যথেষ্ট নয়। Shared state components and E2E/visual/accessibility tests map each page family to these states; keyboard, screen reader, focus, responsive and reduced-motion checks apply.
৩৭.৫ Bangladesh launch compliance matrix — OPEN, legal conclusion নয়
এই matrix Bangladesh-কে সম্ভাব্য launch market ধরে কাজের তালিকা; কোনো নির্দিষ্ট আইন প্রযোজ্য, registration লাগবে/লাগবে না, বা product compliant—এমন legal opinion নয়। প্রতিটি row-এর status OPEN যতক্ষণ না Bangladesh-qualified counsel এবং domain owner বর্তমান official text/guidance, effective date, applicability analysis ও written approval যোগ করেন। Counsel-ই প্রযোজ্য authority/source শনাক্ত করবেন।
• Entity / marketplace model: platform operator, merchant of record, seller/creator/contractor relationship, local entity/registration এবং cross-border control; owner: Legal + Finance; gate: entity diagram + current official source + written counsel opinion।
• Payments, stored value, wallet, payout, FX: cash-in/out, credits, escrow, marketplace settlement, merchant acquiring, local rails, cross-border flow ও provider eligibility কীভাবে শ্রেণিবদ্ধ হবে; owner: Legal/Compliance + Finance; gate: provider-এর লিখিত BD onboarding/settlement coverage, fees/terms, license/regulatory analysis। Sign-off না হওয়া পর্যন্ত real-money wallet/top-up/payout/escrow disabled; non-cash credit আলাদা review।
• AML/KYC/KYB/sanctions: কোন seller/employer/payout tier-এ পরিচয় যাচাই, screening, transaction monitoring, record retention/escalation দরকার; owner: Compliance + Legal; gate: approved policy, provider data flow/retention, staff access and audit। কোনো KYC vendor বা threshold এখানে অনুমোদিত নয়।
• Tax, invoice, withholding, accounting: platform fee, subscription, digital goods, ads, creator/seller payout, cross-border settlement, invoice/record treatment; owner: Bangladesh tax adviser + Finance; gate: লিখিত product-by-product tax memo ও invoice samples; কোনো rate/threshold এখানে নির্ধারিত নয়।
• Consumer/e-commerce: seller disclosures, price/fee/tax display, delivery, cancellation, refund/return, complaint/dispute, pre-order/escrow; owner: Legal + Product/Ops; gate: counsel-reviewed terms and tested support/refund flow।
• Privacy, data protection, cookies, children, cross-border/residency: collection purpose, lawful basis/consent, user rights, retention/deletion/legal hold, processors/subprocessors, transfer/residency, children/guardian rules, breach duties; owner: Privacy counsel + Security; gate: data map, retention schedule, vendor DPAs, notice/consent copy, incident plan and written applicability matrix।
• UGC, IP, copyright, ads and moderation: notice/takedown/counter-notice, repeat-infringer handling, evidence preservation, ad labeling/advertiser identity, targeting/archives, sensitive categories, creator licensing; owner: Legal + Trust & Safety + Ads; gate: market-specific policy, appeal path and operational staffing. Do not claim DMCA/DSA or other foreign-law compliance unless counsel confirms scope.
• SMS/telecom/marketing: OTP sender/provider terms, marketing consent/unsubscribe, sender identity, delivery and suppression; owner: Legal + Growth/Ops; gate: provider delivery/registration requirements and tested consent records.
• Employment/HR data: employee vs contractor status, employee records, sensitive HR documents, payroll/benefits if considered; owner: Employment counsel + HR/Product; gate: separate approved scope and retention/access controls. Payroll is not part of MVP.
• Security, records, government requests: incident reporting/notice deadline, logs, lawful request verification, evidence retention and disclosure; owner: Legal + Security; gate: approved response playbook and contacts; no deadline invented here.
Required evidence fields for every row: jurisdiction/sub-product; current official source URL and clause; checked/effective date; factual applicability; decision; accountable owner; reviewer; approval date; next review trigger; customer-facing copy. Country launch is blocked for the relevant feature while a material row remains OPEN. Payment/payout, personalized ads and HR/LMS collection stay disabled until their specific legal/provider gates pass.
৩৭.৬ Authentication, session recovery ও device lifecycle
Identity Platform is credential/MFA authority; app DB stores provider_code+provider_subject mapping, profile, consent/security events and minimum device metadata—not password/MFA secret/refresh token. Bootstrap flow: verify signed token issuer/audience/expiry → map provider subject → idempotently create/update internal user → evaluate account/region status → issue application session only under the chosen, provider-documented model. Before coding, Security ADR must choose and test Identity Platform server-session-cookie vs supported client-token model, cookie flags/CSRF, refresh/revocation behavior and step-up policy; this document does not assume revocation is instant or that provider exposes a complete session list.
Device lifecycle: pending → active → revoked; expiry/remembered-device duration only after security/privacy approval. identity.devices stores opaque device reference, client type, last_seen, revoked_at and encrypted push token where needed; never store bearer/refresh token or unnecessary precise location. Revoke-one marks local device revoked, removes push token and invokes provider revoke if supported; revoke-all performs provider-supported global revocation and reauthentication. If provider lacks per-device sessions, label the screen “recognized devices/activity,” not “all active sessions.” Suspension/credential-change/security event invalidates app authorization according to tested provider token/session behavior and records audit event.
Recovery lifecycle: requested → proof pending → review/cooling-off (only if risk policy needs it) → completed/denied; no email/phone enumeration; all attempts rate-limited; notify verified old contact when safe; changing email/phone/MFA and payout destination requires re-verification/step-up. Cooldown, proof strength and retention are security/legal owner decisions, not guessed durations. Support cannot bypass MFA or impersonate without approved, time-bound, reasoned and audited workflow. Test duplicate, expired/used recovery token, lost MFA, provider outage, revoked device, session race and account suspension.
৩৭.৭ Permission evaluation, conflicts ও delegation
Decision is fail-closed and server-side. Order: (1) authenticated principal and active account; (2) resource exists and is not blocked/suspended; (3) tenant/resource scope matches; (4) active, non-expired grant and requested permission; (5) entitlement/limit; (6) policy predicates (ownership, KYC state, country, trust, workflow state); (7) step-up or dual approval for sensitive action. Any explicit deny, invalid scope, conflict or missing policy data wins over allow. Multiple grants may add permissions only inside their scopes; “highest role wins” is not a rule. Entitlement never grants a permission; permission never bypasses a limit/legal policy.
Delegation rules: grantor may delegate only permissions they are explicitly authorized to manage and within same/narrower organization/resource scope; cannot self-elevate, grant platform-staff/finance approval, alter another tenant, or extend beyond grantor’s own validity. Temporary elevation has reason, approver, start/expiry, review and revocation; staff break-glass is isolated, step-up protected and immutable-audited. Maker and checker must be different principals for payout/fee-rule or similarly high-impact action. Revoke/role change emits identity.access_changed; cached grants are invalidated or safely versioned. Tests cover owner vs staff, nested scope, explicit deny, conflicting roles, suspended user/resource, expired/delegated grant, cross-tenant IDOR, entitlement exhausted, step-up missing, maker=checker, concurrent role revoke and fail-closed policy outage.
৩৭.৮ Wallet, refund, chargeback ও reconciliation
Ledger invariants: each posted transaction has ≥2 positive BIGINT minor-unit entries in one currency; sum(debit)=sum(credit) per transaction/currency; account/currency match; idempotency_scope+key unique; posted_at immutable. A controlled wallet posting use case opens one DB transaction, locks affected account rows in deterministic order, validates state/available-funds rule and balanced total, inserts entries, changes transaction draft→posted and outbox event atomically. Only wallet service role may post; projection is rebuildable and never accepted as authority. Available funds cannot go below zero unless a separately approved receivable/overdraft account/policy exists; no implicit overdraft.
Refund: create a refund request against the original payment intent; validate currency and remaining refundable amount; persist provider idempotency key; provider call outside DB transaction; callback updates refund state idempotently. A successful partial/full refund creates linked compensating ledger entries for the refunded amount; never edits original payment/order/ledger rows. Chargeback/dispute is a separate case with evidence, deadline from provider, provisional hold/reserve and maker-checker decision. Win/release, loss/debit, fee and seller liability are linked adjustments under approved policy; no silent clawback. Same-currency only unless an explicit FX transaction records source/target currencies, rate source/time and paired ledger postings.
Payout lifecycle: requested → risk review → approved (two-person where required) → submitted → settled or failed/cancelled/reversed. A provider timeout is “unknown/pending,” not failure; query/reconcile before retrying; provider reference/idempotency prevents duplicate payout. Admin actions require reason, actor, second approver where policy says, source-of-funds chain and audit.
Reconciliation compares provider statement/settlement + internal payment attempts/refunds/payouts + wallet ledger/bank settlement; classify missing, duplicate, amount/currency mismatch, delayed, fee/FX difference. Each run/items is reproducible, idempotent, versioned and linked to evidence; auto-resolve only deterministic exact match; exception queue needs owner and signed resolution. Reconciliation frequency and break SLA are Finance/SRE decisions; not asserted here. Tests: concurrent posting, duplicate key/same vs different request, balanced/unbalanced posting, insufficient funds, partial/full refund cap, duplicate/out-of-order callback, timeout/unknown, chargeback win/loss, reversal immutability, multi-currency, FX rounding, payout retry, orphan settlement, reconciliation replay and ledger-projection rebuild.
৩৭.৯ Revenue attribution, distribution ও fraud adjustment
Financial source = wallet ledger; earning_snapshots are estimates only. Each eligible earning fact records immutable source_event_id/source_type/source_id, payee, currency, policy/rule version, accounting period, eligibility reason, validation status and calculation inputs. Attribution windows, event weighting/caps, membership-pool allocation, author/affiliate/ad share, quality/fraud thresholds, hold/release period, tax and payout eligibility remain OPEN product/finance/legal decisions; never infer values from examples in §২৭/§১৫.
Deterministic close: freeze rule version/effective time → dedupe source events → exclude invalid/self/duplicate/refunded events by documented rule → calculate eligible net revenue after approved refunds/fees/tax → allocate weights at minor-unit precision with deterministic residual handling → produce preview and count/amount reconciliation → finance approve → post balanced pending/available ledger transactions with idempotency key and source link. Re-run with same inputs/version yields identical output; changed rule creates new version and adjustment, not mutation. Fraud signal initially holds/reviews rather than auto-deleting earnings; reviewer records evidence/reason, creator can appeal, and approved correction posts linked reversal/adjustment plus notification. Tests: replay determinism, event dedupe, late event, refund before/after close, partial period/rule effective date, zero denominator, currency split, rounding residual, held/released/disputed payee, false-positive appeal, duplicate settlement and source-to-ledger reconciliation.
৩৭.১০ Organizations, HRMS ও workflow rules
Existing identity.organizations/organization_members are tenant boundary; all company/store/team queries include organization_id/store_id scope. Organization state: draft → active → suspended/closed; membership: invited → active → suspended/removed; invitation is single-use, hashed token, expiry, role/scope preview, accept/decline/revoke audit. Membership/role update, owner transfer, team move and offboarding produce versioned events; removing a member revokes app access and assigned sessions/keys per provider capability. Owner cannot delete the last active owner; ownership transfer requires step-up and explicit acceptance. Invitation expiry is config approved by owner, not hard-coded in this document.
HRMS is a separate conditional module, not part of current MVP. If approved, use hr-owned schema, minimal employee profile, effective-dated employment/team/manager records, workflow definitions/instances/tasks and document references to private storage; separate highly sensitive payroll/health/identity data with stricter grants. Joiner/mover/leaver/leave/request states must record requester, approver, expectedVersion, timestamps, reason and audit. No self-approval for privileged access, no deleting history, scope-limited HR roles, employee self-view/correction workflow, data minimization and market-specific retention. Payroll/benefits are excluded until employment/tax counsel signs. Tests cover invite replay/expiry, tenant isolation, role escalation, manager cycle, self-approval, termination access revoke, approval conflict, audit/history and export/delete/legal-hold policy.
৩৭.১১ LMS / Course / Enrollment / Assessment / Certificate / Earnings
LMS is not in the current module list; this is a conditional future bounded context, not a Phase 0/1 commitment. Product must approve audience, content rights, accessibility, instructor model, minors, certificate meaning, price/tax/payout and launch market before scaffold. If approved, learning schema owns courses, immutable course_versions, modules/lessons, enrollments, idempotent lesson_progress, assessments/assessment_versions, attempts/answers, certificates and review/audit records. Course lifecycle draft → review → published → archived; a published version is immutable, edits create a new version. Enrollment lifecycle active → completed/withdrawn/expired under a disclosed policy; progress is server-validated/idempotent and can resume from saved position; assessment answer keys remain server-only, scoring/retry rules versioned; certificate unique to learner+course_version, verifiable and revocable with reason/audit. If Quiz is reused, call Quiz public API/contract; do not duplicate its canonical attempts/answer keys or cross-schema JOIN.
Course/assessment/earned certificate API is tenant/learner scoped; completion event is emitted only after required versioned criteria pass; certificates are not financial proof. Optional instructor earnings or paid enrollment settles through existing wallet ledger with approved rule version, refunds/chargebacks and market-specific tax review—no separate balance. Tests cover version freeze, enrollment idempotency, progress replay, assessment tamper, retake, certificate duplicate/revoke/verify, deletion request, accessibility and refund/revenue reversal.
৩৭.১২ QA acceptance, security, migration, release ও rollback
Definition of Ready: named owner, scope/phase, wireframe + Page ID, full UI states, OpenAPI/event schemas, module/data owner, authz matrix, privacy/data class, success/error/failure behavior, tests, dashboards/alerts, migration/backfill, operational and rollback/runbook plan; country/provider/legal gate if money, ads, identity or regulated data involved.
CI acceptance: type/lint/build; unit/integration/contract/E2E; permission/IDOR tests; ledger invariants for any money path; migration lint + production-like rehearsal on representative anonymized data; dependency/secret/SAST/container scans; accessibility and visual state tests; failure/retry/idempotency tests; approved load target test (target must be signed before test). Coverage is risk-based; §২১ percentages are proposed team policy until engineering owner approves them, not a substitute for critical-path tests.
Release: PR review by domain owner → CI → dev → staging → expand migration/backfill/verify → feature flag OFF → approved canary/rollout → watch service-specific dashboard/error budget → owner sign-off → flag ON. No production money feature before Finance + Security + Legal/provider approvals. Rollback plan must say app/image rollback, flag kill switch, consumer pause/replay, DB compatibility and data repair; database rollback uses forward-compatible fix/compensating entries, never delete posted ledger/history. Release approvers: Product (scope/UX), domain Engineering (contract/data), Security (threat/access), SRE (restore/monitor/rollback), Finance (money), Legal/Privacy (market-specific). Any rejection/waiver has owner, reason, expiry/review and evidence.
৩৭.১৩ Per-service DR / RPO / RTO
No RPO, RTO, restore-time or data-loss target is approved in this document. Before production, each owner completes: service/data class, dependency, backup/replication method, restore point, target RPO/RTO, region/residency constraint, failover steps, validation query, comms, rollback path, drill date/result, approver. Targets come from business impact analysis and counsel-approved residency; no copy across region until allowed.
Service rows: Cloud SQL source-of-truth (DB/SRE owner: PITR + encrypted backup + regional HA; restore/consistency drill; RPO/RTO OPEN); GCS media/documents (Storage owner: object version/delete recovery, checksum and retention; cross-region only after legal/cost review; OPEN); Identity Platform + identity mapping (Security owner: provider config export/recovery, admin access and account-mapping restore; OPEN); GKE/Terraform/Artifact Registry (Platform owner: IaC rebuild, signed image/digest and secret restore; OPEN); outbox/Pub/Sub if enabled (Domain/SRE owner: replay from durable outbox, dedupe/DLQ runbook; OPEN); payments/wallet/provider callbacks (Finance/Wallet owner: ledger continuity, provider statement reconciliation, webhook replay/duplicate safety; OPEN); search/analytics/feed projections (Data owner: rebuild from PostgreSQL/outbox, no source-of-truth loss; OPEN); notification provider (Comms owner: queued/delivered/failed reconciliation and provider outage fallback; OPEN). A service is not “DR-ready” until restore/failover test evidence and named approver are attached.
৩৭.১৪ Capacity, load model ও FinOps
No launch traffic, peak RPS, registered/active users, read/write ratio, storage growth, egress, node count, Cloud SQL tier, monthly budget or unit-cost figure is approved. Capacity brief must collect launch cohort and growth scenario; burst/peak windows; per-route reads/writes; concurrency/hot keys; payload/media sizes; upload/download mix; retention/deletion; region and Dhaka RTT; third-party quotas; failover headroom. Evidence = k6 profile + production-like data distribution + quota/zone availability + observed CPU, memory, connection wait, I/O, latency and error budget.
Cost model (amounts TBD): regional GKE management + node VMs/disks/network + Cloud SQL compute/storage/backup/HA + GCS bytes/operations/egress + external LB + Cloudflare plan/egress + Identity Platform MAU/phone auth + email/SMS/push + Pub/Sub only if used + log/trace retention + support/third-party fees. Finance owns monthly ceiling/alert thresholds; Platform/SRE owns per-service estimate and budget labels; Product approves unit economics (cost per active user/order/download/notification). Cloud budget alerts are warning controls, not guaranteed spend caps. Re-price with official calculator at procurement date. HPA/node/DB caps and load targets are set only after the brief is approved; no value in §১৭.৪ is a capacity guarantee.
৩৭.১৫ Security & incident response
Classify public/internal/confidential/restricted data; map every field to purpose, access role, encryption, retention, export/delete and audit need. Secret access via Secret Manager/Workload Identity, least privilege, MFA for staff, short-lived access, code/dependency/container scan, input/output validation, upload quarantine, safe logging (no token/payment/identity document), tested backup and access review. Threat model covers account takeover, cross-tenant IDOR, privilege delegation, webhook replay, double spend, fraudulent payout, malicious upload, spam/scam, data exfiltration and admin compromise.
Incident playbook: declare owner/incident lead → classify impact without exposing secrets → contain (revoke credentials/session, disable affected feature/provider/flag, isolate workload) → preserve sanitized evidence and timeline → determine affected users/data/financial entries → restore/verify source of truth → counsel decides any regulator/user/provider notice and deadline → communicate through approved channel → reconcile financial impact → post-incident review, corrective owner and test. Contact tree, severity definitions and notification windows require Security/Legal approval; no deadline/response-time is invented. Run a tabletop before production and repeat on cadence set by risk owner; verify escalation, access revocation, backup restore and evidence handling.
৩৭.১৬ Analytics taxonomy, data quality ও metrics
Analytics is not ledger and not a reason to add ClickHouse in MVP. Event envelope from §৩৭.৩ includes event_id, event_name(entity.verb), schema_version, occurred_at UTC, received_at, module, source, actor_pseudonymous_id or anonymous_session_id where allowed, entity_id, consent/purpose flags, correlation_id and minimal properties. No email, phone, auth token, raw message, KYC, payment credentials or free-text PII in events. Identity joins are permissioned and purpose-limited.
Initial taxonomy candidates: identity.account_created; social.post_published; social.feed_item_viewed; quiz.attempt_submitted; commerce.checkout_started/order_paid/refund_completed; wallet.ledger_posted; notification.delivery_state_changed; trust_safety.report_decided; future learning.course_completed and ads.impression/click/conversion only after those features are approved. Each event registry row records producer, consumer, definition, property schema, PII class, retention, dedupe key, owner and version/deprecation plan. Metric dictionary records formula/denominator/time window/cohort, exclusions, source-of-truth, latency, owner and decision use (e.g., activation, retention, checkout conversion, refund/chargeback, creator net earnings, moderation appeal overturn rate); numeric target is separate approval.
Quality controls: schema validation and unknown-version quarantine; idempotent dedupe; late/out-of-order/clock-skew rules; null/range/enum checks; event volume vs source transaction reconciliation; sampled privacy review; dashboard for dropped/duplicate/late events; rebuild and data-quality incident runbook. Do not treat client impression/reading event alone as verified billable/earnable fact. Warehouse selection is conditional on measured PostgreSQL SLO/storage impact and privacy/cost review.
৩৭.১৭ Notification guarantees ও abuse controls
In-app notification is persisted with originating business transaction/outbox and is queryable after commit; external email/SMS/push is best-effort provider delivery, not exactly-once or guaranteed delivery. State model: queued → submitted/accepted → delivered (only if provider receipt exists) or failed/retrying/suppressed/expired; record provider reference and dedupe key. Do not label provider “accepted” as recipient “delivered.” Retries use bounded backoff/jitter and idempotency; policy caps/retention are owner decisions. Provider outage pauses/retries via outbox; no blocking checkout/ledger transaction.
Preferences are category/channel scoped; transactional/security vs marketing rules are separated and counsel-checked. Consent, unsubscribe, bounce/complaint suppression, quiet-hours/timezone, per-recipient and per-sender abuse limits, duplicate campaign protection and template approval are required. Sensitive account/security alerts follow approved security policy. User-controlled notification payload avoids private content on lock screen. Provider, delivery SLA, retry caps, quiet-hours exceptions and retention remain TBD until delivery tests and market review.
৩৭.১৮ Search relevance ও rebuild
v1 = PostgreSQL full-text projection from owner APIs/outbox; source rows remain PostgreSQL. Index only approved public/entitled documents; apply visibility, block, deletion, tenant and moderation filters before scoring/snippets. Search v1 ranking signals (text relevance, recency, quality) are versioned and explainable; exact weights, tie-breaks and query language defaults are Product decisions backed by labeled query set/quality review. No sensitive attributes or personalization without privacy approval. Search response exposes cursor and stable document ID; stale/missing projection has safe fallback.
Rebuild runbook: create versioned index/projection → checkpoint source/outbox position → backfill idempotently → replay newer events → compare counts/checksums and judged relevance set → shadow-query/latency/error comparison → controlled route/alias switch → monitor → rollback to previous index. OpenSearch only if PostgreSQL search SLO and relevance needs fail measured acceptance; require cost/security/backup/rebuild ADR. Search synonyms, boosts, pin/block rules are versioned/audited; no direct production SQL edits outside admin policy.
৩৭.১৯ Ads: attribution, billing, privacy ও fraud
MVP ads remain House Ads/Boost only as already phased; full auction/self-serve is later. Initial decision logic stays a NestJS module; no Go decision service or numeric latency target. Placement/cadence/frequency/floor/age/region/attribution windows in §৩২ sample are illustrative only; disabled by default, not approved values. No paid/personalized delivery until market/legal/privacy and Finance gates pass.
Serving flow: check feature/market/age/consent/plan/placement policy → eligible reviewed creative → reserve budget atomically in ads.budget_reservations with unique decision/idempotency key → return sponsored card with advertiser disclosure → record versioned eligible impression/click/conversion event → dedupe/validate → calculate billable amount only under approved viewability/attribution definition → reconcile spend/reservation/provider invoice → post charges/refunds/adjustments through wallet ledger. Candidate selection, auction score, cadence, viewability, click window, conversion priority, frequency cap, advertiser credit, tax and billing model are Product/Legal/Finance TBD. The ad event itself does not debit a wallet.
Privacy-safe default: contextual and minimal; personalization/retargeting, sensitive categories, children’s targeting and cross-site identifiers stay off until explicit applicable-market legal and consent review. User controls hide/report/“why shown” and preference history; all choices auditable. Fraud: dedupe event IDs, server/provider corroboration, velocity/quality review, evidence and appeal; model score cannot silently bill or auto-refund. Correct billing with linked reversal/credit note and immutable reason. Ad metrics are defined with denominator/source and not mixed with organic engagement. No DSA/other-law compliance claim before scope approval.
৩৭.২০ Moderation, decisions ও appeals
Report lifecycle: submitted → triaged → assigned → evidence review → action/no-action → closed; content/account action has policy version, reason code, scope, actor, timestamp, evidence reference and owner-module event. Action state is explicit (visible, limited, removed, restored, account restricted); no direct delete of evidence/audit. Automated classifier may prioritize/label, but high-impact/permanent enforcement, payout/fraud conclusions or legal takedown need policy-defined human review unless Legal approves another process.
Appeal lifecycle: submitted → eligibility check → independent reviewer assigned (not original decision maker where practicable) → evidence/response → upheld/reversed/modified → notify requester and owner module. Appeal time window, queue priority and child-safety escalation are policy/legal/ops decisions per market, not guessed. Evidence access is least-privilege, retention/legal hold follows matrix; staff actions are immutable-audited; reporter safety and anti-retaliation considered. Tests cover duplicate report, malicious report, reviewer conflict, appeal after account change, evidence access, restore/republication, missed notification, policy-version change and audit reconstruction.
৩৭.২১ Open decision register (owner + evidence + approval required)
• Bangladesh law/entity/payment/tax/privacy/consumer/content/age/telecom applicability — Owner: Bangladesh-qualified Legal + named Product/Finance/Privacy owner; evidence: current official text/provider term, applicability memo, effective date, customer copy; status OPEN until signed.
• Payment provider, merchant entity, settlement currency/rail, refunds, KYC/KYB, payout/FX — Owner: Finance + Legal/Compliance; evidence: written provider eligibility/terms, reconciliation test and counsel sign-off; status OPEN; money movement stays disabled.
• Next.js patch/security release and Cloud SQL PostgreSQL major/minor — Owner: Platform/Security; evidence: official sources in §৩৭.১, CI/staging compatibility, current provider inventory; Next.js 16.5.1/Cloud SQL major 18 verified as of 09 Dec 2026; recheck at release freeze.
• Application SLO, load profile, HPA/node/DB sizes, budget/cost/unit economics, each service RPO/RTO — Owners: Product + SRE/Platform + Finance; evidence: demand model, representative test, restore drill and current provider pricing; status OPEN; no numeric target approved.
• Identity session/revocation model and MFA/recovery policy — Owner: Security; evidence: Identity Platform current docs, provider behavior test, threat model and privacy review; status OPEN until ADR.
• Redis/OpenSearch/ClickHouse/Pub/Sub/Temporal/Go/Python/extra worker activation — Owner: relevant Engineering + SRE; evidence: measured bottleneck/feature, acceptance test, cost/security/privacy comparison and ADR; default status NOT REQUIRED.
• HRMS/LMS/API webhooks/full Ads — Owner: Product + Legal + affected domain owner; evidence: approved product brief, market/data/abuse review and roadmap gate; status CONDITIONAL/FUTURE, not MVP.
• Attribution weights/holds, ad cadence/frequency, fraud thresholds, notification retries/retention, moderation appeal windows — Owner: Product + Finance/Legal/Ops; evidence: experiment/policy/provider terms, appeals and audit test; status OPEN, no numeric defaults.
A decision is closed only with decision record, evidence link, owner, approver, date, affected sections and implementation/test ticket. Review this register at each production release and when country, provider, data flow, SLO or feature scope changes.
পরিবর্তন-লগ v4.2 (09 Dec 2026): সেকশন নম্বরিং/§১৬/§৩৬ ও আগের সংশোধন অপরিবর্তিত; §৩, §১৬, §১৭, §২২, §২৪ ও §৩৪-এ প্রযুক্তি-সিদ্ধান্ত Phase 0/1 বনাম later/conditional হিসেবে পুনর্গঠিত—GCP/Delhi GKE target বজায়, Next.js/NestJS/PostgreSQL, Cloud SQL/GCS/Cloudflare, managed Identity Platform, Pub/Sub-on-need, GCP managed observability; অপ্রয়োজনীয় Redis/OpenSearch/Temporal/ClickHouse/Kafka/Go/Python/Argo CD/Mobile পরে metric+ADR gate। v4.2-এ §৩৭ implementation contracts, launch-market compliance matrix, Page ID/state coverage এবং verified Next.js/PostgreSQL version policy যোগ/সম্পন্ন; দেশীয় আইনি সিদ্ধান্ত, payment/provider eligibility, quantitative SLO/RPO/RTO/cost/load values-এর named owner, evidence ও sign-off এখনো release gate—এখানে কোনো অনুমানকে অনুমোদিত তথ্য ধরা হয়নি।

Document Version 4.2 · Last updated: 09 Dec 2026। এটি একটি জীবন্ত ডকুমেন্ট; §৩৭-তে implementation specification যোগ করা হয়েছে।
