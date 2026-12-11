<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩৪ | Preserved verbatim -->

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
