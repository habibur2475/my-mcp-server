<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৪ | Preserved verbatim -->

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
