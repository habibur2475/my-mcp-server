<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩ | Preserved verbatim -->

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
