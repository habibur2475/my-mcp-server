<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১ | Preserved verbatim -->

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
