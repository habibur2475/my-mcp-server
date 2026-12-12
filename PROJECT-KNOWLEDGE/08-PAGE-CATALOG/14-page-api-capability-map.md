# Page-to-API Capability Map

**Status:** Working derivation from Documentation v4.0 Page Catalog feature descriptions. This is a capability map, not an API specification.

## Rules

- The **Source feature / action excerpt** column reproduces up to the first 500 characters of the Page Catalog feature description (or the page-purpose text where no feature description exists). It is the evidence used to identify the logical API capability; consult the original Page Catalog row for the full text.
- **Logical API owner** is the module/domain boundary; shared and platform-admin pages may depend on multiple domain APIs and must be resolved per page.
- Exact endpoint paths, HTTP methods, request/response schemas, error contracts and generated-client operation IDs are **OPEN** until approved in the API/Event/Webhook Contract Register.
- Do not derive endpoint URLs from UI routes. Do not introduce cross-module database access.
- Action-level permission IDs and resource scopes are maintained in the separate Page/API/Permission/UI-State Traceability Register and canonical permission catalogue. Five source-defined permission IDs have proposed page links only; all require owner approval.

| Page ID | Page name | Logical API owner | Source feature / action excerpt (max 500 chars) | Contract status |
|---|---|---|---|---|
| TP001PUB01 | Landing | Cross-cutting platform APIs; resolve per feature | Hero and Sign Up CTA; showcase grid for eight modules; trending content; creator / seller earning opportunities; social proof; FAQ; footer. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP002PUB02 | Explore | Cross-cutting platform APIs; resolve per feature | Featured content by module (Quiz, Blog, Shop, Jobs, Stock); category chips; sign-in prompt. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP003PUB03 | About | Cross-cutting platform APIs; resolve per feature | Mission, team, values, contact link. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP004PUB04 | Plans / Pricing | Cross-cutting platform APIs; resolve per feature | Free / Plus / Pro / Team comparison, annual toggle, FAQ, CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP005PUB05 | Programs | Cross-cutting platform APIs; resolve per feature | Creator, Seller, Affiliate, and Instructor program explanations, eligibility, earning models, application CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP006PUB06 | Global Search | Cross-cutting platform APIs; resolve per feature | Search input; tabs for All, People, Posts, Quiz, Products, Jobs, Stock Assets and Tools; filters; recent and trending searches. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP007PUB07 | Help Center | Cross-cutting platform APIs; resolve per feature | Search, categories, popular questions and a Contact button. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP008PUB08 | Help Article | Cross-cutting platform APIs; resolve per feature | Title, step-by-step content, screenshots, helpfulness vote and related articles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP009PUB09 | Contact / Support | Cross-cutting platform APIs; resolve per feature | Form with subject, message and file attachment; CAPTCHA; response-time information and alternative channels. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP010PUB10 | Terms of Service | Cross-cutting platform APIs; resolve per feature | Version and effective date, table of contents and version history. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP011PUB11 | Privacy Policy | Cross-cutting platform APIs; resolve per feature | Data collected, purposes, retention, user rights (export/delete) and contact details. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP012PUB12 | Cookie Policy & Preferences | Cross-cutting platform APIs; resolve per feature | Category-based toggles and consent date. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP013PUB13 | Community Guidelines | Cross-cutting platform APIs; resolve per feature | Allowed and prohibited conduct, examples, enforcement stages and appeal process. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP014PUB14 | Copyright / DMCA | Cross-cutting platform APIs; resolve per feature | Takedown form, counter-notice and repeat-infringer policy. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP015PUB15 | Referral Landing | Cross-cutting platform APIs; resolve per feature | Inviter's name, explanation of any reward terms and a Sign Up CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP016PUB16 | Status Page | Cross-cutting platform APIs; resolve per feature | Service-by-service status, ongoing incidents, incident history and subscription option. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP017PUB17 | Sitemap / Robots | Cross-cutting platform APIs; resolve per feature | Module-based sitemap and indexing rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP018AUTH01 | Login | Cross-cutting platform APIs; resolve per feature | Email/phone and password; passkey button; social login (e.g. Google, Apple); forgot-password link; registration link; show-password control; inline validation; CAPTCHA when suspicious; generic error messaging to prevent account enumeration; OTP. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP019AUTH02 | Register | Cross-cutting platform APIs; resolve per feature | Email or phone, first and last name, gender, date of birth, country, password and strength meter, Terms/Privacy consent, age confirmation, optional referral code, social sign-up and CAPTCHA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP020AUTH03 | Social Callback | Cross-cutting platform APIs; resolve per feature | Loading state; first-time profile-completion flow; failure reason and retry. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP021AUTH04 | Email Verification | Cross-cutting platform APIs; resolve per feature | “Email sent” message, resend with cooldown timer and link to change email. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP022AUTH05 | Phone / OTP | Cross-cutting platform APIs; resolve per feature | Six-digit code input, timer, resend and failed-attempt limit. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP023AUTH06 | Forgot Password | Cross-cutting platform APIs; resolve per feature | Email/phone input; always show the same neutral response indicating that instructions have been sent if the account is registered. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP024AUTH07 | Reset Password | Cross-cutting platform APIs; resolve per feature | New password and confirmation, strength meter, breached-password warning; revoke all sessions after successful reset. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP025AUTH08 | MFA Challenge | Cross-cutting platform APIs; resolve per feature | TOTP code or passkey; use-recovery-code option; time-limited trusted-device option. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP026AUTH09 | MFA Setup | Cross-cutting platform APIs; resolve per feature | Choose passkey or authenticator app; QR code, verification code and display/download of recovery codes. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP027AUTH10 | Recovery Codes | Cross-cutting platform APIs; resolve per feature | Remaining codes; generate a new set after step-up authentication; one-time-display warning. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP028AUTH11 | Account Recovery | Cross-cutting platform APIs; resolve per feature | Identity-verification steps when MFA is lost, information about the cooling-off period and support link. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP029AUTH12 | New Device Approval | Cross-cutting platform APIs; resolve per feature | New-device information (location and browser) and approve/deny actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP030AUTH13 | Re-authentication | Cross-cutting platform APIs; resolve per feature | Password/MFA challenge before a sensitive action; explain the action being authorized. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP031AUTH14 | Org Invite Accept | Cross-cutting platform APIs; resolve per feature | Organization name, proposed role and Accept/Decline actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP032AUTH15 | Account Locked / Suspended | Cross-cutting platform APIs; resolve per feature | Reason, duration, appeal form and support link. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP033AUTH16 | Consent / Policy Update | Cross-cutting platform APIs; resolve per feature | Summary of new Terms/Privacy; required consent blocks access where legally/product-required. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP034AUTH17 | Logout | Cross-cutting platform APIs; resolve per feature | Confirm logout and offer “log out from all devices”. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP035ONB01 | Welcome | Cross-cutting platform APIs; resolve per feature | Welcome, three-step stepper, Skip, interests, module pinning and tab customization. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP036ONB02 | Interests | Cross-cutting platform APIs; resolve per feature | Module-based category chips and minimum selection guidance. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP037ONB03 | Modules Pin | Cross-cutting platform APIs; resolve per feature | Choose which modules appear in the tab bar and reorder them by dragging. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP038ONB04 | Follow Suggestions | Cross-cutting platform APIs; resolve per feature | Suggested creators, groups and topics with Follow action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP039ONB05 | Profile Setup | Cross-cutting platform APIs; resolve per feature | Photo, name, username, bio and profile-completion meter. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP040ONB06 | Permissions | Cross-cutting platform APIs; resolve per feature | Explain notification permission and optional location permission. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP041ONB07 | Role Intro | Cross-cutting platform APIs; resolve per feature | Opportunities to become a Creator, Seller or Instructor, with a “Later” option. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP042USR01 | Home (Universal) | Cross-cutting platform APIs; resolve per feature | Module switcher, personalized feed/recommendations, daily quiz, streak, next-best action and notification summary. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP043USR02 | Notifications | Cross-cutting platform APIs; resolve per feature | Group by date; All/Module/Unread filters; mark all as read; swipe actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP044USR03 | Saved / Bookmarks | Cross-cutting platform APIs; resolve per feature | Module tabs, collections and remove action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP045USR04 | Activity History | Cross-cutting platform APIs; resolve per feature | Recent activity, filters and delete option. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP046USR05 | My Roles & Workspaces | Cross-cutting platform APIs; resolve per feature | User's role list, dashboard link for each role and application status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP047USR06 | Become a Role | Cross-cutting platform APIs; resolve per feature | Eligibility checklist, application form, document upload and Pending/Approved/Rejected status with reason. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP048USR07 | Settings — Account | Cross-cutting platform APIs; resolve per feature | Name, username, email/phone changes (step-up), language, timezone, currency, privacy, security, notifications, language, theme, tab layout and data settings. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP049USR08 | Settings — Profile | Cross-cutting platform APIs; resolve per feature | Photo, cover image, bio, links and visibility. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP050USR09 | Settings — Security | Cross-cutting platform APIs; resolve per feature | Change password, MFA, passkeys, active sessions/devices, login alerts and suspicious activity. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP051USR10 | Settings — Privacy | Cross-cutting platform APIs; resolve per feature | Profile visibility, block list, hide name from leaderboard and tracking consent. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP052USR11 | Settings — Notifications | Cross-cutting platform APIs; resolve per feature | Type-by-channel matrix and quiet hours/digest; security notifications cannot be disabled. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP053USR12 | Settings — Appearance | Cross-cutting platform APIs; resolve per feature | Theme, tab layout, density and font size. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP054USR13 | Settings — Connected Accounts | Cross-cutting platform APIs; resolve per feature | Social account connections and disconnect actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP055USR14 | Settings — Developer | Cross-cutting platform APIs; resolve per feature | API keys, webhooks and usage limits, when the user has the required role. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP056USR15 | Settings — Data & Account | Cross-cutting platform APIs; resolve per feature | Request data export and delete account (step-up plus cooling-off period). | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP057USR16 | Verification / KYC | Cross-cutting platform APIs; resolve per feature | Verification level (Basic/Full), document upload, status and privacy explanation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP058USR17 | Subscription & Billing | Cross-cutting platform APIs; resolve per feature | Current plan, upgrade/downgrade, invoices, payment methods and cancellation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP059USR18 | Addresses | Cross-cutting platform APIs; resolve per feature | Address list, default address, add and edit. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP060USR19 | Referrals | Cross-cutting platform APIs; resolve per feature | Personal code/link, invitation status, earned rewards and sharing action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP061USR20 | Quests & Rewards | Cross-cutting platform APIs; resolve per feature | Active quests, levels/badges, streak and redeemable benefits. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP062USR21 | My KPI Dashboard | Cross-cutting platform APIs; resolve per feature | Personal metrics, targets versus achievements, trends, next-best action and rank. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP063BAL01 | Overview | Cross-cutting platform APIs; resolve per feature | Four separate balance cards: Promotional Credits, Service Balance, Earnings Payable and Cash Reward; Pending/Available/Reserved states; recent transactions; top-up/withdrawal actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP064BAL02 | Earnings | Cross-cutting platform APIs; resolve per feature | Earnings by source (Blog, Shop, Stock, Affiliate), filters and charts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP065BAL03 | Promotional Credits | Cross-cutting platform APIs; resolve per feature | Credit list, expiry, usage rules and eligible spending destinations. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP066BAL04 | Service Balance (Ad budget) | Cross-cutting platform APIs; resolve per feature | Advance, used/remaining amounts, top-up if approved and refund policy. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP067BAL05 | Transactions | Cross-cutting platform APIs; resolve per feature | Filterable ledger view, source module, status and receipt download. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP068BAL06 | Statements | Cross-cutting platform APIs; resolve per feature | Monthly/yearly statements in PDF/CSV. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP069BAL07 | Payout Methods | Cross-cutting platform APIs; resolve per feature | Bank/mobile-wallet methods, verification status and cooling-off notice when changing destination. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP070BAL08 | Request Payout | Cross-cutting platform APIs; resolve per feature | Amount, method, fee, estimated timing, step-up MFA and confirmation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP071BAL09 | Payout History | Cross-cutting platform APIs; resolve per feature | Requested/In Transit/Paid/Failed status, reason and receipt. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP072BAL10 | Tax & Invoices | Cross-cutting platform APIs; resolve per feature | Tax forms, invoices and annual summary. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP073BAL11 | Refunds & Disputes | Cross-cutting platform APIs; resolve per feature | Active disputes, evidence upload, timeline and outcome. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP429SUP01 | Support Home | Cross-cutting platform APIs; resolve per feature | Open tickets, create ticket, Help Center search, contact hours, estimated response time. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP430SUP02 | New Ticket | Cross-cutting platform APIs; resolve per feature | Topic and module, message, attachments, related order / payout / report link. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP431SUP03 | My Tickets | Cross-cutting platform APIs; resolve per feature | Open / Waiting / Resolved statuses, filters, search. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP432SUP04 | Ticket Detail | Cross-cutting platform APIs; resolve per feature | Conversation, attachments, status timeline, reopen, post-resolution rating. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP433SUP05 | Decision Appeal | Cross-cutting platform APIs; resolve per feature | Reason for content / account decision, appeal form, deadline, outcome. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP467AUTH18 | Active Sessions & Devices | Cross-cutting platform APIs; resolve per feature | Provider-supported active session/device metadata, last-seen time, revoke actions; disclose visibility limits. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP468AUTH19 | Device Detail / Revoke | Cross-cutting platform APIs; resolve per feature | Device/session details; sign-in history; step-up auth; revoke one/all; no precise location by default. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP469ORG01 | Organization Overview | Cross-cutting platform APIs; resolve per feature | Organization status; teams; pending approvals; scoped role navigation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP470ORG02 | People & Teams | Cross-cutting platform APIs; resolve per feature | Member/employee directory; status; team/manager; scope filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP471ORG03 | Invite & Membership | Cross-cutting platform APIs; resolve per feature | Invitee; minimum role/scope; approved expiry; review; pending/accepted/expired/revoked states. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP472HRMS01 | Employee Record | Cross-cutting platform APIs; resolve per feature | Minimum HR profile; manager/team/employment status; restricted fields; audit; retention. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP473HRMS02 | HR Workflow Inbox | Cross-cutting platform APIs; resolve per feature | Joiner/mover/leaver and leave/request approvals; status; approver; evidence; audit. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP474LMS01 | Learning Catalog | Cross-cutting platform APIs; resolve per feature | Published courses; accessibility/language; filters; enrollment state. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP475LMS02 | Course Detail | Cross-cutting platform APIs; resolve per feature | Version; outcomes; lessons; approved access/price; enrollment CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP476LMS03 | Course Player & Progress | Cross-cutting platform APIs; resolve per feature | Lesson; save/resume; progress; offline/error states. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP477LMS04 | Assessment | Cross-cutting platform APIs; resolve per feature | Versioned questions; attempts; server-side result; retry/appeal rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP478LMS05 | Certificate Detail | Cross-cutting platform APIs; resolve per feature | Issuer; course version; issue/revoke status; verification/download. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP479LMS06 | Instructor Course Studio | Cross-cutting platform APIs; resolve per feature | Draft/version/review/publish; enrollment/earnings only if approved. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP091SOC18 | Groups | social | My groups, discover groups, invitations, create group. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP092SOC19 | Group Page | social | Cover, feed, members, rules, files, About, role-based action bar. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP093SOC20 | Create Group | social | Name, privacy, rules, cover, invitations. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP094SOC21 | Pages | social | Followed pages, discover pages, create page. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP074SOC01 | Public Profile | social | Cover, avatar, name, bio, follower/post counts, public posts, Follow action (redirects to login), Report and SEO metadata. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP075SOC02 | Public Post | social | Full post, author, time, reaction count, readable comments, share and login prompt for interaction. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP076SOC03 | Public Page | social | Cover, description, public posts, contact information and Follow action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP077SOC04 | Public Group | social | Name, description, rules, member count, public posts when the group is open and Join action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP078SOC05 | Public Event | social | Title, date/time, venue or online link, organizer and RSVP (requires login). | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP079SOC06 | Hashtag | social | Top and recent posts for the tag, plus related tags. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP080SOC07 | Social Explore | social | Trending posts, popular creators and topics. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP081SOC08 | Public Reel | social | Video, caption, creator and share action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP082SOC09 | Home Feed | social | Stories rail, composer and text/image/video/poll/link post cards; reactions, comments, share, save and new-post indicator; virtualized list. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP083SOC10 | Create Post | social | Text, media upload, audience (Public/Friends/Only me), tags, location, draft autosave and scheduling. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP084SOC11 | Story Create / View | social | Camera/upload, filters, text, audience list and 24-hour timer. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP085SOC12 | Post Detail | social | Full post, threaded comments, reaction list, own-post edit/delete, report and comments. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP086SOC13 | My Profile | social | Cover, avatar, stats and Posts/About/Friends/Photos/Reels tabs; Edit action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP087SOC14 | Friends | social | Requests, suggestions, all friends, search, unfriend and block actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP088SOC15 | Followers / Following | social | Lists, search, remove and unfollow actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP089SOC16 | Photos & Albums | social | Grid, albums, lightbox and tagging. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP090SOC17 | Reels | social | Full-screen vertical video, Like/Comment/Share, swipe navigation and muted autoplay. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP095SOC22 | Events | social | Upcoming events, user's events, Create Event and RSVP. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP096SOC23 | Messenger — Inbox | social | Conversation list, search, message requests, archived conversations and chat window. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP097SOC24 | Messenger — Chat | social | Messages, files/images/voice, reactions, replies, typing/seen indicators, block and report. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP098SOC25 | New Chat / Group Chat | social | Select members, group name and group image. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP099SOC26 | Chat Settings | social | Members, mute, media/files, leave and report. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP100SOC27 | Call Screen | social | Voice/video, mute, camera, screen share and end-call action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP101SOC28 | Report Flow | social | Select reason, provide details, optional block and confirm. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP102SOC29 | Page Manager | social | Overview, insights, scheduled posts, inbox, roles and boost controls. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP103SOC30 | Page Insights | social | Reach, engagement, follower growth, top posts and audience. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP104SOC31 | Scheduled Posts | social | List, reschedule, cancel and publish now. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP105SOC32 | Reel Studio | social | Upload, trim, music, caption, cover and drafts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP106SOC33 | Group Admin | social | Join requests, reported-content queue, rules, member management and insights. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP107SOC34 | Creator Hub | social | Earnings, follower analytics, content performance and partner program. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP108SOC35 | Reports Queue | social | Priority queue, contextual content and actions (remove/warn/suspend), including bulk actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP109SOC36 | User Moderation | social | History, strikes, restrictions, notes and appeals. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP110SOC37 | Pages & Groups Review | social | List new/suspicious communities, approve or close them. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP111SOC38 | Hashtag & Trending Control | social | Trending list, block and pin controls. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP112SOC39 | Spam & Bot Detection | social | Suspicious accounts, velocity signals and actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP113SOC40 | Messenger Abuse Reports | social | Reported messages only, handled in a privacy-respecting way, with moderation actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP114SOC41 | Appeals | social | Appeal list, original decision and new decision. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP115QUIZ01 | Quiz Home | quiz | Daily Quiz, categories, trending and featured quizzes, leaderboard teaser, login CTA, categories and streak. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP116QUIZ02 | Daily Quiz | quiz | Today's quiz description, countdown and Start action; guest access may be limited. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP117QUIZ03 | Quiz Category | quiz | Quiz list, difficulty/time/popularity filters and search. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP118QUIZ04 | Quiz Detail | quiz | Title, description, question count, duration, difficulty, rules, rating, creator and Start action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP119QUIZ05 | Guest Try | quiz | Limited sample (3–5 questions), result and prompt to sign up to save the full result. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP120QUIZ06 | Public Leaderboard | quiz | Top 100, excluding users who hide their names; category filter and podium. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP121QUIZ07 | Creator Public Profile | quiz | Creator's quizzes, rating and Follow action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP122QUIZ08 | Shared Result Card | quiz | Score, badge and “Try it too” CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP123QUIZ09 | Live Event Info | quiz | Time, prizes, rules and registration (requires login). | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP124QUIZ10 | Quiz Start (Lobby) | quiz | Rules summary, duration, attempt limit and Start action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP125QUIZ11 | Quiz Play | quiz | One question at a time, options, timer, progress bar, skip/flag, distraction-free layout, autosave and recovery after network interruption. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP126QUIZ12 | Result | quiz | Score, rank, duration, correct/incorrect summary, confetti, share, retry and review. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP127QUIZ13 | Answer Review | quiz | Correct answer and explanation for each question, user's answer and report-question action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP128QUIZ14 | Certificate | quiz | Name, quiz, score, date, verification code and PDF download. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP129QUIZ15 | My Attempts | quiz | All attempts, filters and score trends. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP130QUIZ16 | My Stats | quiz | Streak, XP, accuracy, category-level skills and level. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP131QUIZ17 | Leaderboards | quiz | Global/Category/Friends/Weekly tabs, own rank and top 100. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP132QUIZ18 | Achievements | quiz | Earned/locked badges, requirements and progress. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP133QUIZ19 | Bookmarks | quiz | Saved quizzes and questions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP134QUIZ20 | Challenge a Friend | quiz | Choose friend, quiz and compare results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP135QUIZ21 | Live Lobby | quiz | Participant count, countdown, rules, live question and scoreboard. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP136QUIZ22 | Live Play | quiz | Real-time questions, timer and live scoreboard. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP137QUIZ23 | Live Final | quiz | Final rank, prizes and share action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP138QUIZ24 | Creator Dashboard | quiz | Total attempts, average score, top quizzes, earnings and create-new action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP139QUIZ25 | My Quizzes | quiz | Draft/Published/Archived quizzes, status and quick actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP140QUIZ26 | Quiz Builder — Basics | quiz | Title, description, cover, category, tags and difficulty. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP141QUIZ27 | Quiz Builder — Questions | quiz | Question list on the left and editor on the right; MCQ, True/False, image, ordering and fill-in-the-blank types; explanations, points and drag-to-reorder. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP142QUIZ28 | Quiz Builder — Settings | quiz | Duration, question/option randomization, attempt count, pass score, visibility, optional price and anti-cheat settings. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP143QUIZ29 | Quiz Preview | quiz | Player-like preview on mobile/desktop. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP144QUIZ30 | Publish Checklist | quiz | Validate minimum question count, answer sets and cover; schedule and publish. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP145QUIZ31 | Question Bank | quiz | Saved questions, tags and reuse. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP146QUIZ32 | Import / AI Generate | quiz | CSV upload, template download and AI question generation; review is mandatory before saving. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP147QUIZ33 | Quiz Analytics | quiz | Attempts, average score, hardest questions, drop-off and time distribution. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP148QUIZ34 | Participants & Results | quiz | Participant list, scores and CSV export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP149QUIZ35 | Live Host Console | quiz | Control questions, timer and skip; manage participants; show final results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP150QUIZ36 | Collaborators | quiz | Invite co-editors and assign roles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP151QUIZ37 | Quiz Earnings | quiz | Quiz-related earnings, displayed in the Balance Hub. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP152QUIZ38 | Quiz Review Queue | quiz | Reported/new quizzes; approve, reject and record reason. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP153QUIZ39 | Reported Questions | quiz | Review reports about incorrect answers or inappropriate content; correct or remove questions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP154QUIZ40 | Categories & Tags | quiz | Category CRUD, ordering and tag merging. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP155QUIZ41 | Daily Quiz Scheduler | quiz | Calendar, schedule quizzes and configure automatic alternatives. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP156QUIZ42 | Anti-cheat Review | quiz | Review suspicious attempts (e.g. unusual speed or tab changes), invalidate scores and apply restrictions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP157QUIZ43 | Leaderboard Control | quiz | Reset policy, disqualification and season management. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP158QUIZ44 | XP & Badge Rules | quiz | XP formulas, create/edit badges and streak rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP159QUIZ45 | Live Events Manager | quiz | Create events, manage prize budgets and assign hosts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP160QUIZ46 | Featured Quizzes | quiz | Pin quizzes on Home and set display order. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP161FOR01 | Forum Home | forum | Categories and recent threads; pinned/trending content; unanswered teaser; search. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP162FOR02 | Category | forum | Description, thread list and Latest/Top/Unanswered/Solved filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP163FOR03 | Thread | forum | Question, replies, votes, highlighted accepted/best answer, tags and related threads; login CTA to reply. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP164FOR04 | Tag | forum | Tag description, threads and related tags. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP165FOR05 | Unanswered | forum | Unanswered threads, age and category filter. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP166FOR06 | Forum Search | forum | Keyword search, tag/category/date/solved-state filters and highlighted results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP167FOR07 | Member Profile | forum | Reputation, badges, top answers and recent activity. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP168FOR08 | Top Contributors | forum | Weekly, monthly and all-time rankings. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP169FOR09 | Rules | forum | Code of conduct, guidance on asking good questions and enforcement stages. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP170FOR10 | New Thread | forum | Title, Markdown/rich editor, category, tags, related-question suggestions, draft autosave and preview. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP171FOR11 | Reply Composer | forum | Editor, quote, image/code blocks and draft. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP172FOR12 | Thread Actions | forum | Upvote/downvote according to reputation; question author can accept an answer; bookmark, subscribe, report, edit/delete own content. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP173FOR13 | Edit History | forum | Version list, diffs and editor identity. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP174FOR14 | My Activity | forum | User's threads, replies, votes and drafts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP175FOR15 | Subscriptions | forum | Followed threads/categories/tags and notification rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP176FOR16 | Reputation | forum | Karma, threshold-based privileges, badges and activity timeline. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP177FOR17 | Bookmarks | forum | Saved threads. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP178FOR18 | Review Queue | forum | For trusted users: suggested edits and first-post reviews; approve/reject. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP179FOR19 | Category Moderator Panel | forum | Pin, lock, move, merge and split threads; report queue limited to the moderator's category. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP180FOR20 | Wiki / Guide Editor | forum | Edit category guide and manage versions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP181FOR21 | Category Insights | forum | Active members, response time and unanswered rate. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP182FOR22 | Moderator Dashboard | forum | Report queue, recent activity, warnings, reports, actions and logs. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP183FOR23 | Reports Queue | forum | Content with context, moderation actions (remove/warn/lock) and logs. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP184FOR24 | Thread Management | forum | Merge, split, move, pin, lock, delete and restore threads. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP185FOR25 | User Sanctions | forum | Warning, mute, suspend and ban; duration, reason and appeal. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP186FOR26 | Spam Filter Rules | forum | Word/link rules, new-user limits and test runs. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP187FOR27 | Categories | forum | CRUD, ordering, permissions and moderator assignment. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP188FOR28 | Tags | forum | Synonyms, merge and block. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP189FOR29 | Reputation Rules | forum | Reputation-point formulas and threshold-based rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP190FOR30 | Badges | forum | Create / edit badges and define award criteria. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP191FOR31 | Audit Log | forum | Immutable record of moderation actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP192BLOG01 | Blog Home | blog | For You / Following / Latest tabs; topic rail; Editors’ Picks; article cards with title, excerpt, author, and reading time. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP193BLOG02 | Topic | blog | Topic introduction, leading writers, Latest / Top articles, Follow action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP194BLOG03 | Article | blog | Title, author, date, reading time, table of contents, article body, reading progress, reactions, comments, related articles, subscription/paywall CTA, structured data. Paywall uses teaser, fade, and upgrade card. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP195BLOG04 | Author Profile | blog | Bio, articles, series, Follow / Subscribe / Tip, newsletter signup. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP196BLOG05 | Publication | blog | Masthead, sections, writers, About, branding. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP197BLOG06 | Series | blog | Ordered articles, progress, author. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP198BLOG07 | Writers Directory | blog | Search, topics, popular writers. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP199BLOG08 | Blog Search | blog | Keyword search, filters, results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP200BLOG09 | Subscribe / Membership | blog | Tiers, prices, benefits, and checkout handoff. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP201BLOG10 | Partner Program Info | blog | Eligibility, explanation of earnings, application steps. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP202BLOG11 | RSS Feed | blog | Article feed respecting paywall limits. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP203BLOG12 | Following Feed | blog | Articles from followed writers and topics. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP204BLOG13 | Library | blog | Saved items, reading lists, history, highlights, bookmarks. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP205BLOG14 | Reading Lists | blog | List articles, ordering, sharing. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP206BLOG15 | Highlights & Notes | blog | Highlights, notes, and source articles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP207BLOG16 | My Subscriptions | blog | Active subscriptions, renewal, cancellation, receipts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP208BLOG17 | My Responses | blog | User comments; edit and delete. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP209BLOG18 | Article Focus Mode | blog | Distraction-free reading; font and theme controls. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP210BLOG19 | Writer Dashboard | blog | Views, reads, earnings; drafts, scheduled and published stories; quick write. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP211BLOG20 | Stories | blog | Draft / scheduled / published stories, filters, quick actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP212BLOG21 | Editor | blog | Title, body, slash menu, embeds, images, autosave indicator, preview toggle, publishing controls. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP213BLOG22 | Publish Panel | blog | Cover, tags, slug, paywall, schedule, SEO title / description / canonical URL, series. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP214BLOG23 | Series Manager | blog | Create series, add stories, reorder parts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP215BLOG24 | Publication Manager | blog | Masthead, sections, writers, invitations, editorial queue, branding, custom domain. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP216BLOG25 | Stats | blog | Views, reads, read ratio, sources, reader analytics, date range. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP217BLOG26 | Story Stats | blog | Individual story performance, drop-off, referrers. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP218BLOG27 | Earnings | blog | Blog-source earnings; Pending / Available balances and statements in Balance Hub. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP219BLOG28 | Subscribers & Newsletter | blog | Subscriber list, tiers, broadcast composer, delivery reports. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP220BLOG29 | Membership Tiers | blog | Tier, price, benefits, free / paid content rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP221BLOG30 | Comments Moderation | blog | Comment queue; approve, delete, or block. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP222BLOG31 | Partner Program | blog | Eligibility checklist, application, status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP223BLOG32 | Studio Settings | blog | Profile, default SEO, monetization, embeds, import / export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP224BLOG33 | Content Review | blog | Reported / flagged stories and moderation actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP225BLOG34 | Editors’ Picks Scheduler | blog | Pin, reorder, and schedule featured stories. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP226BLOG35 | Topics Manager | blog | Topic CRUD, merge, featured topics. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP227BLOG36 | Partner Applications | blog | Application queue, eligibility checks, approve / reject. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP228BLOG37 | Copyright / DMCA Queue | blog | Takedowns, counter-notices, repeat infringers. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP229BLOG38 | Earnings Quality Review | blog | Suspicious reads / traffic, earnings holds, clawbacks. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP230BLOG39 | Newsletter Abuse | blog | Spam reports, sending limits, suspensions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP231BLOG40 | Publication Verification | blog | Verification requests and badges. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP232SHOP01 | Shop Home | commerce | Banners, flash-sale countdown, categories, recommendations, trending products, product rails. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP233SHOP02 | Category | commerce | Subcategories, product grid, price / brand / rating / delivery filters, sorting. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP234SHOP03 | Search Results | commerce | Results, filters, search suggestions. Desktop filters on left; mobile filters in bottom sheet. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP235SHOP04 | Product Detail | commerce | Gallery, price, discount, size / color variants, stock, cart / buy actions, estimated delivery, description, specs, reviews, Q&A, related products, seller card, structured data. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP236SHOP05 | Product Reviews | commerce | Rating distribution, filters, photo reviews, helpful votes. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP237SHOP06 | Seller Store | commerce | Banner, description, products, rating, policies, Follow. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP238SHOP07 | Brand Page | commerce | Brand description and products. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP239SHOP08 | Deals | commerce | Active offers, countdown, category filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP240SHOP09 | Compare | commerce | Side-by-side products and specification differences. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP241SHOP10 | Cart (Guest) | commerce | Items, quantities, coupon, summary, live total, checkout according to login / guest-checkout policy. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP242SHOP11 | Track Order | commerce | Order number plus email / phone; status timeline. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP243SHOP12 | Policies | commerce | Shipping, returns, refunds, warranty policies. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP244SHOP13 | Checkout | commerce | Four steps: Address → Delivery → Payment → Review; progress, minimal fields, coupon, totals, tokenized secure payment. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP245SHOP14 | Order Success | commerce | Order number, summary, estimated delivery, invoice, next steps. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP246SHOP15 | Orders | commerce | Status tabs, search, filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP247SHOP16 | Order Detail | commerce | Status timeline, items, address, payment, PDF invoice, eligible cancellation, return, seller messaging, tracking. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP248SHOP17 | Return / Refund Request | commerce | Select items, reason, photo upload, refund / replacement resolution, pickup, status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP249SHOP18 | Dispute | commerce | Dispute reason, evidence, timeline, mediation outcome. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP250SHOP19 | Write Review | commerce | Rating, text, photo / video, separate product and service ratings. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP251SHOP20 | Wishlist | commerce | Saved products, price-drop alerts, move to cart. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP252SHOP21 | Coupons | commerce | Active / expired coupons, conditions, copy action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP253SHOP22 | Recently Viewed | commerce | Recently viewed products; clear history. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP254SHOP23 | Product Q&A | commerce | Questions, seller / buyer answers, voting. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP255SHOP24 | Seller Dashboard | commerce | Today’s sales, new orders, low-stock alerts, payout summary, performance score, sales / order / product / payout analytics. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP256SHOP25 | Products | commerce | Product list and Draft / Review / Live / Rejected states; quick edit and bulk actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP257SHOP26 | Add / Edit Product | commerce | Basic details, media, variants, price / discount, inventory, shipping, SEO, preview, submit. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP258SHOP27 | Bulk Import | commerce | CSV template, upload, error report. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP259SHOP28 | Inventory | commerce | SKU-level stock, history, low-stock threshold. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP260SHOP29 | Orders | commerce | New / packing / shipped / delivered queues; bulk label printing. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP261SHOP30 | Order Detail | commerce | Items, buyer address, confirmation, packing, shipment creation, tracking, cancellation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP262SHOP31 | Returns & Disputes | commerce | Requests, decisions, evidence, deadlines. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP263SHOP32 | Shipping Settings | commerce | Zones, rates, carriers, preparation time. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP264SHOP33 | Promotions | commerce | Coupons, discount campaigns, flash-sale participation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP265SHOP34 | Reviews & Q&A | commerce | Reviews, replies, reports. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP266SHOP35 | Analytics | commerce | Sales, conversion, top products, traffic sources. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP267SHOP36 | Store Settings | commerce | Store name, banner, policies, holiday mode. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP268SHOP37 | Verification (KYC) | commerce | Business documents, identity, status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP269SHOP38 | Performance | commerce | Delivery time, cancellation / return rates, rating, improvement guidance. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP270SHOP39 | Team | commerce | Invite staff; assign scoped roles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP271SHOP40 | Payouts | commerce | Shop earnings and payouts in Balance Hub. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP272SHOP41 | Product Moderation | commerce | New / reported products, policy violations, approve / reject. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP273SHOP42 | Categories & Attributes | commerce | Category tree, attribute sets, commission rates. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP274SHOP43 | Seller Applications | commerce | Applications, document checks, approvals. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP275SHOP44 | Seller Management | commerce | Seller list, suspension, commission changes, performance. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP276SHOP45 | Orders Overview | commerce | All orders, filters, interventions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP277SHOP46 | Disputes Center | commerce | Mediation queue, evidence, decisions, SLA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP278SHOP47 | Refund Approvals | commerce | Refunds above the configured threshold; second approval. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP279SHOP48 | Fees & Commission | commerce | Commission configuration and fee rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP280SHOP49 | Campaigns & Coupons | commerce | Platform campaigns, flash sales, coupons. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP281SHOP50 | Homepage CMS | commerce | Banners, rails, ordering, scheduling. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP282SHOP51 | Shipping Carriers | commerce | Carrier integrations, rates, tracking integration. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP283SHOP52 | Order Fraud Review | commerce | Risk scores, held orders, actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP284SHOP53 | Reviews Moderation | commerce | Fake / abusive reviews and removal. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP285SHOP54 | Tax Config | commerce | Region-specific tax rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP286JOB01 | Jobs Home | jobs | Prominent search, recommendations, categories, popular companies, smart filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP287JOB02 | Job Search | jobs | Results and preview pane; filters for type, experience, salary, remote status, and date; saved searches for signed-in users. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP288JOB03 | Job Detail | jobs | Title, company, salary when available, description, requirements, benefits, sticky Apply, Save, Share, related jobs, JobPosting structured data. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP289JOB04 | Company Page | jobs | Overview, culture, open roles, location, Follow. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP290JOB05 | SEO: Category / Location | jobs | Job listings, average salary, filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP291JOB06 | Salary Insights | jobs | Salary ranges and trends by role. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP292JOB07 | For Employers | jobs | Benefits, plans and pricing, Post a Job CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP293JOB08 | Gigs Home | jobs | Categories, popular gigs, freelancers. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP294JOB09 | Gig Detail | jobs | Basic / Standard / Pro packages, description, reviews, freelancer profile, order action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP295JOB10 | Talent Profile | jobs | Skills, portfolio, reviews, Hire / Message. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP296JOB11 | Apply Flow | jobs | Resume → questions → review → submit; save draft. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP297JOB12 | My Applications | jobs | Applied / Viewed / Interview / Offer / Rejected status tabs. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP298JOB13 | Application Detail | jobs | Timeline, messages, withdraw action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP299JOB14 | Saved Jobs | jobs | Saved jobs and expiry alerts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP300JOB15 | Job Alerts | jobs | Saved searches, frequency, channels. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP301JOB16 | Resume Builder | jobs | Section editor, live preview, templates, PDF export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP302JOB17 | My Job Profile | jobs | Skills, experience, education, portfolio, preferences, recruiter visibility. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP303JOB18 | Recommended Jobs | jobs | AI-matched jobs, match explanations, “Not interested” action. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP304JOB19 | Interviews | jobs | Schedule, meeting link, preparation tips. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP305JOB20 | Assessments | jobs | Assessments, time limits, results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP306JOB21 | Offers | jobs | Offer details; accept, decline, or negotiate. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP307JOB22 | Gig Orders | jobs | Purchased gigs, delivery, revisions, reviews. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP308JOB23 | Employer Dashboard | jobs | Active jobs, new applications, interviews today, metrics. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP309JOB24 | Company Profile | jobs | Logo, description, culture, photos, verification status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP310JOB25 | Post a Job | jobs | Basic details, description, requirements, salary, screening questions, pipeline stages, preview, publish / boost. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP311JOB26 | My Jobs | jobs | Status, application count, expiry, renew / close. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP312JOB27 | Applicant Pipeline | jobs | Kanban: Applied → Screen → Interview → Offer → Hired; drag and drop; bulk actions; candidates. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP313JOB28 | Candidate Profile | jobs | Resume, answers, notes, score, explainable AI match, messaging. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP314JOB29 | Talent Search | jobs | Skill / location filters, saved lists, contact. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP315JOB30 | Interview Scheduler | jobs | Calendar, proposed times, meeting links, reminders. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP316JOB31 | Offers | jobs | Create and send offers; status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP317JOB32 | Assessments Builder | jobs | Create assessments, assign them, view results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP318JOB33 | Team & Roles | jobs | Invite recruiters; role and job-scoped access. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP319JOB34 | Analytics | jobs | Application sources, time-to-hire, hiring funnel. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP320JOB35 | Plans & Billing | jobs | Plans, job-post credits, invoices. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP321JOB36 | Gig Studio | jobs | Create / edit gigs, orders, proposals, earnings linked to Balance Hub. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP322JOB37 | Job Moderation | jobs | Scam, duplicate, or policy-violating jobs and actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP323JOB38 | Company Verification | jobs | Verification requests, documents, badges. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP324JOB39 | Employer Approvals | jobs | New employers, limits, suspension. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP325JOB40 | Reports | jobs | Reported jobs / profiles and actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP326JOB41 | Taxonomy | jobs | Categories, skills, titles, merging. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP327JOB42 | Featured Jobs | jobs | Pin, reorder, schedule. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP328JOB43 | AI Match Tuning | jobs | Weights, fairness audits, result review. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP329JOB44 | Scam Detection | jobs | Suspicious employers, signals, blocking. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP330JOB45 | Pricing & Plans | jobs | Posting prices, plans, promotions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP331JOB46 | Gigs Moderation | jobs | Gig reviews and policy violations. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP332JOB47 | Gig Disputes | jobs | Mediation, evidence, decisions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP333JOB48 | Candidate Data Requests | jobs | Data export / deletion requests and deadlines. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP334STOCK01 | Stock Home | stock_media | Large search; image / vector / video / audio / 3D / template type chips; trending, collections, free picks. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP335STOCK02 | Search Results | stock_media | Masonry / justified grid; filters for type, orientation, color, license, AI-generated status, and people; Save / Download quick actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP336STOCK03 | Category | stock_media | Featured and new category assets; filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP337STOCK04 | Asset Detail | stock_media | Large watermarked preview, license panel, download CTA, keywords, creator, similar assets, collections, applicable AI-generated label. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP338STOCK05 | Collection | stock_media | Curated assets, creator, save collection. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP339STOCK06 | Contributor Profile | stock_media | Portfolio, download count, Follow. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP340STOCK07 | Free Picks | stock_media | Free assets and applicable terms. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP341STOCK08 | Pricing / Plans | stock_media | Free / Pro / Team comparison, credit packs, annual toggle, FAQ. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP342STOCK09 | Licenses | stock_media | License types, usage rules, examples, restrictions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP343STOCK10 | Visual Search | stock_media | Upload an image or provide a link; find similar assets; filter results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP344STOCK11 | Contribute | stock_media | How contributors earn, royalty rates, guidelines, application CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP345STOCK12 | Library | stock_media | Saved assets, boards / folder tree, downloads, licenses. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP346STOCK13 | Download Center | stock_media | Re-download, choose file format, download history. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP347STOCK14 | License Detail | stock_media | License certificate, asset, usage rights, PDF. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP348STOCK15 | Plan & Credits | stock_media | Current plan, remaining credits / downloads, usage history, upgrade. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP349STOCK16 | Checkout | stock_media | Plan / credit pack / single asset, tax, payment, receipt. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP350STOCK17 | AI Studio | stock_media | Prompt, style, aspect ratio, results, history, credit usage, save to Library, usage policy. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP351STOCK18 | Following | stock_media | New work from followed creators. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP352STOCK19 | Team Workspace | stock_media | Seats, shared Library, license allocation, usage reports. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP353STOCK20 | Report Asset | stock_media | Report reason (copyright / inappropriate / incorrect tags) and details. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP354STOCK21 | Contributor Onboarding | stock_media | Terms, identity / KYC, tax information, payout method, sample work. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP355STOCK22 | Contributor Dashboard | stock_media | Earnings, upload status, download trends, insights. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP356STOCK23 | Upload Wizard | stock_media | File → metadata (title, keywords, AI suggestions) → releases (model / property) → submit; bulk editing. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP357STOCK24 | My Portfolio | stock_media | Pending / Approved / Rejected assets, filters, bulk actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP358STOCK25 | Rejection Feedback | stock_media | Rejection reason, examples, correction and resubmission. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP359STOCK26 | Releases | stock_media | Upload releases, link them to assets, verification status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP360STOCK27 | Sales Insights | stock_media | Downloads, top assets, search terms, countries. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP361STOCK28 | Royalty Statements | stock_media | Monthly royalties in Balance Hub. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP362STOCK29 | My Collections | stock_media | Create collections, add assets, publish. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP363STOCK30 | Contributor Profile Edit | stock_media | Bio, image, links, visibility. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP364STOCK31 | Learn | stock_media | Guidelines, common rejection reasons, demand trends. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP365STOCK32 | Levels | stock_media | Levels, commission rates, next-level requirements. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP366STOCK33 | Asset Review Queue | stock_media | Asset preview, quality / copyright / release checks, approve / reject with reason, bulk review, QA samples. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP367STOCK34 | Copyright & IP Reports | stock_media | DMCA, takedowns, counter-notices, repeat infringers. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP368STOCK35 | Similarity & Duplicates | stock_media | Suspected duplicates / stolen assets, comparison, actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP369STOCK36 | AI Content Policy | stock_media | AI-generated labels, policy checks, prohibited subjects. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP370STOCK37 | Taxonomy & Keywords | stock_media | Categories, keywords, synonyms. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP371STOCK38 | Licensing Config | stock_media | License types, terms, versions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP372STOCK39 | Plans & Credits | stock_media | Plans, credit packs, pricing. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP373STOCK40 | Contributor Management | stock_media | Levels, commissions, suspension, KYC. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP374STOCK41 | Royalty Runs | stock_media | Monthly calculation, review, Finance approval. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP375STOCK42 | Curation | stock_media | Featured collections and homepage ordering. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP376STOCK43 | Search Tuning | stock_media | Ranking, synonyms, blocked terms. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP377STOCK44 | Fraud Review | stock_media | Download abuse, account sharing, actions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP378TOOL01 | Tools Home | tools / shared utility (owner OPEN) | Search, category grid, popular tools, favorites for signed-in users. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP379TOOL02 | Category | tools / shared utility (owner OPEN) | Tool list and filters. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP380TOOL03 | Tool Page | tools / shared utility (owner OPEN) | Inputs on left and results on right (stacked on mobile); usage limits, privacy / data-processing note, FAQ, related tools, SEO content. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP381TOOL04 | Favorites | tools / shared utility (owner OPEN) | Favorite tools and ordering. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP382TOOL05 | History | tools / shared utility (owner OPEN) | Saved results, rerun, clear history. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP383TOOL06 | Usage & Limits | tools / shared utility (owner OPEN) | Usage, plan limits, upgrade. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP384TOOL07 | Presets | tools / shared utility (owner OPEN) | Saved input configurations. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP385TOOL08 | Developer Console | tools / shared utility (owner OPEN) | Developer’s tools, status, usage, earnings. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP386TOOL09 | Create / Edit Tool | tools / shared utility (owner OPEN) | Manifest, UI schema, input / output definitions, permission declarations. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP387TOOL10 | Sandbox | tools / shared utility (owner OPEN) | Test execution, logs, errors. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP388TOOL11 | Submit & Versions | tools / shared utility (owner OPEN) | Submit for review, version history, rollback. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP389TOOL12 | Tool Analytics | tools / shared utility (owner OPEN) | Usage, error rate, reviews. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP390TOOL13 | Developer Docs | tools / shared utility (owner OPEN) | Plugin framework guide, examples, policies. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP391TOOL14 | Tool Registry | tools / shared utility (owner OPEN) | All tools, enable / disable, feature flags, limits. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP392TOOL15 | Review Queue | tools / shared utility (owner OPEN) | Review submitted tool code and behavior; approve. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP393TOOL16 | Abuse Monitoring | tools / shared utility (owner OPEN) | Rate-limit violations, abuse patterns, blocking. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP394TOOL17 | Categories | tools / shared utility (owner OPEN) | Categories and ordering. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP395TOOL18 | Usage Analytics | tools / shared utility (owner OPEN) | Usage and cost by tool. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP396TOOL19 | Limits per Plan | tools / shared utility (owner OPEN) | Usage limits by plan. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP397ADS01 | Advertise | ads | How advertising works, formats, pricing, success stories, start CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP398ADS02 | Ad Formats | ads | Examples of module-specific ad cards: Feed, Quiz, Shop, Jobs, Stock, Blog. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP399ADS03 | Ad Policies | ads | Allowed / prohibited ads and landing-page rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP400ADS04 | Why This Ad | ads | Why an ad is shown, targeting category, controls. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP401ADS05 | Ad Preferences | ads | Edit interests, hide advertisers, disable personalization. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP402ADS06 | Report Ad | ads | Reason, details, “Do not show this ad again” option. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP403ADS07 | Ads Manager | ads | Spend, impressions, clicks, active campaigns, alerts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP404ADS08 | Create Campaign | ads | Objective, audience, module-specific placement, budget / schedule, creative, funding source, review. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP405ADS09 | Quick Boost | ads | Boost a post / product / job; budget, duration, estimated reach. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP406ADS10 | Campaigns | ads | Campaign list, status, budget usage. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP407ADS11 | Campaign Detail | ads | Ad sets, ads, performance, pause / edit. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP408ADS12 | Creative Library | ads | Image / video / text creatives and approval status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP409ADS13 | Audiences | ads | Saved audiences, estimated size, rules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP410ADS14 | Reports | ads | Impressions, clicks, CTR, CPC, conversions, spend, export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP411ADS15 | Billing & Funding | ads | Service balance, invoices, top-up where permitted. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP412ADS16 | Review Status | ads | Rejection reason, corrections, appeal. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP413ADS17 | Team Access | ads | Invite colleagues and assign roles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP414ADS18 | Ads Review Queue | ads | New creatives, policy checks, approve / reject. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP415ADS19 | Violations & Appeals | ads | Policy violations, appeals, decisions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP416ADS20 | Auction & Pricing | ads | Bid floors and module-specific ad-load limits. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP417ADS21 | Placements | ads | Placement slots, enable / disable, formats. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP418ADS22 | House Ads | ads | Internal platform ads and schedules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP419ADS23 | Invalid Traffic | ads | Invalid clicks / impressions and refunds. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP420ADS24 | Advertiser Accounts | ads | Advertiser list, limits, suspension. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP421ADS25 | Billing & Limits | ads | Credit limits only for approved agreements; invoices. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP422ADS26 | Brand Safety | ads | Prohibited categories and topic exclusions. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP423AFF01 | Affiliate Program | affiliate | Program explanation, configured commission rates, cookie duration, terms, application / join CTA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP424AFF02 | Affiliate Dashboard | affiliate | Clicks, conversions, Pending / Available earnings, top links, recent activity; payouts in Balance Hub (§36.5). | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP425AFF03 | Affiliate Links | affiliate | Create links by module, product, or page; UTM, QR, copy / share, disable links. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP426AFF04 | Campaigns & Assets | affiliate | Campaigns and promotional assets (banners, captions); compare performance. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP427AFF05 | Affiliate Reports | affiliate | Clicks, conversions, earnings excluding refunded transactions, date filters, export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP428AFF06 | Affiliate Terms | affiliate | Policies, ad disclosure rules, prohibited promotion (spam, self-referral), version. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP434ADM01 | Admin Home | Owning domain API; platform admin must not bypass domain boundaries | Role-aware dashboard, core KPIs, pending queues (Review, Payout, Report, Ticket), system alerts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP435ADM02 | Users | Owning domain API; platform admin must not bypass domain boundaries | Search / filters (role, status, country, trust level), bulk actions, export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP436ADM03 | User Detail | Owning domain API; platform admin must not bypass domain boundaries | Profile, roles / entitlements, devices / sessions, KYC status, strikes, transaction summary, suspend / restore, logged impersonation with reason. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP437ADM04 | Roles & Permissions | Owning domain API; platform admin must not bypass domain boundaries | Create / edit / deactivate roles; permission mapping using module:resource:action and scope. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP438ADM05 | Role Applications | Owning domain API; platform admin must not bypass domain boundaries | Application queue, eligibility, documents, approve / reject with reason. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP439ADM06 | Organizations & Teams | Owning domain API; platform admin must not bypass domain boundaries | Organizations, stores, companies, members, scoped roles. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP440ADM07 | Access Review | Owning domain API; platform admin must not bypass domain boundaries | Review who has access; certify or revoke expired elevated access. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP441ADM08 | KYC Review | Owning domain API; platform admin must not bypass domain boundaries | Verification queue, documents, provider results, tier approval / rejection. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP442ADM09 | Plans & Entitlements | Owning domain API; platform admin must not bypass domain boundaries | Free / Plus / Pro / Team plans, entitlement limits, pricing, trials, coupons. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP443ADM10 | Ledger & Reconciliation | Owning domain API; platform admin must not bypass domain boundaries | Double-entry ledger, daily reconciliation, discrepancy list, source-of-funds chain. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP444ADM11 | Payout Approvals | Owning domain API; platform admin must not bypass domain boundaries | Queue, risk score, threshold-based dual approval (Maker–Checker), hold / release. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP445ADM12 | Fee Rules | Owning domain API; platform admin must not bypass domain boundaries | Rules by module × category × level × plan × country; effective date and version. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP446ADM13 | Refunds & Disputes | Owning domain API; platform admin must not bypass domain boundaries | Cross-module disputes, escrow status, evidence, decisions, SLA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP447ADM14 | Credits & Reward Budget | Owning domain API; platform admin must not bypass domain boundaries | Issue promotional credits; reward budget cap, usage, expiry. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP448ADM15 | Tax & Invoices | Owning domain API; platform admin must not bypass domain boundaries | VAT / GST rules, tax forms, invoices, reports. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP449ADM16 | Support Desk | Owning domain API; platform admin must not bypass domain boundaries | Ticket queue, SLA timer, macros, assignment, escalation. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP450ADM17 | Trust & Safety | Owning domain API; platform admin must not bypass domain boundaries | Unified cross-module reports, auto-moderation rules, child safety, spam / scam signals, transparency report. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP451ADM18 | Appeals | Owning domain API; platform admin must not bypass domain boundaries | Appeals queue, original decision, new decision by a different reviewer. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP452ADM19 | DMCA & IP | Owning domain API; platform admin must not bypass domain boundaries | Takedown notices, counter-notices, repeat-infringer list. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP453ADM20 | CMS | Owning domain API; platform admin must not bypass domain boundaries | Banners, announcements, static pages, Help articles, versions and publishing schedules. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP454ADM21 | Notifications & Campaigns | Owning domain API; platform admin must not bypass domain boundaries | Templates, lifecycle email / push, audiences, schedules, results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP455ADM22 | Referral & Affiliate Control | Owning domain API; platform admin must not bypass domain boundaries | Referral reward rules, affiliate applications, commissions, self-referral / fraud checks, payable amounts. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP456ADM23 | KPI & Gamification | Owning domain API; platform admin must not bypass domain boundaries | KPI definitions / targets, level / badge / streak rules, leaderboard, budget cap. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP457ADM24 | Config & Feature Flags | Owning domain API; platform admin must not bypass domain boundaries | Environment-specific configuration, rollout percentage, kill switch, change history. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP458ADM25 | Module Manager | Owning domain API; platform admin must not bypass domain boundaries | Enable / disable modules, manifest, version, dependencies (§25). | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP459ADM26 | Localization | Owning domain API; platform admin must not bypass domain boundaries | Languages, translation keys, missing translations, currencies, time zones. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP460ADM27 | Search & Discovery | Owning domain API; platform admin must not bypass domain boundaries | Synonyms, pinned results, blocked terms, index status. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP461ADM28 | Analytics & Experiments | Owning domain API; platform admin must not bypass domain boundaries | MRR, GMV, churn, take rate, cohorts, A/B test results. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP462ADM29 | Audit Logs | Owning domain API; platform admin must not bypass domain boundaries | Immutable logs; filter by staff / action / time; export. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP463ADM30 | Privacy & Data Requests | Owning domain API; platform admin must not bypass domain boundaries | Export / deletion request queue, legal hold, retention policy, consent records. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP464ADM31 | System Health | Owning domain API; platform admin must not bypass domain boundaries | Service status, queues, error rates, incidents, status-page updates. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP465ADM32 | Developer Platform | Owning domain API; platform admin must not bypass domain boundaries | API keys, OAuth apps, rate limits, webhook failures, app reviews. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP466ADM33 | Staff & Security | Owning domain API; platform admin must not bypass domain boundaries | Staff list, roles, MFA status, time-bound elevated-access requests. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP480DEV01 | Developer Apps | Owning domain API; platform admin must not bypass domain boundaries | OAuth/app registrations; scopes; ownership; revoke; later phase. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP481DEV02 | Webhook Endpoints | Owning domain API; platform admin must not bypass domain boundaries | Endpoint; event selection; secret rotation; pause/delete; test event; later phase. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP482DEV03 | Webhook Delivery History | Owning domain API; platform admin must not bypass domain boundaries | Attempt status; redacted response; audited replay; later phase. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |
| TP483ADM34 | Launch Readiness & Compliance | Owning domain API; platform admin must not bypass domain boundaries | Bangladesh/market matrix; owner; evidence; status; reviewer/sign-off; change history; staff MFA. | OPEN — exact OpenAPI operation/method/schema/error contract not yet linked. |

**Coverage:** 483 Page Catalog rows. Page IDs are append-only; TP001–TP466 remain unchanged. Gig marketplace pages remain within Jobs; Buyer is the order-side customer context and Freelancer is a Jobs capability, not a separate module.
