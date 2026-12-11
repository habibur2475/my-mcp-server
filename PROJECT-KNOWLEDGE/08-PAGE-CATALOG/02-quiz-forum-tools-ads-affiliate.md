# Page Catalog — Quiz, Forum, Tools, Ads, Affiliate and Support (Part 2)

> Translation of rows transcribed from source pages 77–102 of the supplied document. IDs and route patterns are preserved. This is a partial catalog installment; module rows not present below are not inferred.

## 1. Quiz — Creator and Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP147QUIZ33 | Quiz Analytics | `/quiz/studio/[id]/analytics` | Attempts, average score, hardest questions, drop-off and time distribution. | Charts and table; heatmap for difficult questions. |
| TP148QUIZ34 | Participants & Results | `/quiz/studio/[id]/results` | Participant list, scores and CSV export. | Table, filters and export. |
| TP149QUIZ35 | Live Host Console | `/quiz/studio/live/[id]` | Control questions, timer and skip; manage participants; show final results. | Control panel, live scoreboard and prominent Next button. |
| TP150QUIZ36 | Collaborators | `/quiz/studio/[id]/team` | Invite co-editors and assign roles. | Member list, role selector and invite action. |
| TP151QUIZ37 | Quiz Earnings | `/balance/earnings?source=quiz` | Quiz-related earnings, displayed in the Balance Hub. | Balance card and breakdown chart. |

### Quiz — Admin / Moderator

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP152QUIZ38 | Quiz Review Queue | `/admin/quiz/review` | Reported/new quizzes; approve, reject and record reason. | Queue table, filters and bulk actions. |
| TP153QUIZ39 | Reported Questions | `/admin/quiz/questions` | Review reports about incorrect answers or inappropriate content; correct or remove questions. | Queue table, filters and bulk actions. |
| TP154QUIZ40 | Categories & Tags | `/admin/quiz/categories` | Category CRUD, ordering and tag merging. | Tree and table; merge/rename actions. |
| TP155QUIZ41 | Daily Quiz Scheduler | `/admin/quiz/daily` | Calendar, schedule quizzes and configure automatic alternatives. | Calendar grid and drag-and-drop slots. |
| TP156QUIZ42 | Anti-cheat Review | `/admin/quiz/cheating` | Review suspicious attempts (e.g. unusual speed or tab changes), invalidate scores and apply restrictions. | Flag table, attempt timeline and decision buttons. |
| TP157QUIZ43 | Leaderboard Control | `/admin/quiz/leaderboards` | Reset policy, disqualification and season management. | Rule form, reset confirmation and audit note. |
| TP158QUIZ44 | XP & Badge Rules | `/admin/quiz/gamification` | XP formulas, create/edit badges and streak rules. | Rule table, version and impact preview. |
| TP159QUIZ45 | Live Events Manager | `/admin/quiz/live` | Create events, manage prize budgets and assign hosts. | Event table/calendar and status controls. |
| TP160QUIZ46 | Featured Quizzes | `/admin/quiz/featured` | Pin quizzes on Home and set display order. | Sortable list and scheduling. |

## 2. Forum

### Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP161FOR01 | Forum Home | `/forum` | Categories and recent threads; pinned/trending content; unanswered teaser; search. | Information-dense list. |
| TP162FOR02 | Category | `/forum/c/[slug]` | Description, thread list and Latest/Top/Unanswered/Solved filters. | Sticky filter bar. |
| TP163FOR03 | Thread | `/forum/t/[slug]` | Question, replies, votes, highlighted accepted/best answer, tags and related threads; login CTA to reply. | Vote rail on the left and highlighted best answer. |
| TP164FOR04 | Tag | `/forum/tag/[tag]` | Tag description, threads and related tags. | Tag header, thread list and Follow action. |
| TP165FOR05 | Unanswered | `/forum/unanswered` | Unanswered threads, age and category filter. | Dense list, age filter and Help CTA. |
| TP166FOR06 | Forum Search | `/forum/search` | Keyword search, tag/category/date/solved-state filters and highlighted results. | Filters and highlighted matches. |
| TP167FOR07 | Member Profile | `/forum/u/[username]` | Reputation, badges, top answers and recent activity. | Karma badge and activity timeline. |
| TP168FOR08 | Top Contributors | `/forum/top` | Weekly, monthly and all-time rankings. | Leaderboard list and period tabs. |
| TP169FOR09 | Rules | `/forum/rules` | Code of conduct, guidance on asking good questions and enforcement stages. | Numbered rules and anchor links. |

### User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP170FOR10 | New Thread | `/forum/new` | Title, Markdown/rich editor, category, tags, related-question suggestions, draft autosave and preview. | Draft autosave and similar-question suggestions. |
| TP171FOR11 | Reply Composer | Within a thread | Editor, quote, image/code blocks and draft. | Inline editor, quote and draft autosave. |
| TP172FOR12 | Thread Actions | Within a thread | Upvote/downvote according to reputation; question author can accept an answer; bookmark, subscribe, report, edit/delete own content. | Overflow menu; confirm destructive actions. |
| TP173FOR13 | Edit History | `/forum/t/[slug]/history` | Version list, diffs and editor identity. | Diff view and version list. |
| TP174FOR14 | My Activity | `/forum/me` | User's threads, replies, votes and drafts. | Timeline and type filter. |
| TP175FOR15 | Subscriptions | `/forum/me/following` | Followed threads/categories/tags and notification rules. | List with unsubscribe and digest settings. |
| TP176FOR16 | Reputation | `/forum/me/reputation` | Karma, threshold-based privileges, badges and activity timeline. | Timeline. |
| TP177FOR17 | Bookmarks | `/forum/me/saved` | Saved threads. | Saved-thread list and folders. |
| TP178FOR18 | Review Queue | `/forum/review` | For trusted users: suggested edits and first-post reviews; approve/reject. | Task cards, Approve/Reject and progress. |

### Category Moderator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP179FOR19 | Category Moderator Panel | `/forum/c/[slug]/mod` | Pin, lock, move, merge and split threads; report queue limited to the moderator's category. | Queue tabs and quick actions. |
| TP180FOR20 | Wiki / Guide Editor | `/forum/c/[slug]/wiki` | Edit category guide and manage versions. | Rich editor, version history and publish. |
| TP181FOR21 | Category Insights | `/forum/c/[slug]/insights` | Active members, response time and unanswered rate. | Chart and table. |

### Admin / Moderator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP182FOR22 | Moderator Dashboard | `/admin/forum` | Report queue, recent activity, warnings, reports, actions and logs. | Table and bulk actions. |
| TP183FOR23 | Reports Queue | `/admin/forum/reports` | Content with context, moderation actions (remove/warn/lock) and logs. | Queue table, filters and bulk actions. |
| TP184FOR24 | Thread Management | `/admin/forum/threads` | Merge, split, move, pin, lock, delete and restore threads. | Table and bulk actions for move/lock/merge. |
| TP185FOR25 | User Sanctions | `/admin/forum/users` | Warning, mute, suspend and ban; duration, reason and appeal. | Case table, duration selector and mandatory reason. |
| TP186FOR26 | Spam Filter Rules | `/admin/forum/spam` | Word/link rules, new-user limits and test runs. | Rule list, test input and hit count. |
| TP187FOR27 | Categories | `/admin/forum/categories` | CRUD, ordering, permissions and moderator assignment. | Tree/reordering and permission panel. |
| TP188FOR28 | Tags | `/admin/forum/tags` | Synonyms, merge and block. | Table with merge/rename. |
| TP189FOR29 | Reputation Rules | `/admin/forum/reputation` | Reputation-point formulas and threshold-based rules. | Rule table and preview. |

## 3. Tools

### Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP378TOOL01 | Tools Home | `/tools` | Search, category grid, popular tools and favorites for signed-in users. | Search, category grid and favorites. |
| TP379TOOL02 | Tool Category | `/tools/c/[slug]` | Tool list and filters. | Tool-card grid, filters and favorite star. |
| TP380TOOL03 | Tool Page | `/tools/[slug]` | Inputs on the left and results on the right (stacked on mobile); usage limits, privacy note explaining data processing, FAQ, related tools and SEO content. | Input left/result right; stack vertically on mobile. |

### User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP381TOOL04 | Favorites | `/tools/me/favorites` | Favorite tools and ordering. | Card grid and reorder. |
| TP382TOOL05 | History | `/tools/me/history` | Saved results, rerun and delete. | List, rerun and clear. |
| TP383TOOL06 | Usage & Limits | `/tools/me/usage` | Usage amount, plan limits and upgrade. | Meter, plan comparison and Upgrade CTA. |
| TP384TOOL07 | Presets | `/tools/me/presets` | Saved input settings. | Preset cards with Apply/Edit. |

### Tool Developer Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP385TOOL08 | Developer Console | `/tools/dev` | My tools, status, usage and earnings. | Stat cards and tool list. |
| TP386TOOL09 | Create / Edit Tool | `/tools/dev/[id]` | Manifest, UI schema, input/output definitions and permission declaration. | Form/schema editor and live preview. |
| TP387TOOL10 | Sandbox | `/tools/dev/[id]/test` | Test execution, logs and errors. | Split input/output and logs panel. |
| TP388TOOL11 | Submit & Versions | `/tools/dev/[id]/versions` | Submit for review, version history and rollback. | Version table, changelog and submission stepper. |
| TP389TOOL12 | Tool Analytics | `/tools/dev/[id]/analytics` | Usage, error rate and reviews. | Chart and table. |
| TP390TOOL13 | Developer Docs | `/tools/dev/docs` | Plugin framework guide, examples and policies. | Sidebar table of contents, code blocks and search. |

### Tools — Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP391TOOL14 | Tool Registry | `/admin/tools` | All tools, enable/disable, feature flags and limits. | Table, status toggle and version. |
| TP392TOOL15 | Review Queue | `/admin/tools/review` | Review submitted tool code/behavior and approve. | Queue table, filters and bulk actions. |
| TP393TOOL16 | Abuse Monitoring | `/admin/tools/abuse` | Rate-limit violations, abuse patterns and blocking. | Alert table and rate graph. |
| TP394TOOL17 | Categories | `/admin/tools/categories` | Categories and ordering. | Tree and reorder. |
| TP395TOOL18 | Usage Analytics | `/admin/tools/analytics` | Usage and cost by tool. | Chart and table. |
| TP396TOOL19 | Limits per Plan | `/admin/tools/limits` | Usage limits by plan. | Plan × limit matrix and inline editing. |

## 4. Advertising System — Native Ads and Boost

### Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP397ADS01 | Advertise | `/ads` | How advertising works, formats, pricing, success stories and start CTA. | Hero, format cards and Start CTA. |
| TP398ADS02 | Ad Formats | `/ads/formats` | Ad-card examples by module (Feed, Quiz, Shop, Jobs, Stock, Blog). | Format gallery and preview mockups. |
| TP399ADS03 | Ad Policies | `/ads/policies` | Allowed/prohibited ads and landing-page rules. | Readable column with allowed/not-allowed examples. |
| TP400ADS04 | Why This Ad | `/ads/why/[id]` | Why the ad is shown, targeting category and controls. | Modal, concise explanation and preferences link. |

### User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP401ADS05 | Ad Preferences | `/settings/ads` | Edit interests, hide advertisers and disable personalization. | Topic toggles and Reset. |
| TP402ADS06 | Report Ad | Modal | Reason, details and “Do not show this ad again”. | Bottom sheet and reason list. |

### Advertiser Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP403ADS07 | Ads Manager | `/ads/manager` | Spend, impressions, clicks, active campaigns and alerts. | Summary cards, campaign table and Quick Boost. |
| TP404ADS08 | Create Campaign | `/ads/manager/new` | Objective, audience, module-based placement, budget/schedule, creative, funding source and review. | Stepper: Goal → Audience → Budget → Creative → Review; live preview. |
| TP405ADS09 | Quick Boost | `/ads/boost/[type]/[id]` | Boost a post/product/job with budget, duration and estimated reach. | Single screen, budget slider and estimated reach. |
| TP406ADS10 | Campaigns | `/ads/manager/campaigns` | Campaign list, status and budget usage. | Status tabs, table and bulk actions. |
| TP407ADS11 | Campaign Detail | `/ads/manager/campaigns/[id]` | Ad sets, ads, performance, pause and edit. | Chart/table and edit panel. |
| TP408ADS12 | Creative Library | `/ads/manager/creatives` | Images/video/text and approval status. | Grid, status badge and upload. |
| TP409ADS13 | Audiences | `/ads/manager/audiences` | Saved audiences, estimated size and rules. | Saved-audience cards and size estimate. |
| TP410ADS14 | Reports | `/ads/manager/reports` | Impressions, clicks, CTR, CPC, conversions, spend and export. | Chart/table, export and scheduling. |
| TP411ADS15 | Billing & Funding | `/ads/manager/billing` | Service Balance, invoices and top-up if approved. | Balance card, top-up and invoice table. |
| TP412ADS16 | Review Status | `/ads/manager/review` | Rejection reason, correction and appeal. | Status timeline and fix suggestions. |
| TP413ADS17 | Team Access | `/ads/manager/team` | Invite colleagues and assign roles. | Member table and role selector. |

### Ads — Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP414ADS18 | Ads Review Queue | `/admin/ads/review` | Review new creative against policy; approve/reject. | Creative preview, checklist and Approve/Reject. |
| TP415ADS19 | Violations & Appeals | `/admin/ads/appeals` | Policy violations, appeals and decisions. | Queue table, filters and bulk actions. |
| TP416ADS20 | Auction & Pricing | `/admin/ads/pricing` | Bid floor and module-specific ad-load limits. | Rule form, simulation and version. |
| TP417ADS21 | Placements | `/admin/ads/placements` | Slot list, enable/disable and formats. | Placement map, toggle and frequency cap. |
| TP418ADS22 | House Ads | `/admin/ads/house` | Internal ads and scheduling. | Campaign table and schedule. |
| TP419ADS23 | Invalid Traffic | `/admin/ads/fraud` | Invalid clicks/impressions and refunds. | Anomaly chart and refund action. |
| TP420ADS24 | Advertiser Accounts | `/admin/ads/advertisers` | Advertiser list, limits and suspension. | Table, detail panel and limits. |
| TP421ADS25 | Billing & Limits | `/admin/ads/billing` | Credit limits only under approved agreements, and invoices. | Limit form and invoice table. |
| TP422ADS26 | Brand Safety | `/admin/ads/brand-safety` | Prohibited categories and topic exclusions. | Category toggles and keyword block list. |

## 5. Affiliate and Support — Platform-wide

### Affiliate Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP423AFF01 | Affiliate Program | `/affiliate/join` | Program explanation, commission rate from configuration, cookie duration, terms and application/join CTA. | Hero, commission table and Apply CTA. |
| TP424AFF02 | Affiliate Dashboard | `/affiliate` | Clicks, conversions, earnings (Pending/Available), top links and recent activity; payout is handled in Balance Hub. | Stat cards, chart and top links. |
| TP425AFF03 | Affiliate Links | `/affiliate/links` | Create links for modules/products/pages; UTM, QR, copy/share and disable links. | Link table, QR and Copy button. |
| TP426AFF04 | Campaigns & Assets | `/affiliate/campaigns` | Campaign list, promotional assets (banners/captions) and performance comparison. | Asset gallery, download and performance. |
| TP427AFF05 | Affiliate Reports | `/affiliate/reports` | Clicks, conversions, earnings excluded due to refunds, date filters and export. | Chart/table, date range and export. |
| TP428AFF06 | Affiliate Terms | `/affiliate/terms` | Policies, advertising disclosure rules, prohibited promotion (spam/self-referral) and version. | Readable column with Do/Don't examples. |

### Support Pages — Transcribed Row

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP429SUP01 | Support Home | `/support` | Open tickets, create a new ticket, Help Center search, contact hours and estimated response time. | Search bar, open tickets and New Ticket CTA. |

## Coverage and Source Notes

- This installment covers transcribed IDs TP147–TP189 and TP378–TP429.
- The source pages for TP190–TP377 and TP430 onward are not included here; they must be read and translated before claiming complete catalog coverage.
- The source specifies configurable values and conditional approvals in several places. A page being listed does not itself approve a feature, payment flow, budget, rate or operational capability for launch.
