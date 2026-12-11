<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২ | Preserved verbatim -->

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
