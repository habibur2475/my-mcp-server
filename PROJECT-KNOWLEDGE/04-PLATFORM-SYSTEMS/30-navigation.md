<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩০ | Preserved verbatim -->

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
