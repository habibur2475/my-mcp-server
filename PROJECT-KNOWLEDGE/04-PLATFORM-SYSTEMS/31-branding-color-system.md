<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩১ | Preserved verbatim -->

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
