<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৬ | Preserved verbatim -->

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
