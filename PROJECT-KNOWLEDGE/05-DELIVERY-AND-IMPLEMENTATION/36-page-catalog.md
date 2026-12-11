<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৩৬ | Preserved verbatim -->

৩৬. সকল সেকশন ও মডিউল অনুযায়ী পেজ ক্যাটালগ
প্রতিটি পেজের তালিকা, রুট, পেজের ভেতরে কী কী থাকবে এবং ডিজাইন কেমন হবে — গেস্ট/ভিজটর, লগইন করা ইউজার, ক্রিয়েটর/সেলার, প্লার্টফর্মের বিভিন্ন পদের কর্মকর্তা ও অ্যাডমিন ভাগে।
৩৬.০ কীভাবে পড়বেন
প্ল্যাটফর্ম-ব্যাপী পেজগুলো (পাবলিক (গেস্ট), অথেনটিকেশন, অনবোর্ডিং, সকল ফিড, প্রোফাইল, অ্যাকাউন্ট ড্যাশবোর্ড, Affiliate, Support ও প্লার্টফর্মের বিভিন্ন কর্মকর্তাদের পদ অনুযায়ী আইডি থাকবে ও এক্সেস+ড্যাশবোর্ড, সম্পূর্ণ প্ল্যাটফর্মে সুপার অ্যাডমিন কনসোলের পেজ ৩৬.১৫ ও ৩৬.১৬-এ। তারপর প্রতিটি মডিউল চার ভাগে: গেস্ট / পাবলিক, ইউজার, ক্রিয়েটর / সেলার / প্রোভাইডার (Role-gated) এবং অ্যাডমিন ও মডারেটর। প্রতিটি টেবিলের কলাম: প্রয়োজনীয়তা অনুযায়ী বা স্টেপ বাই স্টেপ যে সিরিয়াল অনুযায়ী পেজ তৈরি করলে সবচেয়ে বেশি ভালো হবে সেভাবে পেজের নাম্বার দিতে হবে · পেজ · রুট · যা থাকবে · ডিজাইন নির্দেশনা। 
অ্যাক্সেস
অর্থ
গেস্ট
লগইন ছাড়া দেখা যায়; SEO-র জন্য ইনডেক্সযোগ্য (meta, canonical, structured data)
ইউজার
লগইন লাগবে; noindex
Role
নির্দিষ্ট Role লাগবে (IAM, সেকশন ২৯); না থাকলে “আবেদন করুন” পেজে নিয়ে যাবে
স্টাফ
Moderator / Support / Finance / Admin; আলাদা Admin ডোমেইন, MFA বাধ্যতামূলক

সব পেজে কমন উপাদান:
বিষয়
নিয়ম
কাঠামো
TopBar + Tab Bar (মোবাইলে নিচে), Breadcrumb (গভীর পেজে), Footer (পাবলিক পেজে)
Common state coverage (minimum)
Idle/Loading (Skeleton), Empty/No-results, Stale/Refreshing, Field validation, Saving/Queued/Processing, Success/Receipt, Retryable/terminal Error, Offline/Partial failure, Session expired/Step-up/401, Forbidden/403, Not found/404, Conflict/409, Rate limited/429, Unavailable/503, Locked/Suspended, Expired/Cancelled/Refunded, Quarantined upload; page-family coverage is specified in §৩৭.৪
সার্বজনীন
Language / Theme সুইচ, Offline banner, Consent banner (গেস্ট), Report বাটন (কনটেন্টে)
অ্যাক্সেসিবিলিটি
Focus ring, Keyboard নেভিগেশন, ৪৪px+ ট্যাপ টার্গেট, Alt text
নিরাপত্তা
সংবেদনশীল অ্যাকশনে Step-up (আবার MFA), CSRF সুরক্ষা, পেজ-স্তরে Permission check
কমন ডিজাইন নিয়ম
(১) উপরে TopBar + Tab Bar, (২) প্রথম ভিউপোর্টে মূল কনটেন্ট, (৩) Skeleton → Content, (৪) Empty/Error State, (৫) একটাই প্রাইমারি CTA, (৬) ৪৪px+ ট্যাপ টার্গেট, (৭) কিবোর্ড নেভিগেশন ও Focus Ring, (৮) সকল ড্যাশবোর্ডে লেফ্ট সাইডবার কোলেপসেবল হবে তখন শুধু আইকন শো করবে ও মাউস হোবর করলে সাইডবার খুলে যাবে।

৩৬.১ পাবলিক / গেস্ট পেজ (প্ল্যাটফর্ম-ব্যাপী)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP001PUB01
Landing
/
Hero + Sign Up CTA, ৮ মডিউলের Showcase গ্রিড, Trending কনটেন্ট, আয়ের সুযোগ (Creator / Seller), Social proof, FAQ, Footer, মডিউল Showcase
বড় Typography, মডিউল আইকন গ্রিড, দ্রুত লোড
TP002PUB02
Explore
/explore
মডিউল অনুযায়ী Featured কনটেন্ট (Quiz, Blog, Shop, Jobs, Stock), ক্যাটাগরি চিপস, লগইনের আহ্বান
মডিউল কার্ড গ্রিড, Trending Rails, Lazy-load
TP003PUB03
About
/about
মিশন, টিম, মূল্যবোধ, যোগাযোগ লিংক
Story Section, Team Grid, কম টেক্সট
TP004PUB04
Plans / Pricing
/pricing
Free / Plus / Pro / Team তুলনা টেবিল, Annual toggle, FAQ, CTA
Compare Table, Annual Toggle, Highlighted Plan, FAQ
TP005PUB05
Programs
/programs
Creator, Seller, Affiliate, Instructor প্রোগ্রামের ব্যাখ্যা, যোগ্যতা, আয়ের মডেল, আবেদনের CTA
Program Cards, Eligibility Checklist, Apply CTA
TP006PUB06
Global Search
/search
সার্চ বার, ট্যাব (সব / People / Posts / Quiz / Products / Jobs / Stock / Tools), ফিল্টার, Recent + Trending, Tabs (All/People/Posts/Products/Jobs/Stock Assets/Tools)
Recent + Trending, Highlight Match
TP007PUB07
Help Center
/help
সার্চ, ক্যাটাগরি, জনপ্রিয় প্রশ্ন, Contact বাটন
বড় Search Bar, Category Cards, সার্চযোগ্য FAQ
TP008PUB08
Help Article
/help/[slug]
শিরোনাম, ধাপ, স্ক্রিনশট, “সহায়ক ছিল?” ভোট, সম্পর্কিত লেখা
Readable Column, TOC, Helpful? Vote, Related
TP009PUB09
Contact / Support
/contact
ফর্ম (বিষয়, বার্তা, ফাইল), Captcha, উত্তরের সময়, বিকল্প চ্যানেল
সংক্ষিপ্ত ফর্ম, Category Select, Success Confirmation
TP010PUB10
Terms of Service
/legal/terms
সংস্করণ ও কার্যকর তারিখ, সূচি, সংস্করণ ইতিহাস
Readable Column, Sticky TOC, Version Badge
TP011PUB11
Privacy Policy
/legal/privacy
কী ডেটা, কেন, কতদিন, অধিকার (Export / Delete), যোগাযোগ
Readable Column, Sticky TOC, Version Badge
TP012PUB12
Cookie Policy ও Preferences
/legal/cookies
ধরন অনুযায়ী টগল, সম্মতির তারিখ
Category Toggle Panel, Accept All ও Save সমান গুরুত্বে
TP013PUB13
Community Guidelines
/legal/community
অনুমোদিত / নিষিদ্ধ আচরণ, উদাহরণ, শাস্তির ধাপ, Appeal প্রক্রিয়া
নিয়ম Cards, প্রতিটিতে উদাহরণ
TP014PUB14
Copyright / DMCA
/legal/dmca
Takedown ফর্ম, Counter-notice, Repeat-infringer নীতি
ধাপ-ভিত্তিক ফর্ম, Legal Notice স্পষ্ট
TP015PUB15
Referral Landing
/invite/[code]
আমন্ত্রণকারীর নাম, রিওয়ার্ডের ব্যাখ্যা, Sign Up CTA
Inviter Card, একটাই Sign Up CTA, Reward Preview
TP016PUB16
Status Page
/status
সার্ভিস-ভিত্তিক অবস্থা, চলমান ঘটনা, ইতিহাস, Subscribe
Service List + Status Dot, Incident Timeline, Uptime Bar
TP017PUB17
Sitemap / Robots
/sitemap.xml, /robots.txt
মডিউল-ভিত্তিক sitemap, ইনডেক্সিং নিয়ম
Plain XML/Text, UI নেই

৩৬.২ অথেনটিকেশন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP018AUTH01
Login
/login
Email / Phone + Password, Passkey বাটন, Social login (Google, Apple ইত্যাদি), “পাসওয়ার্ড ভুলে গেছেন?”, Register লিংক, Show password, Inline validation, Captcha (সন্দেহজনক হলে), সাধারণ ত্রুটি বার্তা (enumeration ঠেকাতে), OTP
কেন্দ্রীভূত কার্ড, Inline Validation, Show Password
TP019AUTH02
Register
/register
Email বা Phone, First name, Last name, Gender, Date of Birth, Country, Password + শক্তি মিটার, Terms / Privacy সম্মতি, বয়স নিশ্চিতকরণ, Referral code (ঐচ্ছিক), Social sign-up, Captcha
কেন্দ্রীভূত কার্ড, Inline Validation, Show Password; Password Strength Meter
TP020AUTH03
Social Callback
/auth/callback/[provider]
লোডিং, প্রথমবার হলে প্রোফাইল সম্পূর্ণ করার ধাপ, ব্যর্থতায় কারণ + পুনরায় চেষ্টা
Full-screen Loader, ব্যর্থ হলে Retry
TP021AUTH04
Email Verification
/verify-email
“ইমেইল পাঠানো হয়েছে” বার্তা, Resend (কুলডাউন টাইমার), ইমেইল বদলের লিংক
Code Input, Resend Timer, Success State
TP022AUTH05
Phone / OTP
/verify-otp
৬-ঘর কোড ইনপুট, টাইমার, Resend, ভুল চেষ্টার সীমা
৬-ঘর OTP Input, Auto-advance, Resend Countdown
TP023AUTH06
Forgot Password
/forgot-password
Email / Phone ইনপুট; সবসময় একই বার্তা “নিবন্ধিত হলে নির্দেশনা পাঠানো হয়েছে”
একটি ফিল্ড, নিরপেক্ষ Confirmation বার্তা
TP024AUTH07
Reset Password
/reset-password/[token]
নতুন পাসওয়ার্ড + নিশ্চিত, শক্তি মিটার, breached-password সতর্কতা, সফলে সব সেশন বাতিল
Strength Meter, Show Password, Success → Login
TP025AUTH08
MFA Challenge
/mfa
TOTP কোড বা Passkey, “Recovery code ব্যবহার করুন”, “এই ডিভাইস বিশ্বাস করুন” (সীমিত সময়)
OTP Input, Recovery Code লিংক, Remember Device Toggle
TP026AUTH09
MFA Setup
/settings/security/mfa
পদ্ধতি বাছাই (Passkey / Authenticator app), QR কোড, যাচাই কোড, Recovery codes প্রদর্শন ও ডাউনলোড
QR + Manual Key, ধাপ Stepper, Backup Codes ধাপ
TP027AUTH10
Recovery Codes
/settings/security/recovery
অবশিষ্ট কোড, নতুন সেট তৈরি (Step-up), একবার-দেখানো সতর্কতা
Monospace Code Grid, Copy/Download, Warning Banner
TP028AUTH11
Account Recovery
/recover
MFA হারালে পরিচয় যাচাই ধাপ, কুলিং পিরিয়ডের তথ্য, সাপোর্ট লিংক
ধাপ Stepper, Identity Check, স্পষ্ট ঝুঁকি-নোটিশ
TP029AUTH12
New Device Approval
/auth/device-approve
নতুন ডিভাইসের তথ্য (লোকেশন, ব্রাউজার), অনুমোদন / প্রত্যাখ্যান
Device/Location Card, Approve/Deny সমান গুরুত্বে
TP030AUTH13
Re-authentication
/reauth
সংবেদনশীল কাজের আগে পাসওয়ার্ড / MFA, কাজের বিবরণ
Modal, Password/MFA, সহজ Cancel
TP031AUTH14
Org Invite Accept
/invite/org/[token]
প্রতিষ্ঠানের নাম, প্রস্তাবিত Role, Accept / Decline
Org Card, Role Summary, Accept/Decline
TP032AUTH15
Account Locked / Suspended
/account/status
কারণ, মেয়াদ, Appeal ফর্ম, সাপোর্ট লিংক
কারণ + সময় Banner, Appeal CTA, Support লিংক
TP033AUTH16
Consent / Policy Update
/consent
নতুন Terms / Privacy সারাংশ, সম্মতি বাটন (বাধ্যতামূলক হলে ব্লক)
Summary + Diff, Accept CTA, Full Text লিংক
TP034AUTH17
Logout
/logout
লগআউট নিশ্চিতকরণ, “সব ডিভাইস থেকে লগআউট” অপশন
Confirm Toast, All Devices অপশন

৩৬.৩ অনবোর্ডিং পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP035ONB01
Welcome
/onboarding
স্বাগতম, ৩ ধাপের Stepper, Skip, Interest, মডিউল Pin, Tab Customize
৩ ধাপ Stepper, Skip অপশন
TP036ONB02
Interests
/onboarding/interests
ক্যাটাগরি চিপস (মডিউল অনুযায়ী), ন্যূনতম বাছাই
Chip Multi-select, Min 3 Hint, Skip
TP037ONB03
Modules Pin
/onboarding/modules
কোন মডিউল Tab Bar-এ থাকবে, ড্র্যাগ করে সাজানো
মডিউল Card Toggle, Tab Preview
TP038ONB04
Follow Suggestions
/onboarding/follow
প্রস্তাবিত ক্রিয়েটর / গ্রুপ / টপিক, Follow বাটন
Profile Card List, Follow All / Skip
TP039ONB05
Profile Setup
/onboarding/profile
ছবি, নাম, username, বায়ো, প্রোফাইল সম্পূর্ণতার মিটার
Avatar Upload, Inline Validation, Skip
TP040ONB06
Permissions
/onboarding/permissions
Notification অনুমতি (কেন দরকার), লোকেশন (ঐচ্ছিক)
একটি করে Permission, কেন দরকার ব্যাখ্যা
TP041ONB07
Role Intro
/onboarding/roles
Creator / Seller / Instructor হওয়ার সুযোগ, “পরে করব”
Role Card, Benefits Checklist, Start CTA

৩৬.৪ ইউজারের কমন পেজ (অ্যাকাউন্ট ও প্ল্যাটফর্ম)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP042USR01
Home (Universal)
/home
মডিউল সুইচার, ব্যক্তিগত ফিড / সুপারিশ, দৈনিক Quiz, Streak, Next Best Action, নোটিফিকেশন সারাংশ
Module Tab Bar, Mixed Cards, Skeleton Loading
TP043USR02
Notifications
/notifications
তারিখ অনুযায়ী গ্রুপ, ফিল্টার (সব / মডিউল / অপঠিত), Mark all read, Swipe অ্যাকশন, Group by Date, Filter
Unread Dot, Swipe Action
TP044USR03
Saved / Bookmarks
/saved
মডিউল অনুযায়ী ট্যাব, কালেকশন, সরানো
Grid/List Toggle, Type Filter, Collection Folder
TP045USR04
Activity History
/activity
সাম্প্রতিক কাজ, ফিল্টার, মুছে ফেলার অপশন
Timeline, Type Filter, Delete Item
TP046USR05
My Roles & Workspaces
/roles
আমার Role তালিকা, প্রতিটির Dashboard লিংক, আবেদন-স্টেটাস
Role Switcher Card, Active Badge
TP047USR06
Become a Role
/become/[role]
যোগ্যতা চেকলিস্ট, আবেদন ফর্ম, ডকুমেন্ট আপলোড, স্টেটাস (Pending / Approved / Rejected + কারণ)
Role Cards, Requirement Checklist, Apply Stepper
TP048USR07
Settings — Account
/settings/account
নাম, username, ইমেইল / ফোন বদল (Step-up), ভাষা, টাইমজোন, মুদ্রা, Privacy, Security, Notification, Language, Theme, Tab Layout, Data
বাম মেনু + ডান ফর্ম (মোবাইলে List → Detail)
TP049USR08
Settings — Profile
/settings/profile
ছবি, কভার, বায়ো, লিংক, দৃশ্যমানতা
Live Preview, Inline Edit
TP050USR09
Settings — Security
/settings/security
পাসওয়ার্ড বদল, MFA, Passkeys, সক্রিয় সেশন / ডিভাইস, লগইন অ্যালার্ট, সন্দেহজনক কার্যকলাপ
Session List, Danger Action আলাদা
TP051USR10
Settings — Privacy
/settings/privacy
প্রোফাইল দৃশ্যমানতা, ব্লক তালিকা, Leaderboard-এ নাম লুকানো, Tracking সম্মতি
Toggle + সংক্ষিপ্ত ব্যাখ্যা
TP052USR11
Settings — Notifications
/settings/notifications
ধরন × চ্যানেল ম্যাট্রিক্স, শান্ত সময়, Digest; নিরাপত্তা-বার্তা বন্ধ করা যায় না
Matrix (Channel × Type) Toggle
TP053USR12
Settings — Appearance
/settings/appearance
Theme, Tab Layout, ঘনত্ব, ফন্ট সাইজ
Theme Preview, Font Size Slider
TP054USR13
Settings — Connected Accounts
/settings/connections
Social সংযোগ, সংযুক্ত / বিচ্ছিন্ন করা
App Row, Revoke বাটন
TP055USR14
Settings — Developer
/settings/developer
API keys, Webhooks, ব্যবহার সীমা (Role থাকলে)
API Key Masked, Copy, Rotate Confirm
TP056USR15
Settings — Data & Account
/settings/data
ডেটা Export অনুরোধ, অ্যাকাউন্ট মুছে ফেলা (Step-up + কুলিং পিরিয়ড)
Danger Zone আলাদা, Confirm Modal
TP057USR16
Verification / KYC
/settings/verification
স্তর (Basic / Full), ডকুমেন্ট আপলোড, স্টেটাস, গোপনীয়তার ব্যাখ্যা
Stepper, Document Upload Guide, Status Badge
TP058USR17
Subscription & Billing
/billing
বর্তমান প্ল্যান, আপগ্রেড / ডাউনগ্রেড, ইনভয়েস, পেমেন্ট মেথড, বাতিল
Plan Card, Invoice Table, Cancel Confirm
TP059USR18
Addresses
/settings/addresses
ঠিকানা তালিকা, ডিফল্ট, যোগ / সম্পাদনা
Address Card List, Default Badge
TP060USR19
Referrals
/referrals
আমার কোড / লিংক, ইনভাইট স্টেটাস, আয় করা রিওয়ার্ড, শেয়ার বাটন
Share Card, Progress Bar, Reward List
TP061USR20
Quests & Rewards
/rewards
সক্রিয় কুয়েস্ট, Level / Badge, Streak, রিডিম করা সুবিধা
Quest Cards, Progress Ring, Claim CTA
TP062USR21
My KPI Dashboard
/me/performance
নিজের মেট্রিক্স, টার্গেট বনাম অর্জন, ট্রেন্ড, Next Best Action, র‍্যাঙ্ক
Stat Cards, Trend Chart, Goal Progress

৩৬.৫ Balance Hub পেজ (পেমেন্ট ও আয়)
সব পেজে চারটি ব্যালেন্স আলাদা দেখানো হবে; ক্যাশ ও প্রচারণামূলক ইউনিট যোগ করে একটি মোট নয় (সেকশন ৩৫.২ অনুযায়ী)।
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP063BAL01
Overview
/balance
চার ব্যালেন্স কার্ড (Promotional Credits, Service Balance, Earnings Payable, Cash Reward), Pending / Available / Reserved, সাম্প্রতিক লেনদেন, Transactions, Top-up/Withdraw
Balance Card + Filterable List; চার Balance Card আলাদা রঙে, Quick Actions
TP064BAL02
Earnings
/balance/earnings
উৎস অনুযায়ী আয় (Blog, Shop, Stock, Affiliate), ফিল্টার, চার্ট
Source Breakdown Chart, Pending/Available Tabs
TP065BAL03
Promotional Credits
/balance/credits
তালিকা, মেয়াদ, ব্যবহারের নিয়ম, কোথায় খরচ করা যাবে
Credit Card, Expiry Badge, Usage List
TP066BAL04
Service Balance (Ad budget)
/balance/service
অগ্রিম, ব্যবহৃত / অবশিষ্ট, Top-up (অনুমোদিত হলে), Refund নীতি
Balance Card, Top-up CTA, Spend Chart
TP067BAL05
Transactions
/balance/transactions
ফিল্টারযোগ্য লেজার ভিউ, উৎস মডিউল, স্টেটাস, রসিদ ডাউনলোড
Filterable List, Type Icon, Detail Drawer
TP068BAL06
Statements
/balance/statements
মাসিক / বার্ষিক স্টেটমেন্ট, PDF / CSV
Month Selector, PDF Download
TP069BAL07
Payout Methods
/balance/methods
ব্যাংক / মোবাইল ওয়ালেট, যাচাই স্টেটাস, গন্তব্য বদলের কুলিং বার্তা
Method Cards, Verified Badge, Add Flow
TP070BAL08
Request Payout
/balance/payout
পরিমাণ, পদ্ধতি, ফি, আনুমানিক সময়, Step-up MFA, নিশ্চিতকরণ
Stepper, Fee Preview, Confirm
TP071BAL09
Payout History
/balance/payouts
স্টেটাস (Requested / In transit / Paid / Failed), কারণ, রসিদ
Status Badge Table, Timeline
TP072BAL10
Tax & Invoices
/balance/tax
করের ফর্ম, ইনভয়েস, বার্ষিক সারাংশ
Table + Download, Tax Form Status
TP073BAL11
Refunds & Disputes
/balance/disputes
সক্রিয় বিরোধ, Evidence আপলোড, টাইমলাইন, ফলাফল
Case Cards, Status Timeline, Evidence Upload

৩৬.৬ মডিউল ১ — সোশ্যাল (Social ও Messenger)
৩৬.৬.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP074SOC01
Public Profile
/u/[username]
কভার, ছবি, নাম, বায়ো, Follower / Post সংখ্যা, পাবলিক পোস্ট, Follow বাটন (লগইনে নিয়ে যায়), Report, SEO meta
Cover + Avatar, Public Tabs, Follow/Sign Up CTA
TP075SOC02
Public Post
/p/[id]
পূর্ণ পোস্ট, লেখক, সময়, Reaction সংখ্যা, মন্তব্য (পড়া), Share, লগইনের আহ্বান
Single Card, OG Preview, Login to Interact
TP076SOC03
Public Page
/page/[slug]
কভার, বিবরণ, পাবলিক পোস্ট, যোগাযোগ, Follow
Cover, About, Recent Posts, Follow CTA
TP077SOC04
Public Group
/g/[slug]
নাম, বিবরণ, নিয়ম, সদস্য সংখ্যা, পাবলিক পোস্ট (যদি খোলা গ্রুপ), Join বাটন
Cover, Rules, Join CTA, Sample Posts
TP078SOC05
Public Event
/event/[id]
শিরোনাম, তারিখ-সময়, স্থান / অনলাইন লিংক, আয়োজক, RSVP (লগইনে নিয়ে যায়)
Event Card, Date/Place, RSVP CTA
TP079SOC06
Hashtag
/tag/[tag]
ট্যাগের শীর্ষ ও সাম্প্রতিক পোস্ট, সম্পর্কিত ট্যাগ
Top/Recent Tabs, Post Grid
TP080SOC07
Social Explore
/social/explore
Trending পোস্ট, জনপ্রিয় ক্রিয়েটর, টপিক
Trending Rails, Masonry Grid
TP081SOC08
Public Reel
/reel/[id]
ভিডিও, ক্যাপশন, লেখক, Share
Full-screen Vertical, Sign Up Prompt

৩৬.৬.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP082SOC09
Home Feed
/social
Stories Rail, Composer, Post Cards (টেক্সট / ছবি / ভিডিও / পোল / লিংক), Reaction, Comment, Share, Save, Virtualized list, নতুন-পোস্ট বার
কেন্দ্রে ৬৮০px ফিড, Virtualized List, Optimistic Like
TP083SOC10
Create Post
/social/compose
টেক্সট, মিডিয়া আপলোড, দর্শক নির্বাচন (Public / Friends / Only me), ট্যাগ, লোকেশন, Draft autosave, Schedule
Composer Modal, Audience Selector, Draft Autosave
TP084SOC11
Story Create / View
/social/stories
ক্যামেরা / আপলোড, ফিল্টার, টেক্সট, দর্শক তালিকা, ২৪ ঘণ্টা টাইমার
Full-screen, Progress Segments, Tap Navigation
TP085SOC12
Post Detail
/p/[id]
পূর্ণ পোস্ট, Threaded মন্তব্য, Reaction তালিকা, Edit / Delete (নিজের), Report, Comments
Modal (Desktop) / Full Page (Mobile)
TP086SOC13
My Profile
/me
Cover, Avatar, Stats, ট্যাব (Posts / About / Friends / Photos / Reels), Edit বাটন, Tabs (Posts/About/Friends/Photos)
Sticky Profile Tabs
TP087SOC14
Friends
/social/friends
Requests, Suggestions, সব বন্ধু, খোঁজ, Unfriend / Block, All
কার্ড গ্রিড
TP088SOC15
Followers / Following
/u/[username]/followers
তালিকা, সার্চ, Remove / Unfollow
List + Search, Follow Toggle
TP089SOC16
Photos & Albums
/u/[username]/photos
গ্রিড, অ্যালবাম, Lightbox, ট্যাগ
Photo Grid, Album Cards, Lightbox
TP090SOC17
Reels
/social/reels
পূর্ণ-পর্দা ভার্টিক্যাল ভিডিও, Like / Comment / Share, Swipe, Muted autoplay, Full-screen Vertical Video
Swipe Up/Down, Autoplay Muted
TP091SOC18
Groups
/social/groups
আমার গ্রুপ, আবিষ্কার, আমন্ত্রণ, Create Group
Group Cards, My Groups Tab
TP092SOC19
Group Page
/g/[slug]
কভার, Feed, Members, Rules, Files, About, Role-ভিত্তিক Action Bar, Cover
Role-based Action Bar
TP093SOC20
Create Group
/social/groups/new
নাম, গোপনীয়তা, নিয়ম, কভার, আমন্ত্রণ
Stepper, Privacy Selector
TP094SOC21
Pages
/social/pages
Follow করা পেজ, আবিষ্কার, Create Page
Page Cards, Liked/Managed Tabs
TP095SOC22
Events
/social/events
আসন্ন, আমার, Create Event, RSVP
Calendar/List Toggle, RSVP Chips
TP096SOC23
Messenger — Inbox
/messages
Conversation list, সার্চ, Message requests, Archived, Chat Window
Desktop: Split View; Mobile: List → Chat
TP097SOC24
Messenger — Chat
/messages/[id]
বার্তা, ফাইল / ছবি / ভয়েস, Reaction, Reply, Typing / Seen, Block / Report
Bubble Thread, Typing Indicator, Reply/React
TP098SOC25
New Chat / Group Chat
/messages/new
সদস্য বাছাই, গ্রুপের নাম, ছবি
Recipient Search Chips
TP099SOC26
Chat Settings
/messages/[id]/info
সদস্য, Mute, মিডিয়া ও ফাইল, Leave, Report
Toggle List, Mute/Block Danger
TP100SOC27
Call Screen
/call/[id]
ভয়েস / ভিডিও, Mute, Camera, Screen share, শেষ
Full-screen, বড় End Button, Network Indicator
TP101SOC28
Report Flow
মোডাল
কারণ বাছাই, বিবরণ, Block বিকল্প, নিশ্চিতকরণ
Bottom Sheet, Reason List, ২-৩ ধাপ

৩৬.৬.৩ ক্রিয়েটর / পেজ-গ্রুপ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP102SOC29
Page Manager
/page/[slug]/manage
সারাংশ, Insights, Scheduled পোস্ট, Inbox, Roles, Boost
Tab Bar, Quick Post, Role List
TP103SOC30
Page Insights
/page/[slug]/insights
Reach, Engagement, Follower বৃদ্ধি, সেরা পোস্ট, দর্শক
Chart + Table, Date Range
TP104SOC31
Scheduled Posts
/social/scheduled
তালিকা, সময় বদল, বাতিল, এখনই প্রকাশ
Calendar + List, Edit/Reschedule
TP105SOC32
Reel Studio
/social/reels/studio
আপলোড, ট্রিম, মিউজিক, ক্যাপশন, কভার, Draft
Timeline Editor, Preview Panel
TP106SOC33
Group Admin
/g/[slug]/admin
যোগদান অনুরোধ, Reported content queue, নিয়ম, সদস্য ব্যবস্থাপনা, Insights
Member Table, Rules Editor, Queue Tabs
TP107SOC34
Creator Hub
/social/creator
আয়, Follower বিশ্লেষণ, Content পারফরম্যান্স, Partner Program
Summary Cards, Earnings Chart, Tips

৩৬.৬.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP108SOC35
Reports Queue
/admin/social/reports
অগ্রাধিকার অনুযায়ী সারি, প্রসঙ্গসহ কনটেন্ট, কার্যক্রম (সরানো / সতর্ক / সাসপেন্ড), Bulk action
Queue Table + Filter + Bulk Action, Severity Badge, Detail Drawer
TP109SOC36
User Moderation
/admin/social/users/[id]
ইতিহাস, Strike, সীমাবদ্ধতা, নোট, Appeal
Queue Table + Filter + Bulk Action; Sanction Dialog (কারণ বাধ্যতামূলক)
TP110SOC37
Pages & Groups Review
/admin/social/communities
নতুন / সন্দেহজনক তালিকা, অনুমোদন, বন্ধ
Review Cards, Approve/Reject
TP111SOC38
Hashtag & Trending Control
/admin/social/trending
Trending তালিকা, ব্লক / পিন
Trend Table, Pin/Block Action
TP112SOC39
Spam & Bot Detection
/admin/social/spam
সন্দেহজনক অ্যাকাউন্ট, গতি-সংকেত, কার্যক্রম
Flag Table, Score Badge, Bulk Action
TP113SOC40
Messenger Abuse Reports
/admin/social/messages
কেবল রিপোর্ট-করা বার্তা (গোপনীয়তা-সম্মত), কার্যক্রম
Report Queue, Thread View, Escalate
TP114SOC41
Appeals
/admin/social/appeals
আপিল তালিকা, মূল সিদ্ধান্ত, নতুন সিদ্ধান্ত
Queue Table + Filter + Bulk Action; মূল সিদ্ধান্ত পাশে

৩৬.৭ মডিউল ২ — কুইজ (Quiz)
৩৬.৭.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP115QUIZ01
Quiz Home
/quiz
Daily Quiz, ক্যাটাগরি, Trending, Featured, Leaderboard টিজার, লগইন CTA, Categories, Streak
Horizontal Rails
TP116QUIZ02
Daily Quiz
/quiz/daily
আজকের কুইজের বিবরণ, কাউন্টডাউন, Start (গেস্ট সীমিত)
Streak Banner, বড় Start CTA, Countdown
TP117QUIZ03
Category
/quiz/c/[slug]
কুইজ তালিকা, ফিল্টার (কঠিনতা / সময় / জনপ্রিয়তা), সার্চ
Quiz Card Grid, Difficulty Chips, Filter Bar
TP118QUIZ04
Quiz Detail
/quiz/[slug]
শিরোনাম, বিবরণ, প্রশ্ন সংখ্যা, সময়, কঠিনতা, নিয়ম, রেটিং, নির্মাতা, Start বাটন, Title, Questions Count, Time, Rules
স্পষ্ট Start CTA
TP119QUIZ05
Guest Try
/quiz/[slug]/try
সীমিত নমুনা (৩–৫ প্রশ্ন), ফল, “সম্পূর্ণ ফল সেভ করতে সাইন আপ”
Minimal Play UI, শেষে Sign Up Prompt
TP120QUIZ06
Public Leaderboard
/quiz/leaderboard
Top ১০০ (নাম লুকানো ইউজার বাদ), ক্যাটাগরি ফিল্টার, Podium
Podium (Top 3) + List, Period Tabs
TP121QUIZ07
Creator Public Profile
/quiz/by/[username]
নির্মাতার কুইজ, রেটিং, Follow
Cover, Stats, Quiz Grid, Follow CTA
TP122QUIZ08
Shared Result Card
/quiz/result/share/[id]
স্কোর, ব্যাজ, “তুমিও চেষ্টা করো” CTA
Share-ready Card, OG Image, Try CTA
TP123QUIZ09
Live Event Info
/quiz/live/[id]
সময়, পুরস্কার, নিয়ম, নিবন্ধন (লগইনে নিয়ে যায়)
Countdown, Join/Remind CTA, Rules

৩৬.৭.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP124QUIZ10
Quiz Start (Lobby)
/quiz/[slug]/start
নিয়ম সংক্ষেপ, সময়, চেষ্টার সীমা, “শুরু করুন” (প্রাথমিক CTA)
Rules Summary, বড় Start CTA, Time/Count Badge
TP125QUIZ11
Quiz Play
/quiz/[slug]/play
একটি প্রশ্ন, অপশন, টাইমার, Progress বার, Skip / Flag, বিঘ্নহীন লেআউট, Autosave, নেটওয়ার্ক ছিন্ন হলে পুনরুদ্ধার, Options, Timer
মিনিমাল, Distraction-free, বড় অপশন বাটন
TP126QUIZ12
Result
/quiz/result/[attemptId]
স্কোর, র‍্যাঙ্ক, সময়, সঠিক / ভুল, Confetti, Share, আবার চেষ্টা, Score, Rank, Review
Confetti, Answer-wise Review
TP127QUIZ13
Answer Review
/quiz/result/[attemptId]/review
প্রশ্নভিত্তিক সঠিক উত্তর + ব্যাখ্যা, নিজের উত্তর, Report question
Answer-wise Cards, Correct/Wrong রং + আইকন, Explanation Toggle
TP128QUIZ14
Certificate
/quiz/certificate/[id]
নাম, কুইজ, স্কোর, তারিখ, যাচাই-কোড, PDF ডাউনলোড
Certificate Preview, Download/Share
TP129QUIZ15
My Attempts
/quiz/me/history
সব চেষ্টা, ফিল্টার, স্কোর ট্রেন্ড
Card List, Score Badge, Retake
TP130QUIZ16
My Stats
/quiz/me/stats
Streak, XP, Accuracy, ক্যাটাগরি অনুযায়ী দক্ষতা, Level
Stat Cards, Category Bar Chart
TP131QUIZ17
Leaderboards
/quiz/leaderboards
Global / Category / Friends / Weekly ট্যাব, My Rank, Top 100
Podium (Top 3) + List
TP132QUIZ18
Achievements
/quiz/me/badges
অর্জিত / লক-করা ব্যাজ, শর্ত, অগ্রগতি
Badge Grid, Locked State, Progress
TP133QUIZ19
Bookmarks
/quiz/me/saved
সংরক্ষিত কুইজ ও প্রশ্ন
Question Cards, Remove/Practice
TP134QUIZ20
Challenge a Friend
/quiz/challenge/[id]
বন্ধু বাছাই, কুইজ, ফলাফল তুলনা
Friend Picker, Quiz Preview, Send CTA
TP135QUIZ21
Live Lobby
/quiz/live/[id]/lobby
অংশগ্রহণকারী সংখ্যা, কাউন্টডাউন, নিয়ম, Live Question, Scoreboard
Realtime Animation
TP136QUIZ22
Live Play
/quiz/live/[id]/play
রিয়েল-টাইম প্রশ্ন, টাইমার, লাইভ স্কোরবোর্ড
Realtime Animation, বড় Timer, ৪ অপশন বাটন
TP137QUIZ23
Live Final
/quiz/live/[id]/final
চূড়ান্ত র‍্যাঙ্ক, পুরস্কার, Share
Podium Animation, Rank Card, Share

৩৬.৭.৩ ক্রিয়েটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP138QUIZ24
Creator Dashboard
/quiz/studio
মোট চেষ্টা, গড় স্কোর, শীর্ষ কুইজ, আয়, নতুন তৈরি
Stat Cards, Chart + Table, Quick Create
TP139QUIZ25
My Quizzes
/quiz/studio/quizzes
Draft / Published / Archived, স্ট্যাটাস, Quick actions
Status Tabs, Card/Table Toggle, Row Actions
TP140QUIZ26
Quiz Builder — Basics
/quiz/studio/[id]/edit
শিরোনাম, বিবরণ, কভার, ক্যাটাগরি, ট্যাগ, কঠিনতা
Left Steps, Right Form, Autosave Indicator
TP141QUIZ27
Quiz Builder — Questions
/quiz/studio/[id]/questions
প্রশ্ন তালিকা (বামে), এডিটর (ডানে), ধরন (MCQ / True-False / ছবি / ক্রম / ফাঁকা পূরণ), ব্যাখ্যা, পয়েন্ট, ড্র্যাগ করে সাজানো, Question Editor, Settings, Preview
Left: Question List, Right: Editor
TP142QUIZ28
Quiz Builder — Settings
/quiz/studio/[id]/settings
সময়সীমা, প্রশ্ন / অপশন এলোমেলো, চেষ্টার সংখ্যা, পাস স্কোর, দৃশ্যমানতা, মূল্য (ঐচ্ছিক), Anti-cheat
Grouped Toggles, Advanced Collapse
TP143QUIZ29
Preview
/quiz/studio/[id]/preview
প্লেয়ারের মতো প্রিভিউ, মোবাইল / ডেস্কটপ
Device Frame Toggle, Play-as-Player
TP144QUIZ30
Publish Checklist
/quiz/studio/[id]/publish
যাচাই (ন্যূনতম প্রশ্ন, উত্তর সেট, কভার), Schedule, প্রকাশ
Checklist + Blocker Highlight, Publish CTA
TP145QUIZ31
Question Bank
/quiz/studio/bank
সংরক্ষিত প্রশ্ন, ট্যাগ, পুনর্ব্যবহার
Searchable Table, Tag Filter, Bulk Add
TP146QUIZ32
Import / AI Generate
/quiz/studio/import
CSV আপলোড, টেমপ্লেট ডাউনলোড, AI দিয়ে প্রশ্ন তৈরি (পর্যালোচনা বাধ্যতামূলক)
Upload/Prompt Panel, Save-এর আগে Review
TP147QUIZ33
Quiz Analytics
/quiz/studio/[id]/analytics
চেষ্টা, গড় স্কোর, সবচেয়ে কঠিন প্রশ্ন, Drop-off, সময় বিতরণ
Chart + Table, কঠিন প্রশ্নের Heatmap
TP148QUIZ34
Participants & Results
/quiz/studio/[id]/results
অংশগ্রহণকারী তালিকা, স্কোর, CSV Export
Table + Filter, Export
TP149QUIZ35
Live Host Console
/quiz/studio/live/[id]
প্রশ্ন নিয়ন্ত্রণ, টাইমার, Skip, অংশগ্রহণকারী ব্যবস্থাপনা, চূড়ান্ত ফল
Control Panel, Live Scoreboard, বড় Next বাটন
TP150QUIZ36
Collaborators
/quiz/studio/[id]/team
সহ-সম্পাদক আমন্ত্রণ, Role
Member List, Role Select, Invite
TP151QUIZ37
Earnings
/balance/earnings?source=quiz
কুইজ-সম্পর্কিত আয় (Balance Hub-এ)
Balance Card + Breakdown Chart

৩৬.৭.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP152QUIZ38
Quiz Review Queue
/admin/quiz/review
রিপোর্ট-করা / নতুন কুইজ, অনুমোদন, প্রত্যাখ্যান, কারণ
Queue Table + Filter + Bulk Action
TP153QUIZ39
Reported Questions
/admin/quiz/questions
ভুল উত্তর / আপত্তিকর রিপোর্ট, সংশোধন, সরানো
Queue Table + Filter + Bulk Action
TP154QUIZ40
Categories & Tags
/admin/quiz/categories
ক্যাটাগরি CRUD, ক্রম, ট্যাগ একীকরণ
Tree + Table, Merge/Rename
TP155QUIZ41
Daily Quiz Scheduler
/admin/quiz/daily
ক্যালেন্ডার, কুইজ নির্ধারণ, স্বয়ংক্রিয় বিকল্প
Calendar Grid, Drag-drop Slot
TP156QUIZ42
Anti-cheat Review
/admin/quiz/cheating
সন্দেহজনক চেষ্টা (অস্বাভাবিক গতি, ট্যাব বদল), স্কোর বাতিল, নিষেধাজ্ঞা
Flag Table, Attempt Timeline, Decision Buttons
TP157QUIZ43
Leaderboard Control
/admin/quiz/leaderboards
রিসেট নীতি, অযোগ্য ঘোষণা, ঋতু ব্যবস্থাপনা
Rule Form, Reset Confirm, Audit Note
TP158QUIZ44
XP & Badge Rules
/admin/quiz/gamification
XP সূত্র, ব্যাজ তৈরি / সম্পাদনা, Streak নিয়ম
Rule Table, Version, Preview Impact
TP159QUIZ45
Live Events Manager
/admin/quiz/live
ইভেন্ট তৈরি, পুরস্কার বাজেট, হোস্ট বরাদ্দ
Event Table + Calendar, Status Control
TP160QUIZ46
Featured Quizzes
/admin/quiz/featured
Home-এ পিন / ক্রম
Sortable List, Schedule

৩৬.৮ মডিউল ৩ — ফোরাম (Forum)
৩৬.৮.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP161FOR01
Forum Home
/forum
ক্যাটাগরি + সাম্প্রতিক থ্রেড, Pinned, Trending, Unanswered টিজার, সার্চ, Dense list, Categories, Latest Threads
Dense List (তথ্যঘন)
TP162FOR02
Category
/forum/c/[slug]
বিবরণ, থ্রেড তালিকা, ফিল্টার (Latest / Top / Unanswered / Solved), Sticky filter bar, Thread List, Filters
Sticky Filter Bar
TP163FOR03
Thread
/forum/t/[slug]
প্রশ্ন, উত্তর, Vote, Accepted / Best Answer হাইলাইট, ট্যাগ, সম্পর্কিত থ্রেড, উত্তর দিতে লগইন CTA, Question, Replies
Vote Rail বামে, Best Answer Highlight
TP164FOR04
Tag
/forum/tag/[tag]
ট্যাগ-বিবরণ, থ্রেড, সম্পর্কিত ট্যাগ
Tag Header, Thread List, Follow
TP165FOR05
Unanswered
/forum/unanswered
উত্তরহীন থ্রেড, বয়স, ক্যাটাগরি ফিল্টার
Dense List, Age Filter, Help CTA
TP166FOR06
Forum Search
/forum/search
কীওয়ার্ড, ফিল্টার (ট্যাগ / ক্যাটাগরি / তারিখ / সমাধান-অবস্থা), ফলাফল হাইলাইট
Filters (Solved/Tag/Date), Highlight Match
TP167FOR07
Member Profile
/forum/u/[username]
Reputation, ব্যাজ, শীর্ষ উত্তর, সাম্প্রতিক কার্যক্রম
Karma Badge, Activity Timeline
TP168FOR08
Top Contributors
/forum/top
সাপ্তাহিক / মাসিক / সর্বকালের তালিকা
Leaderboard List, Period Tabs
TP169FOR09
Rules
/forum/rules
আচরণবিধি, কীভাবে ভালো প্রশ্ন করবেন, শাস্তির ধাপ
Numbered Rules, Anchor Links

৩৬.৮.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP170FOR10
New Thread
/forum/new
শিরোনাম, এডিটর (Markdown / Rich), ক্যাটাগরি, ট্যাগ, সম্পর্কিত প্রশ্নের পরামর্শ, Draft autosave, প্রিভিউ, Editor, Tags, Category
Draft Autosave, Similar Questions Suggestion
TP171FOR11
Reply Composer
থ্রেডের ভেতরে
এডিটর, উদ্ধৃতি, ছবি / কোড ব্লক, Draft
Inline Editor, Quote, Draft Autosave
TP172FOR12
Thread Actions
থ্রেডের ভেতরে
Upvote / Downvote (Reputation অনুযায়ী), Accept answer (প্রশ্নকারী), Bookmark, Subscribe, Report, Edit / Delete (নিজের)
Overflow Menu, Destructive-এ Confirm
TP173FOR13
Edit History
/forum/t/[slug]/history
সংস্করণ তালিকা, পার্থক্য (diff), কে বদলেছে
Diff View, Version List
TP174FOR14
My Activity
/forum/me
আমার থ্রেড, উত্তর, Vote, ড্রাফট
Timeline, Type Filter
TP175FOR15
Subscriptions
/forum/me/following
অনুসৃত থ্রেড / ক্যাটাগরি / ট্যাগ, নোটিফিকেশন নিয়ম
List + Unsubscribe, Digest Setting
TP176FOR16
Reputation
/forum/me/reputation
Karma, অর্জিত সুবিধা (থ্রেশহোল্ড), ব্যাজ, টাইমলাইন, Badge, Activity
Timeline
TP177FOR17
Bookmarks
/forum/me/saved
সংরক্ষিত থ্রেড
Saved Thread List, Folder
TP178FOR18
Review Queue
/forum/review
বিশ্বস্ত ইউজারের জন্য: প্রস্তাবিত সম্পাদনা, প্রথম পোস্ট পর্যালোচনা, Approve / Reject
Task Cards, Approve/Reject, Progress

৩৬.৮.৩ ক্রিয়েটর / ক্যাটাগরি-মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP179FOR19
Category Mod Panel
/forum/c/[slug]/mod
Pin, Lock, Move, Merge, Split, রিপোর্ট সারি (শুধু নিজের ক্যাটাগরি)
Queue Tabs, Quick Actions
TP180FOR20
Wiki / Guide Editor
/forum/c/[slug]/wiki
ক্যাটাগরির গাইড সম্পাদনা, সংস্করণ
Rich Editor, Version History, Publish
TP181FOR21
Category Insights
/forum/c/[slug]/insights
সক্রিয় সদস্য, উত্তর-সময়, উত্তরহীন হার
Chart + Table

৩৬.৮.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP182FOR22
Mod Dashboard
/admin/forum
রিপোর্ট সারি, সাম্প্রতিক কার্যক্রম, সতর্কতা, Table + Bulk action, Reports, Actions, Logs
Table + Bulk Action
TP183FOR23
Reports Queue
/admin/forum/reports
কনটেন্ট + প্রসঙ্গ, কার্যক্রম (সরানো / সতর্ক / লক), লগ
Queue Table + Filter + Bulk Action
TP184FOR24
Thread Management
/admin/forum/threads
Merge, Split, Move, Pin, Lock, Delete / Restore
Table + Bulk Action (Move/Lock/Merge)
TP185FOR25
User Sanctions
/admin/forum/users
Warning, Mute, Suspend, Ban, মেয়াদ, কারণ, Appeal
Case Table, Duration Select, Reason Required
TP186FOR26
Spam Filter Rules
/admin/forum/spam
শব্দ / লিংক নিয়ম, নতুন-ইউজার সীমা, পরীক্ষামূলক চালানো
Rule List, Test Input, Hit Count
TP187FOR27
Categories
/admin/forum/categories
CRUD, ক্রম, অনুমতি, মডারেটর বরাদ্দ
Tree + Reorder, Permission Panel
TP188FOR28
Tags
/admin/forum/tags
Synonym, Merge, ব্লক
Table + Merge/Rename
TP189FOR29
Reputation Rules
/admin/forum/reputation
পয়েন্ট সূত্র, থ্রেশহোল্ড-ভিত্তিক সুবিধা
Rule Table, Preview Impact
TP190FOR30
Badges
/admin/forum/badges
ব্যাজ তৈরি / সম্পাদনা, শর্ত
Badge Grid + Criteria Form
TP191FOR31
Audit Log
/admin/forum/audit
মডারেশন কার্যক্রমের অপরিবর্তনীয় তালিকা
Immutable Table, Filter, Export

৩৬.৯ মডিউল ৮ — ব্লগ ও পাবলিশিং (Blog)
৩৬.৯.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP192BLOG01
Blog Home
/blog
ট্যাব (For You / Following / Latest), Topic rail, Editors' Picks, কার্ড (শিরোনাম, সারাংশ, লেখক, পড়ার সময়), Tabs (For You/Following/Latest), Topics Rail
Card List (Title, Excerpt, Author, Read Time), Sticky Topic Chips
TP193BLOG02
Topic
/blog/topic/[slug]
টপিকের পরিচিতি, সেরা লেখক, Latest / Top, Follow, Topic Intro, Top Writers, Latest/Top Articles
Follow Button, Tabs
TP194BLOG03
Article
/blog/[author]/[slug]
শিরোনাম, লেখক, তারিখ, পড়ার সময়, সূচি (TOC), বিষয়বস্তু (~৬৮০px, বড় ফন্ট), Reading progress, Reaction, মন্তব্য, সম্পর্কিত, Subscribe / Paywall কার্ড (Teaser + Fade + Upgrade), Structured data, Title, Date, Read Time, Content, Reactions, Comments, Related, Subscribe/Paywall CTA
কলাম ~৬৮০px, Body 18–20px/Line-height 1.7, Reading Progress Bar, Focus Mode; Paywall = Teaser + Fade + Upgrade Card
TP195BLOG04
Author Profile
/blog/@[username]
বায়ো, লেখা, Series, Follow / Subscribe / Tip, Newsletter signup, Bio, Articles
Tabs, Newsletter Signup
TP196BLOG05
Publication
/blog/pub/[slug]
Masthead, Section, লেখক, About, ব্র্যান্ডিং, Sections, Writers
Editorial Grid, Custom Branding
TP197BLOG06
Series
/blog/series/[slug]
ক্রমিক লেখা, অগ্রগতি, লেখক
Series Header, Ordered Part List, Progress
TP198BLOG07
Writers Directory
/blog/writers
সার্চ, টপিক, জনপ্রিয় লেখক
Card Grid, Topic Filter, Follow
TP199BLOG08
Blog Search
/blog/search
কীওয়ার্ড, ফিল্টার, ফলাফল
Filters (Topic/Date/Author), Highlight Match
TP200BLOG09
Subscribe / Membership
/blog/@[username]/subscribe
Tier, মূল্য, সুবিধা, Checkout-এ নেওয়া
Tier Compare Cards, একটাই CTA
TP201BLOG10
Partner Program Info
/blog/partner
যোগ্যতা, আয়ের ব্যাখ্যা, আবেদনের ধাপ
Checklist + CTA
TP202BLOG11
RSS Feed
/blog/@[username]/feed.xml
লেখার ফিড (paywall-সীমা মেনে)
XML, UI নেই

৩৬.৯.২ ইউজার (পাঠক) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP203BLOG12
Following Feed
/blog/following
অনুসৃত লেখক / টপিকের লেখা
Card List, Unread Marker
TP204BLOG13
Library
/blog/library
Saved, Reading Lists, History, Highlights (Grid / List), Bookmarks
Grid/List Toggle
TP205BLOG14
Reading Lists
/blog/library/lists/[id]
তালিকার লেখা, ক্রম, শেয়ার
List Cards, Reorder, Share
TP206BLOG15
Highlights & Notes
/blog/library/highlights
হাইলাইট, নোট, উৎস লেখা
Quote Cards, Source Link, Export
TP207BLOG16
My Subscriptions
/blog/subscriptions
সক্রিয় সাবস্ক্রিপশন, নবায়ন, বাতিল, রসিদ
List + Manage/Cancel, Renewal Date
TP208BLOG17
My Responses
/blog/me/responses
আমার মন্তব্য, সম্পাদনা / মুছে ফেলা
Comment List, Edit/Delete
TP209BLOG18
Article Focus Mode
Article-এর ভেতরে
বিঘ্নহীন পড়া, ফন্ট / থিম সামঞ্জস্য
Hidden Chrome, Typography Controls, Progress Bar

৩৬.৯.৩ ক্রিয়েটর (লেখক / প্রকাশক) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP210BLOG19
Writer Dashboard
/blog/studio
সারাংশ (Views, Reads, আয়), Drafts / Scheduled, Quick write, Summary Stats, Drafts/Scheduled/Published
Cards + Table, Quick Write
TP211BLOG20
Stories
/blog/studio/stories
Drafts / Scheduled / Published, ফিল্টার, Quick actions
Status Tabs (Draft/Scheduled/Published), Table + Row Actions
TP212BLOG21
Editor
/blog/studio/edit/[id]
শিরোনাম, বডি, Slash menu, Embed, ছবি, Autosave সূচক, Preview toggle, Title, Body, Publish Panel (Cover, Tags, Slug, Paywall, Schedule, SEO)
Distraction-free, Autosave Indicator, Preview Toggle
TP213BLOG22
Publish Panel
Editor-এর ভেতরে
কভার, ট্যাগ, slug, Paywall, Schedule, SEO (title / description / canonical), Series
Side Panel (Cover/Tags/Slug/Paywall/Schedule/SEO), Preview
TP214BLOG23
Series Manager
/blog/studio/series
Series তৈরি, লেখা যুক্ত / ক্রম
Sortable Parts, Add Story
TP215BLOG24
Publication Manager
/blog/studio/pub/[slug]
Masthead, Section, লেখক আমন্ত্রণ, Editorial queue, ব্র্যান্ডিং, Custom domain
Writers Table, Role Select, Branding Form
TP216BLOG25
Stats
/blog/studio/stats
Views, Reads, Read ratio, উৎস, পাঠক বিশ্লেষণ, তারিখ-সীমা, Sources, Audience
Chart + Table, Date Range
TP217BLOG26
Story Stats
/blog/studio/stats/[id]
একটি লেখার পারফরম্যান্স, Drop-off, রেফারার
Chart + Table, Source Breakdown, Read Ratio
TP218BLOG27
Earnings
/balance/earnings?source=blog
উৎসভিত্তিক আয়, Pending / Available (Balance Hub), Statements, Payout
Balance Card + Breakdown Chart
TP219BLOG28
Subscribers & Newsletter
/blog/studio/subscribers
সাবস্ক্রাইবার তালিকা, Tier, Broadcast কম্পোজার, ডেলিভারি রিপোর্ট, Subscriber List, Tiers
Table + Composer
TP220BLOG29
Membership Tiers
/blog/studio/tiers
Tier, মূল্য, সুবিধা, ফ্রি / পেইড কনটেন্ট নিয়ম
Tier Cards, Price Form, Benefits List
TP221BLOG30
Comments Moderation
/blog/studio/comments
মন্তব্য সারি, অনুমোদন / মুছে ফেলা / ব্লক
Queue List, Approve/Hide, Bulk Action
TP222BLOG31
Partner Program
/blog/studio/partner
যোগ্যতা চেকলিস্ট, আবেদন, স্ট্যাটাস
Checklist + CTA
TP223BLOG32
Studio Settings
/blog/studio/settings
প্রোফাইল, SEO ডিফল্ট, Monetization, Embed, Import / Export
Grouped Form, Domain/SEO Section

৩৬.৯.৪ অ্যাডমিন / মডারেটর পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP224BLOG33
Content Review
/admin/blog/review
রিপোর্ট-করা / ফ্ল্যাগড লেখা, কার্যক্রম
Queue Table, Preview Pane, Approve/Reject
TP225BLOG34
Editors' Picks Scheduler
/admin/blog/featured
পিন, ক্রম, সময়সূচি
Calendar + Drag-drop
TP226BLOG35
Topics Manager
/admin/blog/topics
টপিক CRUD, একীকরণ, Featured
Tree + Merge/Rename
TP227BLOG36
Partner Applications
/admin/blog/partner
আবেদন সারি, যোগ্যতা যাচাই, অনুমোদন / প্রত্যাখ্যান
Queue Table + Filter + Bulk Action
TP228BLOG37
Copyright / DMCA Queue
/admin/blog/dmca
Takedown, Counter-notice, Repeat infringer
Notice Queue, Counter-notice Timeline
TP229BLOG38
Earnings Quality Review
/admin/blog/earnings-quality
সন্দেহজনক Reads / ট্রাফিক, আয় আটকানো, Clawback
Anomaly Table, Chart, Hold/Release
TP230BLOG39
Newsletter Abuse
/admin/blog/newsletters
স্প্যাম রিপোর্ট, প্রেরণ সীমা, নিষেধাজ্ঞা
Report Queue, Sender Stats, Suspend
TP231BLOG40
Publication Verification
/admin/blog/publications
যাচাই অনুরোধ, ব্যাজ
Checklist + Documents, Decision

৩৬.১০ মডিউল ৪ — ই-কমার্স (Shop)
৩৬.১০.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP232SHOP01
Shop Home
/shop
ব্যানার, Flash Sale কাউন্টডাউন, ক্যাটাগরি, Recommended, Trending, Product rails, Banner, Categories
Product Rails
TP233SHOP02
Category
/shop/c/[slug]
সাব-ক্যাটাগরি, পণ্য গ্রিড, ফিল্টার (দাম, ব্র্যান্ড, রেটিং, ডেলিভারি), সর্টিং
Filter + Grid, Breadcrumb
TP234SHOP03
Search Results
/shop/search
ফলাফল, ফিল্টার (ডেস্কটপে বামে, মোবাইলে Bottom-sheet), সার্চ সাজেশন, Filters, Grid
Desktop বামে ফিল্টার; Mobile: Bottom-sheet Filter
TP235SHOP04
Product Detail
/shop/p/[slug]
গ্যালারি, দাম, ছাড়, Variant (সাইজ / রং), স্টক অবস্থা, Add to Cart / Buy now, ডেলিভারি আনুমানিক সময়, বিবরণ, Specs, Reviews, Q&A, সম্পর্কিত, Seller কার্ড, Sticky Buy Bar (মোবাইল), Structured data, Gallery, Price, Buy/Cart
Sticky Buy Bar (Mobile)
TP236SHOP05
Product Reviews
/shop/p/[slug]/reviews
রেটিং বিতরণ, ফিল্টার, ছবিসহ রিভিউ, “সহায়ক” ভোট
Rating Summary, Filter, Helpful Vote
TP237SHOP06
Seller Store
/shop/s/[store]
ব্যানার, বিবরণ, পণ্য, রেটিং, নীতি, Follow
Cover, Rating, Product Grid, Follow
TP238SHOP07
Brand Page
/shop/b/[slug]
ব্র্যান্ড বিবরণ, পণ্য
Hero, Product Rails
TP239SHOP08
Deals
/shop/deals
চলমান অফার, কাউন্টডাউন, ক্যাটাগরি ফিল্টার
Countdown Cards, Discount Badge
TP240SHOP09
Compare
/shop/compare
পণ্য পাশাপাশি, Spec পার্থক্য
Side-by-side Table, Difference Highlight
TP241SHOP10
Cart (Guest)
/cart
আইটেম, পরিমাণ, কুপন, সারাংশ, Live total, Checkout (লগইন / গেস্ট চেকআউট নীতি অনুযায়ী), Items, Coupon, Summary
Live Total
TP242SHOP11
Track Order
/track
অর্ডার নম্বর + ইমেইল / ফোন, স্ট্যাটাস টাইমলাইন
Order No. Input, Status Timeline
TP243SHOP12
Policies
/shop/policies
Shipping, Return, Refund, Warranty নীতি
Readable Column, Sticky TOC

৩৬.১০.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP244SHOP13
Checkout
/checkout
৪ ধাপ: Address → Delivery → Payment → Review; Progress বার, ন্যূনতম ফিল্ড, কুপন, মোট হিসাব, নিরাপদ পেমেন্ট (টোকেনাইজড)
৪ ধাপ, Progress Bar, Minimum Fields
TP245SHOP14
Order Success
/checkout/success/[id]
অর্ডার নম্বর, সারাংশ, আনুমানিক ডেলিভারি, ইনভয়েস, পরবর্তী পদক্ষেপ
Confirmation Card, Next Steps, Track CTA
TP246SHOP15
Orders
/shop/orders
স্ট্যাটাস ট্যাব, সার্চ, ফিল্টার
Status Tabs, Order Cards
TP247SHOP16
Order Detail
/shop/orders/[id]
স্ট্যাটাস টাইমলাইন, আইটেম, ঠিকানা, পেমেন্ট, ইনভয়েস PDF, Cancel (যোগ্য হলে), Return, Seller-কে বার্তা, ট্র্যাকিং, Status Timeline, Invoice
Timeline কম্পোনেন্ট
TP248SHOP17
Return / Refund Request
/shop/orders/[id]/return
আইটেম বাছাই, কারণ, ছবি আপলোড, সমাধান (Refund / Replace), পিকআপ, স্ট্যাটাস
Stepper, Reason Select, Photo Upload
TP249SHOP18
Dispute
/shop/orders/[id]/dispute
বিরোধের কারণ, Evidence, টাইমলাইন, মধ্যস্থতার ফল
Thread + Evidence, Status Timeline
TP250SHOP19
Write Review
/shop/orders/[id]/review
রেটিং, লেখা, ছবি / ভিডিও, পণ্য ও সেবা আলাদা রেটিং
Star Input, Photo Upload, Tips
TP251SHOP20
Wishlist
/shop/wishlist
সংরক্ষিত পণ্য, মূল্য-পতন অ্যালার্ট, Cart-এ সরানো
Grid, Price Drop Badge, Move to Cart
TP252SHOP21
Coupons
/shop/coupons
সক্রিয় / মেয়াদোত্তীর্ণ কুপন, শর্ত, কপি
Coupon Cards, Expiry, Copy
TP253SHOP22
Recently Viewed
/shop/recent
সাম্প্রতিক দেখা পণ্য, মুছে ফেলা
Horizontal Rail, Clear
TP254SHOP23
Product Q&A
Product Detail-এর ভেতরে
প্রশ্ন, Seller / ক্রেতার উত্তর, Vote
Question List, Answer Form, Helpful Vote

৩৬.১০.৩ সেলার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP255SHOP24
Seller Dashboard
/seller
আজকের বিক্রি, নতুন অর্ডার, কম স্টক সতর্কতা, পেআউট সারাংশ, Performance score, Sales, Orders, Products, Payouts, Analytics
Chart + Table
TP256SHOP25
Products
/seller/products
তালিকা, স্ট্যাটাস (Draft / Review / Live / Rejected), Quick edit, Bulk actions
Table + Filter + Bulk Action, Stock Badge
TP257SHOP26
Add / Edit Product
/seller/products/[id]
মৌলিক তথ্য, মিডিয়া, Variant, দাম ও ছাড়, ইনভেন্টরি, শিপিং, SEO, প্রিভিউ, জমা দিন
Tab Form, Image Reorder, Variant Matrix
TP258SHOP27
Bulk Import
/seller/products/import
CSV টেমপ্লেট, আপলোড, ত্রুটি রিপোর্ট
Template Download, Upload, Error Report
TP259SHOP28
Inventory
/seller/inventory
SKU অনুযায়ী স্টক, ইতিহাস, কম স্টক সীমা
Editable Table, Low-stock Highlight
TP260SHOP29
Orders
/seller/orders
সারি (নতুন / প্যাকিং / শিপড / ডেলিভারড), Bulk print label
Status Tabs, Table + Bulk Ship
TP261SHOP30
Order Detail
/seller/orders/[id]
আইটেম, ক্রেতার ঠিকানা, নিশ্চিত করা, প্যাক, Shipment তৈরি, ট্র্যাকিং, বাতিল
Timeline, Label Print, Actions
TP262SHOP31
Returns & Disputes
/seller/returns
অনুরোধ, সিদ্ধান্ত, Evidence, সময়সীমা
Case Table, Evidence View, Decision
TP263SHOP32
Shipping Settings
/seller/shipping
জোন, রেট, ক্যারিয়ার, প্রস্তুতির সময়
Zone Table, Rate Form
TP264SHOP33
Promotions
/seller/promotions
কুপন, ছাড় ক্যাম্পেইন, Flash sale যোগদান
Campaign Cards, Schedule Form
TP265SHOP34
Reviews & Q&A
/seller/reviews
রিভিউ, উত্তর দেওয়া, রিপোর্ট
Inbox List, Reply Box
TP266SHOP35
Analytics
/seller/analytics
বিক্রি, Conversion, শীর্ষ পণ্য, ট্রাফিক উৎস
Chart + Table, Date Range
TP267SHOP36
Store Settings
/seller/store
স্টোর নাম, ব্যানার, নীতি, ছুটি মোড
Grouped Form, Preview
TP268SHOP37
Verification (KYC)
/seller/verification
ব্যবসার নথি, পরিচয়, স্ট্যাটাস
Stepper, Status Badge
TP269SHOP38
Performance
/seller/performance
ডেলিভারি সময়, বাতিল হার, রিটার্ন হার, রেটিং, উন্নতির পরামর্শ
Score Cards, Metric Targets
TP270SHOP39
Team
/seller/team
স্টাফ আমন্ত্রণ, Role (Scoped)
Member Table, Role Select
TP271SHOP40
Payouts
/balance/payouts?source=shop
পেআউট ও আয় (Balance Hub-এ)
Balance Card + Statement Table

৩৬.১০.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP272SHOP41
Product Moderation
/admin/shop/products
নতুন / রিপোর্ট-করা পণ্য, নীতি-ভঙ্গ, অনুমোদন / প্রত্যাখ্যান
Queue Table + Filter + Bulk Action, Preview
TP273SHOP42
Categories & Attributes
/admin/shop/categories
ক্যাটাগরি গাছ, Attribute সেট, কমিশন হার
Tree + Attribute Form
TP274SHOP43
Seller Applications
/admin/shop/applications
আবেদন, নথি যাচাই, অনুমোদন
Queue Table + Filter + Bulk Action
TP275SHOP44
Seller Management
/admin/shop/sellers
তালিকা, সাসপেন্ড, কমিশন বদল, Performance
Table + Detail Panel, Suspend
TP276SHOP45
Orders Overview
/admin/shop/orders
সব অর্ডার, ফিল্টার, হস্তক্ষেপ
Table + Filter, Status Chips
TP277SHOP46
Disputes Center
/admin/shop/disputes
মধ্যস্থতা সারি, Evidence, সিদ্ধান্ত, SLA
Case Table, Evidence Panel, SLA
TP278SHOP47
Refund Approvals
/admin/shop/refunds
সীমার ওপরে Refund, দ্বিতীয় অনুমোদন
Queue Table + Filter + Bulk Action
TP279SHOP48
Fees & Commission
/admin/shop/fees
কমিশন কনফিগ, ফি নিয়ম
Rule Table, Version, Effective Date
TP280SHOP49
Campaigns & Coupons
/admin/shop/campaigns
প্ল্যাটফর্ম ক্যাম্পেইন, Flash sale, কুপন
Campaign Table, Budget Cap
TP281SHOP50
Homepage CMS
/admin/shop/homepage
ব্যানার, Rail, ক্রম, সময়সূচি
Block Editor, Preview, Schedule
TP282SHOP51
Shipping Carriers
/admin/shop/carriers
ক্যারিয়ার সংযোগ, রেট, ট্র্যাকিং ইন্টিগ্রেশন
Carrier Table, Rate Test
TP283SHOP52
Order Fraud Review
/admin/shop/fraud
ঝুঁকি স্কোর, হোল্ড করা অর্ডার, কার্যক্রম
Risk Table, Signals Panel, Hold/Release
TP284SHOP53
Reviews Moderation
/admin/shop/reviews
ভুয়া / আপত্তিকর রিভিউ, সরানো
Queue Table + Filter + Bulk Action
TP285SHOP54
Tax Config
/admin/shop/tax
অঞ্চলভিত্তিক কর নিয়ম
Rule Table (Country অনুযায়ী)

৩৬.১১ মডিউল ৫ — জব মার্কেটপ্লেস (Jobs ও Gigs)
৩৬.১১.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP286JOB01
Jobs Home
/jobs
বড় সার্চ, Recommended, ক্যাটাগরি, জনপ্রিয় কোম্পানি, Smart filters, Search Bar, Categories
বড় সার্চ + Smart Filters
TP287JOB02
Job Search
/jobs/search
ফলাফল + Preview pane (Master-detail), ফিল্টার (ধরন, অভিজ্ঞতা, বেতন, রিমোট, তারিখ), সংরক্ষিত সার্চ (লগইনে), Results, Job Preview Pane
Desktop: Master-Detail (দুই কলাম)
TP288JOB03
Job Detail
/jobs/[slug]
শিরোনাম, কোম্পানি, বেতন (যদি থাকে), বিবরণ, প্রয়োজনীয়তা, সুবিধা, Apply (Sticky), Save, Share, সম্পর্কিত চাকরি, Structured data (JobPosting), Description, Company
Sticky Apply
TP289JOB04
Company Page
/jobs/company/[slug]
পরিচিতি, সংস্কৃতি, খোলা পদ, লোকেশন, Follow
Cover, About, Open Jobs, Reviews
TP290JOB05
SEO: Category / Location
/jobs/c/[cat], /jobs/in/[city]
তালিকা, গড় বেতন, ফিল্টার
Landing List, Filter Chips, Breadcrumb
TP291JOB06
Salary Insights
/jobs/salaries
পদ অনুযায়ী বেতনের পরিসর, ট্রেন্ড
Range Chart, Filter, Source Note
TP292JOB07
For Employers
/jobs/employers
সুবিধা, প্ল্যান ও মূল্য, Post a job CTA
Value Cards, Pricing Teaser, Post Job CTA
TP293JOB08
Gigs Home
/gigs
ক্যাটাগরি, জনপ্রিয় Gig, ফ্রিল্যান্সার
Category Cards, Search, Top Sellers
TP294JOB09
Gig Detail
/gigs/[slug]
প্যাকেজ (Basic / Standard / Pro), বিবরণ, রিভিউ, ফ্রিল্যান্সার, Order
Gallery, Package Tabs (Basic/Std/Premium), Sticky Order
TP295JOB10
Talent Profile
/talent/[username]
দক্ষতা, পোর্টফোলিও, রিভিউ, Hire / Message
Header, Portfolio, Reviews, Contact CTA

৩৬.১১.২ ইউজার (প্রার্থী / ক্রেতা) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP296JOB11
Apply Flow
/jobs/[slug]/apply
ধাপ: Resume → প্রশ্ন → পর্যালোচনা → জমা; Stepper, Draft সংরক্ষণ, Questions, Review
Stepper
TP297JOB12
My Applications
/jobs/me/applications
স্ট্যাটাস ট্যাব (Applied / Viewed / Interview / Offer / Rejected), Status badge, Status Tabs
Status Badge
TP298JOB13
Application Detail
/jobs/me/applications/[id]
টাইমলাইন, বার্তা, Withdraw
Status Timeline, Message Thread
TP299JOB14
Saved Jobs
/jobs/me/saved
সংরক্ষিত চাকরি, মেয়াদ সতর্কতা
Card List, Remove, Alert Toggle
TP300JOB15
Job Alerts
/jobs/me/alerts
সংরক্ষিত সার্চ, ফ্রিকোয়েন্সি, চ্যানেল
Alert Cards, Frequency Select
TP301JOB16
Resume Builder
/jobs/me/resume
সেকশন সম্পাদক, লাইভ প্রিভিউ (Split), টেমপ্লেট, PDF Export, Live Preview
Split Editor
TP302JOB17
My Job Profile
/jobs/me/profile
দক্ষতা, অভিজ্ঞতা, শিক্ষা, পোর্টফোলিও, পছন্দ, দৃশ্যমানতা (Recruiter-দের কাছে)
Section Cards, Completeness Meter
TP303JOB18
Recommended
/jobs/me/recommended
AI-মিল চাকরি, মিলের কারণ, “আগ্রহ নেই”
Match % Badge, Dismiss
TP304JOB19
Interviews
/jobs/me/interviews
সময়সূচি, যোগদান লিংক, প্রস্তুতির টিপস
Calendar/List, Join Button, Reschedule
TP305JOB20
Assessments
/jobs/me/assessments
পরীক্ষা, সময়, ফল
Timer, Progress, Distraction-free
TP306JOB21
Offers
/jobs/me/offers
অফার বিবরণ, গ্রহণ / প্রত্যাখ্যান / আলোচনা
Offer Card, Accept/Decline Confirm
TP307JOB22
Gig Orders
/gigs/me/orders
ক্রয়কৃত Gig, ডেলিভারি, রিভিশন, রিভিউ
Status Tabs, Delivery Timeline, Chat

৩৬.১১.৩ নিয়োগকারী / ফ্রিল্যান্সার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP308JOB23
Employer Dashboard
/employer
সক্রিয় পদ, নতুন আবেদন, ইন্টারভিউ আজ, মেট্রিক্স
Stat Cards, Pipeline Summary
TP309JOB24
Company Profile
/employer/company
লোগো, বিবরণ, সংস্কৃতি, ছবি, যাচাই স্ট্যাটাস
Live Preview, Branding Form
TP310JOB25
Post a Job
/employer/jobs/new
মৌলিক তথ্য, বিবরণ, প্রয়োজনীয়তা, বেতন, Screening questions, Pipeline ধাপ, প্রিভিউ, প্রকাশ / Boost
Stepper, Template Select, Preview
TP311JOB26
My Jobs
/employer/jobs
স্ট্যাটাস, আবেদন সংখ্যা, মেয়াদ, নবায়ন / বন্ধ
Status Tabs, Table, Row Actions
TP312JOB27
Applicant Pipeline
/employer/jobs/[id]/pipeline
Kanban (Applied → Screen → Interview → Offer → Hired), Drag-and-drop, Bulk action, Kanban Board, Candidates
Drag-and-drop
TP313JOB28
Candidate Profile
/employer/candidates/[id]
Resume, উত্তর, নোট, স্কোর, AI মিল (ব্যাখ্যাসহ), বার্তা
Resume Viewer, Notes, Stage Select
TP314JOB29
Talent Search
/employer/talent
দক্ষতা / লোকেশন ফিল্টার, সংরক্ষিত তালিকা, যোগাযোগ
Filters + Result Cards, Save Search
TP315JOB30
Interview Scheduler
/employer/interviews
ক্যালেন্ডার, সময় প্রস্তাব, লিংক, রিমাইন্ডার
Calendar Grid, Slot Picker, Invite
TP316JOB31
Offers
/employer/offers
অফার তৈরি, পাঠানো, অবস্থা
Offer Form, Template, Status
TP317JOB32
Assessments Builder
/employer/assessments
পরীক্ষা তৈরি, বরাদ্দ, ফল
Question Editor, Preview
TP318JOB33
Team & Roles
/employer/team
রিক্রুটার আমন্ত্রণ, Role, পদ-ভিত্তিক অ্যাক্সেস
Member Table, Role Select
TP319JOB34
Analytics
/employer/analytics
আবেদন উৎস, Time-to-hire, Funnel
Chart + Table
TP320JOB35
Plans & Billing
/employer/billing
প্ল্যান, পোস্ট ক্রেডিট, ইনভয়েস
Plan Cards, Invoice Table
TP321JOB36
Gig Studio
/gigs/studio
Gig তৈরি / সম্পাদনা, অর্ডার, প্রস্তাব, আয় (Balance Hub লিংক)
Gig Editor, Package Form, Preview

৩৬.১১.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP322JOB37
Job Moderation
/admin/jobs/review
স্ক্যাম / ডুপ্লিকেট / নীতি-ভঙ্গ চাকরি, কার্যক্রম
Queue Table + Filter + Bulk Action
TP323JOB38
Company Verification
/admin/jobs/companies
যাচাই অনুরোধ, নথি, ব্যাজ
Document Viewer + Checklist
TP324JOB39
Employer Approvals
/admin/jobs/employers
নতুন নিয়োগকারী, সীমা, সাসপেন্ড
Queue Table + Filter + Bulk Action
TP325JOB40
Reports
/admin/jobs/reports
রিপোর্ট-করা চাকরি / প্রোফাইল, কার্যক্রম
Queue Table + Filter + Bulk Action
TP326JOB41
Taxonomy
/admin/jobs/taxonomy
ক্যাটাগরি, দক্ষতা, পদবি, একীকরণ
Tree + Merge
TP327JOB42
Featured Jobs
/admin/jobs/featured
পিন, ক্রম, সময়সূচি
Sortable List, Schedule
TP328JOB43
AI Match Tuning
/admin/jobs/ai-match
ওজন, বৈষম্য-পরীক্ষা (fairness audit), ফল পর্যালোচনা
Weight Sliders, Preview, Version
TP329JOB44
Scam Detection
/admin/jobs/scams
সন্দেহজনক নিয়োগকারী, পদ্ধতি, ব্লক
Flag Table, Signals, Block
TP330JOB45
Pricing & Plans
/admin/jobs/plans
পোস্ট মূল্য, প্ল্যান, প্রমো
Plan Matrix, Inline Edit
TP331JOB46
Gigs Moderation
/admin/jobs/gigs
Gig রিভিউ, নীতি-ভঙ্গ
Queue Table + Filter + Bulk Action
TP332JOB47
Gig Disputes
/admin/jobs/gig-disputes
মধ্যস্থতা, Evidence, সিদ্ধান্ত
Case Table, Evidence
TP333JOB48
Candidate Data Requests
/admin/jobs/privacy
তথ্য Export / Delete অনুরোধ, সময়সীমা
Request Queue, Deadline Badge

৩৬.১২ মডিউল ৬ — স্টক মিডিয়া (Stock Media)
৩৬.১২.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP334STOCK01
Stock Home
/stock
বড় সার্চ + টাইপ চিপস (ছবি / ভেক্টর / ভিডিও / অডিও / 3D / টেমপ্লেট), Trending, Collections, Free Picks, Masonry rails, Hero Search
বড় Search Bar + Type Chips; Masonry Rails
TP335STOCK02
Search Results
/stock/search
Masonry / Justified গ্রিড, ফিল্টার (টাইপ, ওরিয়েন্টেশন, রং, লাইসেন্স, AI-তৈরি, মানুষসহ), Hover quick-actions (Save / Download), Sticky filter bar, Masonry Grid, Filters
Justified/Masonry Grid, Hover Quick-actions (Save/Download), Sticky Filter Bar
TP336STOCK03
Category
/stock/c/[slug]
ক্যাটাগরির সেরা ও নতুন অ্যাসেট, ফিল্টার
Masonry Grid, Filter Bar, Breadcrumb
TP337STOCK04
Asset Detail
/stock/a/[id]
বড় প্রিভিউ (ওয়াটারমার্কসহ), License panel, Download CTA, কীওয়ার্ড, নির্মাতা, সমজাতীয়, Collections, “AI-তৈরি” লেবেল (প্রযোজ্য হলে), Sticky download bar (মোবাইল), Large Preview, Similar
বামে প্রিভিউ, ডানে License + CTA; Mobile: Sticky Download Bar
TP338STOCK05
Collection
/stock/collections/[slug]
কিউরেটেড অ্যাসেট, নির্মাতা, Save collection
Header + Masonry Grid, Save All
TP339STOCK06
Contributor Profile
/stock/by/[username]
পোর্টফোলিও, ডাউনলোড সংখ্যা, Follow
Cover, Stats, Portfolio Grid, Follow
TP340STOCK07
Free Picks
/stock/free
বিনামূল্যের অ্যাসেট, শর্ত
Masonry Grid, Free Badge
TP341STOCK08
Pricing / Plans
/stock/pricing
Free / Pro / Team তুলনা, Credit pack, Annual toggle, FAQ, Free vs Pro vs Team
Compare Table, Annual Toggle
TP342STOCK09
Licenses
/stock/licenses
লাইসেন্সের ধরন ও ব্যবহারের নিয়ম, উদাহরণ, সীমা
Compare Table, Use-case Icons
TP343STOCK10
Visual Search
/stock/visual-search
ছবি আপলোড / লিংক, সদৃশ অ্যাসেট, ফিল্টার
Drag-drop Image, Similar Grid
TP344STOCK11
Contribute
/stock/contribute
কীভাবে আয় করবেন, আয়ের হার, নির্দেশিকা, আবেদনের CTA
Value Cards, Steps, Apply CTA

৩৬.১২.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP345STOCK12
Library
/stock/library
Saved, Boards / Folder tree, Downloads, Licenses (Grid + Folder)
Grid + Folder Tree
TP346STOCK13
Download Center
/stock/library/downloads
পুনরায় ডাউনলোড, ফাইল ফরম্যাট বাছাই, ইতিহাস
Table, Re-download, License Link
TP347STOCK14
License Detail
/stock/licenses/[id]
লাইসেন্স সার্টিফিকেট, অ্যাসেট, ব্যবহারের অধিকার, PDF
Certificate Layout, PDF Download
TP348STOCK15
Plan & Credits
/stock/account
বর্তমান প্ল্যান, বাকি ক্রেডিট / ডাউনলোড, ব্যবহারের ইতিহাস, আপগ্রেড
Plan Card, Credit Meter, Top-up
TP349STOCK16
Checkout
/stock/checkout
প্ল্যান / Credit pack / একক অ্যাসেট, কর, পেমেন্ট, রসিদ
Stepper, Order Summary, Minimal Fields
TP350STOCK17
AI Studio
/stock/ai
Prompt, Style, Aspect, ফলাফল, History, ক্রেডিট ব্যবহার, Library-তে সংরক্ষণ, ব্যবহারের নীতি, Results
Split Canvas
TP351STOCK18
Following
/stock/following
অনুসৃত নির্মাতার নতুন কাজ
Creator Cards, New Uploads Feed
TP352STOCK19
Team Workspace
/stock/team
সিট, ভাগ করা Library, লাইসেন্স বরাদ্দ, ব্যবহার রিপোর্ট
Shared Boards, Member Roles
TP353STOCK20
Report Asset
মোডাল
কারণ (কপিরাইট / অনুপযুক্ত / ভুল ট্যাগ), বিবরণ
Bottom Sheet, Reason, Evidence

৩৬.১২.৩ ক্রিয়েটর (কন্ট্রিবিউটর) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP354STOCK21
Contributor Onboarding
/stock/studio/onboarding
শর্ত, পরিচয় / KYC, কর তথ্য, পেআউট পদ্ধতি, নমুনা কাজ
Stepper, Agreement, Tax Form
TP355STOCK22
Contributor Dashboard
/stock/studio
আয়, আপলোড অবস্থা, ডাউনলোড ট্রেন্ড, Insights, Earnings, Uploads, Status
Chart + Table
TP356STOCK23
Upload Wizard
/stock/studio/upload
ধাপ: ফাইল → মেটাডেটা (শিরোনাম, কীওয়ার্ড, AI-সাজেশন) → Release (মডেল / প্রপার্টি) → জমা; Bulk edit, Files → Metadata → Release → Submit
৪ ধাপ Stepper, Bulk Edit
TP357STOCK24
My Portfolio
/stock/studio/assets
Pending / Approved / Rejected, ফিল্টার, Bulk action
Grid + Status Filter, Bulk Edit
TP358STOCK25
Rejection Feedback
/stock/studio/assets/[id]
প্রত্যাখ্যানের কারণ, উদাহরণ, সংশোধন করে পুনরায় জমা
Reason Cards, Fix Tips, Resubmit
TP359STOCK26
Releases
/stock/studio/releases
Release আপলোড, অ্যাসেটের সাথে যুক্ত, যাচাই-অবস্থা
Table + Upload, Asset লিংক
TP360STOCK27
Sales Insights
/stock/studio/insights
ডাউনলোড, শীর্ষ অ্যাসেট, সার্চ টার্ম, দেশ অনুযায়ী
Chart + Table
TP361STOCK28
Royalty Statements
/balance/statements?source=stock
মাসিক রয়্যালটি (Balance Hub-এ)
Month Table, PDF Download
TP362STOCK29
My Collections
/stock/studio/collections
কালেকশন তৈরি, অ্যাসেট যুক্ত, প্রকাশ
Board Grid, Reorder
TP363STOCK30
Contributor Profile Edit
/stock/studio/profile
বায়ো, ছবি, লিংক, দৃশ্যমানতা
Live Preview Form
TP364STOCK31
Learn
/stock/studio/learn
নির্দেশিকা, প্রত্যাখ্যানের সাধারণ কারণ, চাহিদার ট্রেন্ড
Guide Cards, Video Tutorials
TP365STOCK32
Levels
/stock/studio/levels
স্তর, কমিশন হার, পরবর্তী স্তরের শর্ত
Progress Ring, Level Benefits

৩৬.১২.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP366STOCK33
Asset Review Queue
/admin/stock/review
অ্যাসেট প্রিভিউ, মান / কপিরাইট / Release যাচাই, Approve / Reject + কারণ, Bulk, QA নমুনা
Preview Grid, Approve/Reject Keys, Reason Select
TP367STOCK34
Copyright & IP Reports
/admin/stock/ip
DMCA, Takedown, Counter-notice, Repeat infringer
Case Queue, Side-by-side Compare
TP368STOCK35
Similarity & Duplicates
/admin/stock/duplicates
সদৃশ / চুরি সন্দেহ, তুলনা, কার্যক্রম
Match Pairs View, Similarity Score
TP369STOCK36
AI Content Policy
/admin/stock/ai-policy
AI-তৈরি লেবেল, নীতি যাচাই, নিষিদ্ধ বিষয়
Rule Form, Label Preview
TP370STOCK37
Taxonomy & Keywords
/admin/stock/taxonomy
ক্যাটাগরি, কীওয়ার্ড, Synonym
Tree + Bulk Edit
TP371STOCK38
Licensing Config
/admin/stock/licensing
লাইসেন্স ধরন, শর্ত, সংস্করণ
License Matrix, Version
TP372STOCK39
Plans & Credits
/admin/stock/plans
প্ল্যান, Credit pack, মূল্য
Plan Matrix, Inline Edit
TP373STOCK40
Contributor Management
/admin/stock/contributors
স্তর, কমিশন, সাসপেন্ড, KYC
Table + Detail Panel, Level Control
TP374STOCK41
Royalty Runs
/admin/stock/royalties
মাসিক গণনা, পর্যালোচনা, অনুমোদন (Finance)
Run Table, Preview Totals, Approve
TP375STOCK42
Curation
/admin/stock/curation
Featured Collection, Home ক্রম
Drag-drop Collections, Schedule
TP376STOCK43
Search Tuning
/admin/stock/search
Ranking, Synonym, ব্লক
Boost Rules, Test Query
TP377STOCK44
Fraud Review
/admin/stock/fraud
ডাউনলোড অপব্যবহার, অ্যাকাউন্ট শেয়ারিং, কার্যক্রম
Risk Table, Signals Panel

৩৬.১৩ মডিউল ৭ — টুলস (Tools)
৩৬.১৩.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP378TOOL01
Tools Home
/tools
সার্চ, ক্যাটাগরি গ্রিড, জনপ্রিয় টুল, Favorites (লগইনে)
সার্চ + ক্যাটাগরি গ্রিড + Favorites
TP379TOOL02
Category
/tools/c/[slug]
টুল তালিকা, ফিল্টার
Tool Card Grid, Filter, Favorite Star
TP380TOOL03
Tool Page
/tools/[slug]
বামে Input, ডানে Result (মোবাইলে উপরে-নিচে), ব্যবহার সীমা, গোপনীয়তা নোট (ডেটা কীভাবে প্রক্রিয়া হয়), FAQ, সম্পর্কিত টুল, SEO কনটেন্ট
Input বামে, Result ডানে (মোবাইলে উপরে-নিচে)

৩৬.১৩.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP381TOOL04
Favorites
/tools/me/favorites
প্রিয় টুল, ক্রম
Card Grid, Reorder
TP382TOOL05
History
/tools/me/history
সংরক্ষিত ফলাফল, পুনরায় চালানো, মুছে ফেলা
List, Re-run, Clear
TP383TOOL06
Usage & Limits
/tools/me/usage
ব্যবহারের পরিমাণ, প্ল্যান সীমা, আপগ্রেড
Meter, Plan Compare, Upgrade CTA
TP384TOOL07
Presets
/tools/me/presets
সংরক্ষিত ইনপুট সেটিংস
Preset Cards, Apply/Edit

৩৬.১৩.৩ ক্রিয়েটর (টুল ডেভেলপার) পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP385TOOL08
Developer Console
/tools/dev
আমার টুল, স্ট্যাটাস, ব্যবহার, আয়
Stat Cards, Tool List
TP386TOOL09
Create / Edit Tool
/tools/dev/[id]
Manifest, UI schema, Input / Output সংজ্ঞা, Permission ঘোষণা
Form + Schema Editor, Live Preview
TP387TOOL10
Sandbox
/tools/dev/[id]/test
পরীক্ষামূলক চালানো, লগ, ত্রুটি
Split Input/Output, Logs Panel
TP388TOOL11
Submit & Versions
/tools/dev/[id]/versions
পর্যালোচনার জন্য জমা, সংস্করণ ইতিহাস, Rollback
Version Table, Changelog, Submit Stepper
TP389TOOL12
Tool Analytics
/tools/dev/[id]/analytics
ব্যবহার, ত্রুটি হার, রিভিউ
Chart + Table
TP390TOOL13
Dev Docs
/tools/dev/docs
Plugin framework গাইড, উদাহরণ, নীতি
Sidebar TOC, Code Blocks, Search

৩৬.১৩.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP391TOOL14
Tool Registry
/admin/tools
সব টুল, চালু / বন্ধ, Feature flag, সীমা
Table + Status Toggle, Version
TP392TOOL15
Review Queue
/admin/tools/review
জমা-দেওয়া টুলের কোড / আচরণ পর্যালোচনা, অনুমোদন
Queue Table + Filter + Bulk Action
TP393TOOL16
Abuse Monitoring
/admin/tools/abuse
Rate limit লঙ্ঘন, অপব্যবহার প্যাটার্ন, ব্লক
Alert Table, Rate Graph
TP394TOOL17
Categories
/admin/tools/categories
ক্যাটাগরি, ক্রম
Tree + Reorder
TP395TOOL18
Usage Analytics
/admin/tools/analytics
টুল অনুযায়ী ব্যবহার, খরচ
Chart + Table
TP396TOOL19
Limits per Plan
/admin/tools/limits
প্ল্যান অনুযায়ী ব্যবহার সীমা
Matrix Table (Plan × Limit), Inline Edit

৩৬.১৪ বিজ্ঞাপন সিস্টেম (Native Ads ও Boost)
৩৬.১৪.১ গেস্ট / পাবলিক পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP397ADS01
Advertise
/ads
কীভাবে কাজ করে, ফরম্যাট, মূল্য, সফলতার গল্প, শুরু করুন CTA
Hero, Format Cards, Start CTA
TP398ADS02
Ad Formats
/ads/formats
মডিউল অনুযায়ী Ad Card নমুনা (Feed, Quiz, Shop, Jobs, Stock, Blog)
Format Gallery, Preview Mockup
TP399ADS03
Ad Policies
/ads/policies
অনুমোদিত / নিষিদ্ধ বিজ্ঞাপন, ল্যান্ডিং-পেজ নিয়ম
Readable Column, Allowed/Not Allowed উদাহরণ
TP400ADS04
Why This Ad
/ads/why/[id]
কেন দেখানো হচ্ছে, লক্ষ্যবস্তুর ধরন, নিয়ন্ত্রণ
Modal, সংক্ষিপ্ত কারণ, Preferences লিংক

৩৬.১৪.২ ইউজার পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP401ADS05
Ad Preferences
/settings/ads
আগ্রহ সম্পাদনা, বিজ্ঞাপনদাতা লুকানো, ব্যক্তিগতকরণ বন্ধ
Topic Toggles, Reset
TP402ADS06
Report Ad
মোডাল
কারণ, বিবরণ, “এই বিজ্ঞাপন আর দেখাবেন না”
Bottom Sheet, Reason List

৩৬.১৪.৩ বিজ্ঞাপনদাতা পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP403ADS07
Ads Manager
/ads/manager
খরচ, Impressions, Clicks, চলমান ক্যাম্পেইন, সতর্কতা
Summary Cards, Campaign Table, Quick Boost
TP404ADS08
Create Campaign
/ads/manager/new
উদ্দেশ্য, দর্শক, Placement (মডিউল অনুযায়ী), বাজেট ও সময়সূচি, Creative, ফান্ডিং উৎস, পর্যালোচনা
Stepper (Goal → Audience → Budget → Creative → Review), Live Preview
TP405ADS09
Quick Boost
/ads/boost/[type]/[id]
পোস্ট / পণ্য / চাকরি Boost: বাজেট, সময়, আনুমানিক Reach
একটি Screen, Budget Slider, Estimated Reach
TP406ADS10
Campaigns
/ads/manager/campaigns
তালিকা, স্ট্যাটাস, বাজেট ব্যবহার
Status Tabs, Table + Bulk Action
TP407ADS11
Campaign Detail
/ads/manager/campaigns/[id]
Ad set, Ads, পারফরম্যান্স, বিরতি / সম্পাদনা
Chart + Table, Edit Panel
TP408ADS12
Creative Library
/ads/manager/creatives
ছবি / ভিডিও / টেক্সট, অনুমোদন-অবস্থা
Grid, Status Badge, Upload
TP409ADS13
Audiences
/ads/manager/audiences
সংরক্ষিত দর্শক, আকার অনুমান, নিয়ম
Saved Audience Cards, Size Estimate
TP410ADS14
Reports
/ads/manager/reports
Impressions, Clicks, CTR, CPC, Conversions, Spend, Export
Chart + Table, Export, Schedule
TP411ADS15
Billing & Funding
/ads/manager/billing
Service Balance, ইনভয়েস, Top-up (অনুমোদিত হলে)
Balance Card, Top-up, Invoice Table
TP412ADS16
Review Status
/ads/manager/review
প্রত্যাখ্যানের কারণ, সংশোধন, আপিল
Status Timeline, Fix Suggestions
TP413ADS17
Team Access
/ads/manager/team
সহকর্মী আমন্ত্রণ, Role
Member Table, Role Select

৩৬.১৪.৪ অ্যাডমিন পেজ
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP414ADS18
Ads Review Queue
/admin/ads/review
নতুন Creative, নীতি যাচাই, Approve / Reject
Creative Preview + Checklist, Approve/Reject
TP415ADS19
Violations & Appeals
/admin/ads/appeals
নীতি-ভঙ্গ, আপিল, সিদ্ধান্ত
Queue Table + Filter + Bulk Action
TP416ADS20
Auction & Pricing
/admin/ads/pricing
Bid floor, Ad load সীমা (মডিউল অনুযায়ী)
Rule Form, Simulation, Version
TP417ADS21
Placements
/admin/ads/placements
Slot তালিকা, চালু / বন্ধ, ফরম্যাট
Placement Map, Toggle, Frequency Cap
TP418ADS22
House Ads
/admin/ads/house
নিজস্ব বিজ্ঞাপন, সময়সূচি
Campaign Table, Schedule
TP419ADS23
Invalid Traffic
/admin/ads/fraud
অবৈধ ক্লিক / Impression, Refund
Anomaly Chart, Refund Action
TP420ADS24
Advertiser Accounts
/admin/ads/advertisers
তালিকা, সীমা, সাসপেন্ড
Table + Detail Panel, Limits
TP421ADS25
Billing & Limits
/admin/ads/billing
ঋণ-সীমা (শুধু অনুমোদিত চুক্তিতে), ইনভয়েস
Limit Form, Invoice Table
TP422ADS26
Brand Safety
/admin/ads/brand-safety
নিষিদ্ধ ক্যাটাগরি, বিষয়-ভিত্তিক বাদ
Category Toggles, Keyword Block List

৩৬.১৫ Affiliate ও Support পেজ (প্ল্যাটফর্ম-ব্যাপী)
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP423AFF01
Affiliate Program
/affiliate/join
প্রোগ্রামের ব্যাখ্যা, কমিশন হার (Config থেকে), Cookie মেয়াদ, শর্ত, আবেদন বা যোগ দেওয়ার CTA
Hero, Commission Table, Apply CTA
TP424AFF02
Affiliate Dashboard
/affiliate
ক্লিক, কনভার্শন, আয় (Pending / Available), শীর্ষ লিংক, সাম্প্রতিক কার্যক্রম; পেআউট Balance Hub-এ (৩৬.৫)
Stat Cards, Chart, Top Links
TP425AFF03
Affiliate Links
/affiliate/links
মডিউল, পণ্য বা পেজ অনুযায়ী লিংক তৈরি, UTM, QR কোড, কপি / শেয়ার, লিংক বন্ধ করা
Link Table, QR, Copy Button
TP426AFF04
Campaigns & Assets
/affiliate/campaigns
ক্যাম্পেইন তালিকা, প্রচারের সামগ্রী (Banner, ক্যাপশন), পারফরম্যান্স তুলনা
Asset Gallery, Download, Performance
TP427AFF05
Affiliate Reports
/affiliate/reports
Clicks, Conversions, Refund-এ বাদ যাওয়া আয়, তারিখ ফিল্টার, Export
Chart + Table, Date Range, Export
TP428AFF06
Affiliate Terms
/affiliate/terms
নীতি, বিজ্ঞাপন-প্রকাশের নিয়ম, নিষিদ্ধ প্রচার (Spam, Self-referral), সংস্করণ
Readable Column, Do/Don't উদাহরণ
TP429SUP01
Support Home
/support
চলমান টিকিট, নতুন টিকিট, Help Center সার্চ, যোগাযোগের সময় ও উত্তরের আনুমানিক সময়
Search Bar, Open Tickets, New Ticket CTA
TP430SUP02
New Ticket
/support/new
বিষয় ও মডিউল, বার্তা, ফাইল সংযুক্তি, সংশ্লিষ্ট Order / Payout / Report লিংক
সংক্ষিপ্ত ফর্ম, Category Select, File Upload
TP431SUP03
My Tickets
/support/tickets
স্টেটাস (Open / Waiting / Resolved), ফিল্টার, সার্চ
Status Tabs, Search
TP432SUP04
Ticket Detail
/support/tickets/[id]
কথোপকথন, ফাইল, স্টেটাস টাইমলাইন, Reopen, সমাধানের পর রেটিং
Thread, Status Timeline, Reopen/Rate
TP433SUP05
Decision Appeal
/appeals/[id]
কনটেন্ট বা অ্যাকাউন্টের সিদ্ধান্তের কারণ, আপিল ফর্ম, সময়সীমা, ফলাফল
Decision Summary, Appeal Form, Deadline

৩৬.১৬ প্ল্যাটফর্ম অ্যাডমিন কনসোল (স্টাফ)
স্টাফ পেজ আলাদা Admin ডোমেইনে চলে, MFA বাধ্যতামূলক এবং Role অনুযায়ী মেনু বদলায় (সেকশন ২৯)। প্রতিটি স্টাফ অ্যাকশন Audit Log-এ যায়। মডিউল-ভিত্তিক অ্যাডমিন পেজ প্রতিটি মডিউলের চতুর্থ ভাগে আছে; এখানে শুধু প্ল্যাটফর্ম-ব্যাপী পেজ।
পেজ আইডি/সিরিয়াল
পেজ
রুট
যা থাকবে
ডিজাইন নির্দেশনা
TP434ADM01
Admin Home
/admin
Role অনুযায়ী Dashboard, মূল KPI, অপেক্ষমাণ কাজের সারি (Review, Payout, Report, Ticket), সিস্টেম অ্যালার্ট
Role-aware Widgets, Work Queues, Alerts
TP435ADM02
Users
/admin/users
সার্চ ও ফিল্টার (Role, Status, Country, Trust Level), Bulk action, Export
Table + Filter + Bulk Action + Export
TP436ADM03
User Detail
/admin/users/[id]
প্রোফাইল, Role ও Entitlement, ডিভাইস / সেশন, KYC স্টেটাস, Strike ইতিহাস, লেনদেনের সারাংশ, Suspend / Restore, Impersonation (কারণসহ, লগে রেকর্ড)
Tabs (Profile/Roles/Security/Activity), Action Menu
TP437ADM04
Roles & Permissions
/admin/iam/roles
Role তৈরি / সম্পাদনা / নিষ্ক্রিয়, Permission ম্যাপ (module:resource:action), Scope
Role List + Permission Matrix, Version Diff
TP438ADM05
Role Applications
/admin/iam/applications
আবেদনের সারি, যোগ্যতা যাচাই, ডকুমেন্ট, Approve / Reject ও কারণ
Queue Table + Filter + Bulk Action
TP439ADM06
Organizations & Teams
/admin/iam/organizations
প্রতিষ্ঠান, Store ও Company তালিকা, সদস্য ও Scoped Role
Table + Detail Panel
TP440ADM07
Access Review
/admin/iam/review
কার কী Access আছে, মেয়াদোত্তীর্ণ Elevated Access, প্রত্যয়ন বা Revoke
Certify/Revoke Table, Expiry Highlight
TP441ADM08
KYC Review
/admin/kyc
যাচাইয়ের সারি, ডকুমেন্ট, Provider-এর ফলাফল, Tier অনুমোদন / প্রত্যাখ্যান
Document Viewer + Checklist, Decision Buttons
TP442ADM09
Plans & Entitlements
/admin/plans
Free / Plus / Pro / Team প্ল্যান, Entitlement সীমা, মূল্য, Trial ও Coupon
Plan Matrix, Inline Edit
TP443ADM10
Ledger & Reconciliation
/admin/finance/ledger
Double-entry Ledger ভিউ, Daily Reconciliation, অমিল (Break) তালিকা, Source-of-funds Chain
Ledger Table, Break Highlight, Drill-down
TP444ADM11
Payout Approvals
/admin/finance/payouts
সারি, Risk Score, Threshold অনুযায়ী দ্বি-অনুমোদন (Maker-Checker), Hold / Release
Queue + Risk Badge, দ্বি-অনুমোদন
TP445ADM12
Fee Rules
/admin/finance/fees
Module × Category × Level × Plan × Country নিয়ম, কার্যকর তারিখ, সংস্করণ
Rule Table, Effective Date, Version Diff
TP446ADM13
Refunds & Disputes
/admin/finance/disputes
সব মডিউলের বিরোধ, Escrow অবস্থা, Evidence, সিদ্ধান্ত, SLA
Case Table, Evidence Panel, SLA Timer
TP447ADM14
Credits & Reward Budget
/admin/finance/credits
Promotional Credit ইস্যু, Reward Budget Cap, ব্যবহার ও মেয়াদ
Budget Meter, Issue Form, Usage Table
TP448ADM15
Tax & Invoices
/admin/finance/tax
VAT / GST নিয়ম, Tax Form, ইনভয়েস, রিপোর্ট
Rule Table, Invoice List, Export
TP449ADM16
Support Desk
/admin/support
টিকিট সারি, SLA টাইমার, ম্যাক্রো, অ্যাসাইন, Escalation
Inbox Layout, SLA Timer, Macros
TP450ADM17
Trust & Safety
/admin/safety
সব মডিউলের রিপোর্ট একসাথে, Auto-moderation নিয়ম, Child Safety, Spam / Scam সংকেত, Transparency Report
Unified Queue, Severity Filter, Bulk Action
TP451ADM18
Appeals
/admin/appeals
আপিলের সারি, মূল সিদ্ধান্ত, নতুন সিদ্ধান্ত (ভিন্ন Reviewer)
Queue Table + Filter + Bulk Action; মূল সিদ্ধান্ত পাশে
TP452ADM19
DMCA & IP
/admin/legal/dmca
Takedown নোটিশ, Counter-notice, Repeat-infringer তালিকা
Notice Queue, Timeline, Templates
TP453ADM20
CMS
/admin/cms
Banner, Announcement, Static Page, Help Article, সংস্করণ ও প্রকাশের সময়সূচি
Editor + Preview, Schedule, Version
TP454ADM21
Notifications & Campaigns
/admin/notifications
Template, Lifecycle Email / Push, দর্শক, সময়সূচি, ফলাফল
Template Editor, Audience Builder, Schedule
TP455ADM22
Referral & Affiliate Control
/admin/growth
রেফারেল রিওয়ার্ড নিয়ম, Affiliate আবেদন, কমিশন, Self-referral ও Fraud চেক, Payable
Rule Form, Application Queue, Fraud Flags
TP456ADM23
KPI & Gamification
/admin/kpi
KPI সংজ্ঞা ও টার্গেট, Level / Badge / Streak নিয়ম, Leaderboard, Budget Cap
Rule Table, Preview Impact, Budget Cap
TP457ADM24
Config & Feature Flags
/admin/config
Environment অনুযায়ী Config, Feature Flag (Rollout %), Kill switch, পরিবর্তনের ইতিহাস
Key-Value Table, Env Tabs, Rollout Slider, Change Log
TP458ADM25
Module Manager
/admin/modules
মডিউল চালু / বন্ধ, Manifest, Version, নির্ভরতা (সেকশন ২৫)
Module Cards, Toggle + Dependency Warning
TP459ADM26
Localization
/admin/i18n
ভাষা তালিকা, অনুবাদ কী, অনুপস্থিত অনুবাদ, মুদ্রা ও টাইমজোন
Key Table, Missing Filter, Inline Edit
TP460ADM27
Search & Discovery
/admin/search
Synonyms, Pinned ফলাফল, নিষিদ্ধ শব্দ, Index অবস্থা
Synonym Table, Pin Rules, Test Search
TP461ADM28
Analytics & Experiments
/admin/analytics
MRR, GMV, Churn, Take Rate, Cohort, A/B Test ফলাফল
Dashboard Cards, Cohort Chart, A/B Result Table
TP462ADM29
Audit Logs
/admin/audit
অপরিবর্তনীয় লগ, ফিল্টার (স্টাফ / অ্যাকশন / সময়), Export
Immutable Table, Filter, Export
TP463ADM30
Privacy & Data Requests
/admin/privacy
Export / Delete অনুরোধের সারি, Legal Hold, Retention নীতি, Consent রেকর্ড
Request Queue, Deadline Badge, Legal Hold Flag
TP464ADM31
System Health
/admin/system
Service অবস্থা, Queue, Error হার, Incident, Status Page আপডেট
Status Grid, Alert List, Incident Timeline
TP465ADM32
Developer Platform
/admin/developers
API key ও OAuth App, Rate limit, Webhook ব্যর্থতা, অ্যাপ পর্যালোচনা
App Table, Rate Limit Chart, Webhook Failures
TP466ADM33
Staff & Security
/admin/staff
স্টাফ তালিকা, Role, MFA অবস্থা, Time-bound Elevated Access অনুরোধ
Staff Table, MFA Badge, Access Request Queue
