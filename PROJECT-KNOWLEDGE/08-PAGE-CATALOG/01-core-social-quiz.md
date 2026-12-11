# Page Catalog — Core Platform, Social and Quiz (Part 1)

> Source: `PROJECT_CONTEXT.md`, internal document version 4.2, last updated 09 Dec 2026. The uploaded filename is `Documentation v4.0.docx`; the internal version label is preserved as recorded in the document.
>
> This file translates the page-catalog rows transcribed from source pages 63–76. Page IDs and route patterns are preserved. The source's TP001–TP005 rows and the Social rows TP091–TP094 are not included in this part because their complete source rows have not yet been transcribed; they must be added from the source rather than inferred.

## 1. Public and Guest Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP006PUB06 | Global Search | `/search` | Search input; tabs for All, People, Posts, Quiz, Products, Jobs, Stock Assets and Tools; filters; recent and trending searches. | Recent and Trending sections; highlight matched terms. |
| TP007PUB07 | Help Center | `/help` | Search, categories, popular questions and a Contact button. | Prominent search bar, category cards and searchable FAQs. |
| TP008PUB08 | Help Article | `/help/[slug]` | Title, step-by-step content, screenshots, helpfulness vote and related articles. | Readable content column, table of contents, helpfulness vote and related links. |
| TP009PUB09 | Contact / Support | `/contact` | Form with subject, message and file attachment; CAPTCHA; response-time information and alternative channels. | Short form, category selector and success confirmation. |
| TP010PUB10 | Terms of Service | `/legal/terms` | Version and effective date, table of contents and version history. | Readable content column, sticky table of contents and version badge. |
| TP011PUB11 | Privacy Policy | `/legal/privacy` | Data collected, purposes, retention, user rights (export/delete) and contact details. | Readable content column, sticky table of contents and version badge. |
| TP012PUB12 | Cookie Policy & Preferences | `/legal/cookies` | Category-based toggles and consent date. | Category toggle panel; Accept All and Save must have equal visual prominence. |
| TP013PUB13 | Community Guidelines | `/legal/community` | Allowed and prohibited conduct, examples, enforcement stages and appeal process. | Rule cards, each with examples. |
| TP014PUB14 | Copyright / DMCA | `/legal/dmca` | Takedown form, counter-notice and repeat-infringer policy. | Step-based form and clearly visible legal notice. |
| TP015PUB15 | Referral Landing | `/invite/[code]` | Inviter's name, explanation of any reward terms and a Sign Up CTA. | Inviter card, one primary Sign Up CTA and reward preview. |
| TP016PUB16 | Status Page | `/status` | Service-by-service status, ongoing incidents, incident history and subscription option. | Service list with status indicators, incident timeline and uptime bar. |
| TP017PUB17 | Sitemap / Robots | `/sitemap.xml`, `/robots.txt` | Module-based sitemap and indexing rules. | Plain XML/text; no UI. |

## 2. Authentication Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP018AUTH01 | Login | `/login` | Email/phone and password; passkey button; social login (e.g. Google, Apple); forgot-password link; registration link; show-password control; inline validation; CAPTCHA when suspicious; generic error messaging to prevent account enumeration; OTP. | Centered card, inline validation and show-password control. |
| TP019AUTH02 | Register | `/register` | Email or phone, first and last name, gender, date of birth, country, password and strength meter, Terms/Privacy consent, age confirmation, optional referral code, social sign-up and CAPTCHA. | Centered card, inline validation, show-password control and strength meter. |
| TP020AUTH03 | Social Callback | `/auth/callback/[provider]` | Loading state; first-time profile-completion flow; failure reason and retry. | Full-screen loader; retry on failure. |
| TP021AUTH04 | Email Verification | `/verify-email` | “Email sent” message, resend with cooldown timer and link to change email. | Code input, resend timer and success state. |
| TP022AUTH05 | Phone / OTP | `/verify-otp` | Six-digit code input, timer, resend and failed-attempt limit. | Six-digit OTP input, auto-advance and resend countdown. |
| TP023AUTH06 | Forgot Password | `/forgot-password` | Email/phone input; always show the same neutral response indicating that instructions have been sent if the account is registered. | One field and neutral confirmation message. |
| TP024AUTH07 | Reset Password | `/reset-password/[token]` | New password and confirmation, strength meter, breached-password warning; revoke all sessions after successful reset. | Strength meter, show-password control and success state leading to Login. |
| TP025AUTH08 | MFA Challenge | `/mfa` | TOTP code or passkey; use-recovery-code option; time-limited trusted-device option. | OTP input, recovery-code link and remember-device toggle. |
| TP026AUTH09 | MFA Setup | `/settings/security/mfa` | Choose passkey or authenticator app; QR code, verification code and display/download of recovery codes. | QR plus manual key, stepper and backup-code step. |
| TP027AUTH10 | Recovery Codes | `/settings/security/recovery` | Remaining codes; generate a new set after step-up authentication; one-time-display warning. | Monospaced code grid, copy/download and warning banner. |
| TP028AUTH11 | Account Recovery | `/recover` | Identity-verification steps when MFA is lost, information about the cooling-off period and support link. | Stepper, identity check and clear risk notice. |
| TP029AUTH12 | New Device Approval | `/auth/device-approve` | New-device information (location and browser) and approve/deny actions. | Device/location card; Approve and Deny have equal prominence. |
| TP030AUTH13 | Re-authentication | `/reauth` | Password/MFA challenge before a sensitive action; explain the action being authorized. | Modal, password/MFA and simple Cancel action. |
| TP031AUTH14 | Organization Invite Accept | `/invite/org/[token]` | Organization name, proposed role and Accept/Decline actions. | Organization card and role summary; Accept/Decline. |
| TP032AUTH15 | Account Locked / Suspended | `/account/status` | Reason, duration, appeal form and support link. | Reason and duration banner, Appeal CTA and support link. |
| TP033AUTH16 | Consent / Policy Update | `/consent` | Summary of new Terms/Privacy; required consent blocks access where legally/product-required. | Summary plus change comparison, Accept CTA and full-text link. |
| TP034AUTH17 | Logout | `/logout` | Confirm logout and offer “log out from all devices”. | Confirmation toast and all-devices option. |

## 3. Onboarding Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP035ONB01 | Welcome | `/onboarding` | Welcome, three-step stepper, Skip, interests, module pinning and tab customization. | Three-step stepper and Skip option. |
| TP036ONB02 | Interests | `/onboarding/interests` | Module-based category chips and minimum selection guidance. | Multi-select chips, minimum-three hint and Skip. |
| TP037ONB03 | Module Pinning | `/onboarding/modules` | Choose which modules appear in the tab bar and reorder them by dragging. | Module-card toggles and tab preview. |
| TP038ONB04 | Follow Suggestions | `/onboarding/follow` | Suggested creators, groups and topics with Follow action. | Profile-card list, Follow All and Skip. |
| TP039ONB05 | Profile Setup | `/onboarding/profile` | Photo, name, username, bio and profile-completion meter. | Avatar upload, inline validation and Skip. |
| TP040ONB06 | Permissions | `/onboarding/permissions` | Explain notification permission and optional location permission. | Request one permission at a time and explain why it is needed. |
| TP041ONB07 | Role Introduction | `/onboarding/roles` | Opportunities to become a Creator, Seller or Instructor, with a “Later” option. | Role cards, benefits checklist and Start CTA. |

## 4. Common User, Account and Platform Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP042USR01 | Universal Home | `/home` | Module switcher, personalized feed/recommendations, daily quiz, streak, next-best action and notification summary. | Module tab bar, mixed cards and skeleton loading. |
| TP043USR02 | Notifications | `/notifications` | Group by date; All/Module/Unread filters; mark all as read; swipe actions. | Unread dot and swipe actions. |
| TP044USR03 | Saved / Bookmarks | `/saved` | Module tabs, collections and remove action. | Grid/list toggle, type filter and collection folders. |
| TP045USR04 | Activity History | `/activity` | Recent activity, filters and delete option. | Timeline, type filter and delete item. |
| TP046USR05 | My Roles & Workspaces | `/roles` | User's role list, dashboard link for each role and application status. | Role-switcher cards and active badge. |
| TP047USR06 | Become a Role | `/become/[role]` | Eligibility checklist, application form, document upload and Pending/Approved/Rejected status with reason. | Role cards, requirements checklist and application stepper. |
| TP048USR07 | Account Settings | `/settings/account` | Name, username, email/phone changes (step-up), language, timezone, currency, privacy, security, notifications, language, theme, tab layout and data settings. | Left navigation and right-side form; on mobile, list-to-detail navigation. |
| TP049USR08 | Profile Settings | `/settings/profile` | Photo, cover image, bio, links and visibility. | Live preview and inline editing. |
| TP050USR09 | Security Settings | `/settings/security` | Change password, MFA, passkeys, active sessions/devices, login alerts and suspicious activity. | Session list; visually separate dangerous actions. |
| TP051USR10 | Privacy Settings | `/settings/privacy` | Profile visibility, block list, hide name from leaderboard and tracking consent. | Toggles with short explanations. |
| TP052USR11 | Notification Settings | `/settings/notifications` | Type-by-channel matrix and quiet hours/digest; security notifications cannot be disabled. | Channel × notification-type matrix of toggles. |
| TP053USR12 | Appearance Settings | `/settings/appearance` | Theme, tab layout, density and font size. | Theme preview and font-size slider. |
| TP054USR13 | Connected Accounts | `/settings/connections` | Social account connections and disconnect actions. | App rows and Revoke button. |
| TP055USR14 | Developer Settings | `/settings/developer` | API keys, webhooks and usage limits, when the user has the required role. | Masked API keys, Copy and rotation confirmation. |
| TP056USR15 | Data & Account Settings | `/settings/data` | Request data export and delete account (step-up plus cooling-off period). | Separate danger zone and confirmation modal. |
| TP057USR16 | Verification / KYC | `/settings/verification` | Verification level (Basic/Full), document upload, status and privacy explanation. | Stepper, document-upload guide and status badge. |
| TP058USR17 | Subscription & Billing | `/billing` | Current plan, upgrade/downgrade, invoices, payment methods and cancellation. | Plan card, invoice table and cancellation confirmation. |
| TP059USR18 | Addresses | `/settings/addresses` | Address list, default address, add and edit. | Address-card list and default badge. |
| TP060USR19 | Referrals | `/referrals` | Personal code/link, invitation status, earned rewards and sharing action. | Share card, progress bar and reward list. |
| TP061USR20 | Quests & Rewards | `/rewards` | Active quests, levels/badges, streak and redeemable benefits. | Quest cards, progress ring and Claim CTA. |
| TP062USR21 | My KPI Dashboard | `/me/performance` | Personal metrics, targets versus achievements, trends, next-best action and rank. | Stat cards, trend chart and goal progress. |

## 5. Balance Hub — Payments and Earnings

> The source requires four balances to remain distinct. Cash and promotional units must not be combined into a single total.

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP063BAL01 | Balance Overview | `/balance` | Four separate balance cards: Promotional Credits, Service Balance, Earnings Payable and Cash Reward; Pending/Available/Reserved states; recent transactions; top-up/withdrawal actions. | Separate four balance cards, filterable list and quick actions. |
| TP064BAL02 | Earnings | `/balance/earnings` | Earnings by source (Blog, Shop, Stock, Affiliate), filters and charts. | Source-breakdown chart and Pending/Available tabs. |
| TP065BAL03 | Promotional Credits | `/balance/credits` | Credit list, expiry, usage rules and eligible spending destinations. | Credit cards, expiry badges and usage list. |
| TP066BAL04 | Service Balance (Ad Budget) | `/balance/service` | Advance, used/remaining amounts, top-up if approved and refund policy. | Balance card, top-up CTA and spend chart. |
| TP067BAL05 | Transactions | `/balance/transactions` | Filterable ledger view, source module, status and receipt download. | Filterable list, type icon and detail drawer. |
| TP068BAL06 | Statements | `/balance/statements` | Monthly/yearly statements in PDF/CSV. | Month selector and PDF download. |
| TP069BAL07 | Payout Methods | `/balance/methods` | Bank/mobile-wallet methods, verification status and cooling-off notice when changing destination. | Method cards, verified badge and add flow. |
| TP070BAL08 | Request Payout | `/balance/payout` | Amount, method, fee, estimated timing, step-up MFA and confirmation. | Stepper, fee preview and confirmation. |
| TP071BAL09 | Payout History | `/balance/payouts` | Requested/In Transit/Paid/Failed status, reason and receipt. | Status-badge table and timeline. |
| TP072BAL10 | Tax & Invoices | `/balance/tax` | Tax forms, invoices and annual summary. | Table with downloads and tax-form status. |
| TP073BAL11 | Refunds & Disputes | `/balance/disputes` | Active disputes, evidence upload, timeline and outcome. | Case cards, status timeline and evidence upload. |

## 6. Social and Messenger

### 6.1 Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP074SOC01 | Public Profile | `/u/[username]` | Cover, avatar, name, bio, follower/post counts, public posts, Follow action (redirects to login), Report and SEO metadata. | Cover plus avatar, public tabs and Follow/Sign Up CTA. |
| TP075SOC02 | Public Post | `/p/[id]` | Full post, author, time, reaction count, readable comments, share and login prompt for interaction. | Single-card layout, Open Graph preview and Login to Interact. |
| TP076SOC03 | Public Page | `/page/[slug]` | Cover, description, public posts, contact information and Follow action. | Cover, About, recent posts and Follow CTA. |
| TP077SOC04 | Public Group | `/g/[slug]` | Name, description, rules, member count, public posts when the group is open and Join action. | Cover, rules, Join CTA and sample posts. |
| TP078SOC05 | Public Event | `/event/[id]` | Title, date/time, venue or online link, organizer and RSVP (requires login). | Event card, date/place and RSVP CTA. |
| TP079SOC06 | Hashtag | `/tag/[tag]` | Top and recent posts for the tag, plus related tags. | Top/Recent tabs and post grid. |
| TP080SOC07 | Social Explore | `/social/explore` | Trending posts, popular creators and topics. | Trending rails and masonry grid. |
| TP081SOC08 | Public Reel | `/reel/[id]` | Video, caption, creator and share action. | Full-screen vertical layout and sign-up prompt. |

### 6.2 User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP082SOC09 | Home Feed | `/social` | Stories rail, composer and text/image/video/poll/link post cards; reactions, comments, share, save and new-post indicator; virtualized list. | Centered 680px feed, virtualized list and optimistic Like interaction. |
| TP083SOC10 | Create Post | `/social/compose` | Text, media upload, audience (Public/Friends/Only me), tags, location, draft autosave and scheduling. | Composer modal, audience selector and draft autosave. |
| TP084SOC11 | Create / View Stories | `/social/stories` | Camera/upload, filters, text, audience list and 24-hour timer. | Full-screen, progress segments and tap navigation. |
| TP085SOC12 | Post Detail | `/p/[id]` | Full post, threaded comments, reaction list, own-post edit/delete, report and comments. | Modal on desktop; full page on mobile. |
| TP086SOC13 | My Profile | `/me` | Cover, avatar, stats and Posts/About/Friends/Photos/Reels tabs; Edit action. | Sticky profile tabs. |
| TP087SOC14 | Friends | `/social/friends` | Requests, suggestions, all friends, search, unfriend and block actions. | Card grid. |
| TP088SOC15 | Followers / Following | `/u/[username]/followers` | Lists, search, remove and unfollow actions. | List with search and Follow toggle. |
| TP089SOC16 | Photos & Albums | `/u/[username]/photos` | Grid, albums, lightbox and tagging. | Photo grid, album cards and lightbox. |
| TP090SOC17 | Reels | `/social/reels` | Full-screen vertical video, Like/Comment/Share, swipe navigation and muted autoplay. | Swipe up/down, muted autoplay and full-screen vertical video. |
| TP095SOC22 | Events | `/social/events` | Upcoming events, user's events, Create Event and RSVP. | Calendar/list toggle and RSVP chips. |
| TP096SOC23 | Messenger Inbox | `/messages` | Conversation list, search, message requests, archived conversations and chat window. | Split view on desktop; list-to-chat on mobile. |
| TP097SOC24 | Messenger Chat | `/messages/[id]` | Messages, files/images/voice, reactions, replies, typing/seen indicators, block and report. | Message-bubble thread, typing indicator and reply/react actions. |
| TP098SOC25 | New Chat / Group Chat | `/messages/new` | Select members, group name and group image. | Recipient-search chips. |
| TP099SOC26 | Chat Settings | `/messages/[id]/info` | Members, mute, media/files, leave and report. | Toggle list; mute/block actions separated as dangerous actions. |
| TP100SOC27 | Call Screen | `/call/[id]` | Voice/video, mute, camera, screen share and end-call action. | Full-screen, prominent End button and network indicator. |
| TP101SOC28 | Report Flow | Modal | Select reason, provide details, optional block and confirm. | Bottom sheet, reason list and two-to-three-step flow. |

> **Source transcription gap:** The Social user-page rows TP091SOC18–TP094SOC21 are not included in this file yet. Their names, routes and requirements must be transcribed from the original source before this catalog section is considered complete.

### 6.3 Creator / Page and Group Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP102SOC29 | Page Manager | `/page/[slug]/manage` | Overview, insights, scheduled posts, inbox, roles and boost controls. | Tab bar, quick post and role list. |
| TP103SOC30 | Page Insights | `/page/[slug]/insights` | Reach, engagement, follower growth, top posts and audience. | Charts plus table and date range. |
| TP104SOC31 | Scheduled Posts | `/social/scheduled` | List, reschedule, cancel and publish now. | Calendar plus list; edit/reschedule actions. |
| TP105SOC32 | Reel Studio | `/social/reels/studio` | Upload, trim, music, caption, cover and drafts. | Timeline editor and preview panel. |
| TP106SOC33 | Group Admin | `/g/[slug]/admin` | Join requests, reported-content queue, rules, member management and insights. | Member table, rules editor and queue tabs. |
| TP107SOC34 | Creator Hub | `/social/creator` | Earnings, follower analytics, content performance and partner program. | Summary cards, earnings chart and tips. |

### 6.4 Admin / Moderator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP108SOC35 | Reports Queue | `/admin/social/reports` | Priority queue, contextual content and actions (remove/warn/suspend), including bulk actions. | Filterable queue table, bulk actions, severity badge and detail drawer. |
| TP109SOC36 | User Moderation | `/admin/social/users/[id]` | History, strikes, restrictions, notes and appeals. | Filterable queue table and sanction dialog; reason is mandatory. |
| TP110SOC37 | Pages & Groups Review | `/admin/social/communities` | List new/suspicious communities, approve or close them. | Review cards with Approve/Reject actions. |
| TP111SOC38 | Hashtag & Trending Control | `/admin/social/trending` | Trending list, block and pin controls. | Trend table with Pin/Block actions. |
| TP112SOC39 | Spam & Bot Detection | `/admin/social/spam` | Suspicious accounts, velocity signals and actions. | Flag table, score badge and bulk actions. |
| TP113SOC40 | Messenger Abuse Reports | `/admin/social/messages` | Reported messages only, handled in a privacy-respecting way, with moderation actions. | Report queue, thread view and escalation. |
| TP114SOC41 | Appeals | `/admin/social/appeals` | Appeal list, original decision and new decision. | Filterable queue table and bulk actions; show original decision alongside appeal. |

## 7. Quiz Module

### 7.1 Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP115QUIZ01 | Quiz Home | `/quiz` | Daily Quiz, categories, trending and featured quizzes, leaderboard teaser, login CTA, categories and streak. | Horizontal rails. |
| TP116QUIZ02 | Daily Quiz | `/quiz/daily` | Today's quiz description, countdown and Start action; guest access may be limited. | Streak banner, prominent Start CTA and countdown. |
| TP117QUIZ03 | Quiz Category | `/quiz/c/[slug]` | Quiz list, difficulty/time/popularity filters and search. | Quiz-card grid, difficulty chips and filter bar. |
| TP118QUIZ04 | Quiz Detail | `/quiz/[slug]` | Title, description, question count, duration, difficulty, rules, rating, creator and Start action. | Clear Start CTA. |
| TP119QUIZ05 | Guest Try | `/quiz/[slug]/try` | Limited sample (3–5 questions), result and prompt to sign up to save the full result. | Minimal play UI and sign-up prompt at the end. |
| TP120QUIZ06 | Public Leaderboard | `/quiz/leaderboard` | Top 100, excluding users who hide their names; category filter and podium. | Top-three podium, list and period tabs. |
| TP121QUIZ07 | Creator Public Profile | `/quiz/by/[username]` | Creator's quizzes, rating and Follow action. | Cover, stats, quiz grid and Follow CTA. |
| TP122QUIZ08 | Shared Result Card | `/quiz/result/share/[id]` | Score, badge and “Try it too” CTA. | Share-ready card, Open Graph image and Try CTA. |
| TP123QUIZ09 | Live Event Info | `/quiz/live/[id]` | Time, prizes, rules and registration (requires login). | Countdown, Join/Remind CTA and rules. |

### 7.2 User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP124QUIZ10 | Quiz Start (Lobby) | `/quiz/[slug]/start` | Rules summary, duration, attempt limit and Start action. | Rules summary, prominent Start CTA and time/count badges. |
| TP125QUIZ11 | Quiz Play | `/quiz/[slug]/play` | One question at a time, options, timer, progress bar, skip/flag, distraction-free layout, autosave and recovery after network interruption. | Minimal, distraction-free UI with large option buttons. |
| TP126QUIZ12 | Result | `/quiz/result/[attemptId]` | Score, rank, duration, correct/incorrect summary, confetti, share, retry and review. | Confetti and answer-by-answer review. |
| TP127QUIZ13 | Answer Review | `/quiz/result/[attemptId]/review` | Correct answer and explanation for each question, user's answer and report-question action. | Answer cards, correct/incorrect indicators and explanation toggle. |
| TP128QUIZ14 | Certificate | `/quiz/certificate/[id]` | Name, quiz, score, date, verification code and PDF download. | Certificate preview and download/share. |
| TP129QUIZ15 | My Attempts | `/quiz/me/history` | All attempts, filters and score trends. | Card list, score badge and retake. |
| TP130QUIZ16 | My Stats | `/quiz/me/stats` | Streak, XP, accuracy, category-level skills and level. | Stat cards and category bar chart. |
| TP131QUIZ17 | Leaderboards | `/quiz/leaderboards` | Global/Category/Friends/Weekly tabs, own rank and top 100. | Top-three podium and list. |
| TP132QUIZ18 | Achievements | `/quiz/me/badges` | Earned/locked badges, requirements and progress. | Badge grid, locked state and progress. |
| TP133QUIZ19 | Bookmarks | `/quiz/me/saved` | Saved quizzes and questions. | Question cards with Remove/Practice actions. |
| TP134QUIZ20 | Challenge a Friend | `/quiz/challenge/[id]` | Choose friend, quiz and compare results. | Friend picker, quiz preview and Send CTA. |
| TP135QUIZ21 | Live Lobby | `/quiz/live/[id]/lobby` | Participant count, countdown, rules, live question and scoreboard. | Real-time animation. |
| TP136QUIZ22 | Live Play | `/quiz/live/[id]/play` | Real-time questions, timer and live scoreboard. | Real-time animation, large timer and four option buttons. |
| TP137QUIZ23 | Live Final | `/quiz/live/[id]/final` | Final rank, prizes and share action. | Podium animation, rank card and share. |

### 7.3 Creator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP138QUIZ24 | Creator Dashboard | `/quiz/studio` | Total attempts, average score, top quizzes, earnings and create-new action. | Stat cards, chart/table and quick create. |
| TP139QUIZ25 | My Quizzes | `/quiz/studio/quizzes` | Draft/Published/Archived quizzes, status and quick actions. | Status tabs, card/table toggle and row actions. |
| TP140QUIZ26 | Quiz Builder — Basics | `/quiz/studio/[id]/edit` | Title, description, cover, category, tags and difficulty. | Left-side steps, right-side form and autosave indicator. |
| TP141QUIZ27 | Quiz Builder — Questions | `/quiz/studio/[id]/questions` | Question list on the left and editor on the right; MCQ, True/False, image, ordering and fill-in-the-blank types; explanations, points and drag-to-reorder. | Left question list and right editor. |
| TP142QUIZ28 | Quiz Builder — Settings | `/quiz/studio/[id]/settings` | Duration, question/option randomization, attempt count, pass score, visibility, optional price and anti-cheat settings. | Grouped toggles and collapsible advanced settings. |
| TP143QUIZ29 | Quiz Preview | `/quiz/studio/[id]/preview` | Player-like preview on mobile/desktop. | Device-frame toggle and Play-as-Player. |
| TP144QUIZ30 | Publish Checklist | `/quiz/studio/[id]/publish` | Validate minimum question count, answer sets and cover; schedule and publish. | Checklist, highlighted blockers and Publish CTA. |
| TP145QUIZ31 | Question Bank | `/quiz/studio/bank` | Saved questions, tags and reuse. | Searchable table, tag filter and bulk add. |
| TP146QUIZ32 | Import / AI Generate | `/quiz/studio/import` | CSV upload, template download and AI question generation; review is mandatory before saving. | Upload/prompt panel and review before save. |

## Translation and Verification Notes

- Page IDs and route patterns are preserved as recorded in the source.
- “KYC”, “MFA”, “OTP”, “Open Graph” and other established technical terms are retained where translating them would reduce precision.
- Conditional capabilities (for example, payout, developer access and AI-generated questions) remain conditional; this catalog does not authorize those features for launch.
- This is Part 1 of the page catalog, not the complete TP001–TP466 catalog. The omitted IDs noted above and all later module/admin pages must be transcribed and translated in subsequent parts.
