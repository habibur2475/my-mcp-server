<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩২ | Preserved verbatim -->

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
