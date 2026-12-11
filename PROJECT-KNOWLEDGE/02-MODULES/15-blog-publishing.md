<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৫ | Preserved verbatim -->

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
