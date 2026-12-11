# Page Catalog — Ads, Affiliate, Support & Platform Admin

Source: §36.14–§36.16 of the supplied project documentation. Page IDs and routes are preserved.

## Native Ads & Boost (TP397–TP422)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP397ADS01 | Advertise | `/ads` | How advertising works, formats, pricing, success stories, start CTA. | Hero; format cards; CTA |
| TP398ADS02 | Ad Formats | `/ads/formats` | Examples of module-specific ad cards: Feed, Quiz, Shop, Jobs, Stock, Blog. | Format gallery; previews |
| TP399ADS03 | Ad Policies | `/ads/policies` | Allowed / prohibited ads and landing-page rules. | Readable column; allowed / prohibited examples |
| TP400ADS04 | Why This Ad | `/ads/why/[id]` | Why an ad is shown, targeting category, controls. | Modal; concise explanation; preferences link |

### User

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP401ADS05 | Ad Preferences | `/settings/ads` | Edit interests, hide advertisers, disable personalization. | Topic toggles; reset |
| TP402ADS06 | Report Ad | Modal | Reason, details, “Do not show this ad again” option. | Bottom sheet; reason list |

### Advertiser

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP403ADS07 | Ads Manager | `/ads/manager` | Spend, impressions, clicks, active campaigns, alerts. | Summary cards; campaign table; quick boost |
| TP404ADS08 | Create Campaign | `/ads/manager/new` | Objective, audience, module-specific placement, budget / schedule, creative, funding source, review. | Goal → Audience → Budget → Creative → Review stepper; live preview |
| TP405ADS09 | Quick Boost | `/ads/boost/[type]/[id]` | Boost a post / product / job; budget, duration, estimated reach. | Single screen; budget slider; estimated reach |
| TP406ADS10 | Campaigns | `/ads/manager/campaigns` | Campaign list, status, budget usage. | Status tabs; table; bulk actions |
| TP407ADS11 | Campaign Detail | `/ads/manager/campaigns/[id]` | Ad sets, ads, performance, pause / edit. | Chart + table; edit panel |
| TP408ADS12 | Creative Library | `/ads/manager/creatives` | Image / video / text creatives and approval status. | Grid; status badge; upload |
| TP409ADS13 | Audiences | `/ads/manager/audiences` | Saved audiences, estimated size, rules. | Saved audience cards; size estimate |
| TP410ADS14 | Reports | `/ads/manager/reports` | Impressions, clicks, CTR, CPC, conversions, spend, export. | Chart + table; export; schedule |
| TP411ADS15 | Billing & Funding | `/ads/manager/billing` | Service balance, invoices, top-up where permitted. | Balance card; top-up; invoice table |
| TP412ADS16 | Review Status | `/ads/manager/review` | Rejection reason, corrections, appeal. | Status timeline; fix suggestions |
| TP413ADS17 | Team Access | `/ads/manager/team` | Invite colleagues and assign roles. | Member table; role selector |

### Ads Admin

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP414ADS18 | Ads Review Queue | `/admin/ads/review` | New creatives, policy checks, approve / reject. | Creative preview + checklist |
| TP415ADS19 | Violations & Appeals | `/admin/ads/appeals` | Policy violations, appeals, decisions. | Queue table; filters; bulk actions |
| TP416ADS20 | Auction & Pricing | `/admin/ads/pricing` | Bid floors and module-specific ad-load limits. | Rule form; simulation; version |
| TP417ADS21 | Placements | `/admin/ads/placements` | Placement slots, enable / disable, formats. | Placement map; toggle; frequency cap |
| TP418ADS22 | House Ads | `/admin/ads/house` | Internal platform ads and schedules. | Campaign table; schedule |
| TP419ADS23 | Invalid Traffic | `/admin/ads/fraud` | Invalid clicks / impressions and refunds. | Anomaly chart; refund action |
| TP420ADS24 | Advertiser Accounts | `/admin/ads/advertisers` | Advertiser list, limits, suspension. | Table + detail panel; limits |
| TP421ADS25 | Billing & Limits | `/admin/ads/billing` | Credit limits only for approved agreements; invoices. | Limit form; invoice table |
| TP422ADS26 | Brand Safety | `/admin/ads/brand-safety` | Prohibited categories and topic exclusions. | Category toggles; keyword block list |

## Affiliate (TP423–TP428)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP423AFF01 | Affiliate Program | `/affiliate/join` | Program explanation, configured commission rates, cookie duration, terms, application / join CTA. | Hero; commission table; Apply CTA |
| TP424AFF02 | Affiliate Dashboard | `/affiliate` | Clicks, conversions, Pending / Available earnings, top links, recent activity; payouts in Balance Hub (§36.5). | Stat cards; chart; top links |
| TP425AFF03 | Affiliate Links | `/affiliate/links` | Create links by module, product, or page; UTM, QR, copy / share, disable links. | Link table; QR; copy |
| TP426AFF04 | Campaigns & Assets | `/affiliate/campaigns` | Campaigns and promotional assets (banners, captions); compare performance. | Asset gallery; download; performance |
| TP427AFF05 | Affiliate Reports | `/affiliate/reports` | Clicks, conversions, earnings excluding refunded transactions, date filters, export. | Chart + table; date range; export |
| TP428AFF06 | Affiliate Terms | `/affiliate/terms` | Policies, ad disclosure rules, prohibited promotion (spam, self-referral), version. | Readable column; do / don’t examples |

## Platform-wide Support (TP429–TP433)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP429SUP01 | Support Home | `/support` | Open tickets, create ticket, Help Center search, contact hours, estimated response time. | Search bar; open tickets; new-ticket CTA |
| TP430SUP02 | New Ticket | `/support/new` | Topic and module, message, attachments, related order / payout / report link. | Short form; category selector; file upload |
| TP431SUP03 | My Tickets | `/support/tickets` | Open / Waiting / Resolved statuses, filters, search. | Status tabs; search |
| TP432SUP04 | Ticket Detail | `/support/tickets/[id]` | Conversation, attachments, status timeline, reopen, post-resolution rating. | Thread; status timeline; reopen / rate |
| TP433SUP05 | Decision Appeal | `/appeals/[id]` | Reason for content / account decision, appeal form, deadline, outcome. | Decision summary; appeal form; deadline |

## Platform Admin Console — Staff (TP434–TP466)

The staff console runs on a separate Admin domain. MFA is mandatory, and menus vary by role (§29). Every staff action is recorded in the Audit Log. Module-specific admin pages appear in each module’s fourth subsection; this list covers only platform-wide administration.

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP434ADM01 | Admin Home | `/admin` | Role-aware dashboard, core KPIs, pending queues (Review, Payout, Report, Ticket), system alerts. | Role-aware widgets; work queues; alerts |
| TP435ADM02 | Users | `/admin/users` | Search / filters (role, status, country, trust level), bulk actions, export. | Table; filters; bulk actions; export |
| TP436ADM03 | User Detail | `/admin/users/[id]` | Profile, roles / entitlements, devices / sessions, KYC status, strikes, transaction summary, suspend / restore, logged impersonation with reason. | Profile / Roles / Security / Activity tabs; action menu |
| TP437ADM04 | Roles & Permissions | `/admin/iam/roles` | Create / edit / deactivate roles; permission mapping using module:resource:action and scope. | Role list; permission matrix; version diff |
| TP438ADM05 | Role Applications | `/admin/iam/applications` | Application queue, eligibility, documents, approve / reject with reason. | Queue table; filters; bulk actions |
| TP439ADM06 | Organizations & Teams | `/admin/iam/organizations` | Organizations, stores, companies, members, scoped roles. | Table + detail panel |
| TP440ADM07 | Access Review | `/admin/iam/review` | Review who has access; certify or revoke expired elevated access. | Certify / revoke table; expiry highlight |
| TP441ADM08 | KYC Review | `/admin/kyc` | Verification queue, documents, provider results, tier approval / rejection. | Document viewer; checklist; decision buttons |
| TP442ADM09 | Plans & Entitlements | `/admin/plans` | Free / Plus / Pro / Team plans, entitlement limits, pricing, trials, coupons. | Plan matrix; inline edit |
| TP443ADM10 | Ledger & Reconciliation | `/admin/finance/ledger` | Double-entry ledger, daily reconciliation, discrepancy list, source-of-funds chain. | Ledger table; discrepancy highlight; drill-down |
| TP444ADM11 | Payout Approvals | `/admin/finance/payouts` | Queue, risk score, threshold-based dual approval (Maker–Checker), hold / release. | Queue + risk badge; dual approval |
| TP445ADM12 | Fee Rules | `/admin/finance/fees` | Rules by module × category × level × plan × country; effective date and version. | Rule table; effective date; version diff |
| TP446ADM13 | Refunds & Disputes | `/admin/finance/disputes` | Cross-module disputes, escrow status, evidence, decisions, SLA. | Case table; evidence panel; SLA timer |
| TP447ADM14 | Credits & Reward Budget | `/admin/finance/credits` | Issue promotional credits; reward budget cap, usage, expiry. | Budget meter; issue form; usage table |
| TP448ADM15 | Tax & Invoices | `/admin/finance/tax` | VAT / GST rules, tax forms, invoices, reports. | Rule table; invoice list; export |
| TP449ADM16 | Support Desk | `/admin/support` | Ticket queue, SLA timer, macros, assignment, escalation. | Inbox layout; SLA timer; macros |
| TP450ADM17 | Trust & Safety | `/admin/safety` | Unified cross-module reports, auto-moderation rules, child safety, spam / scam signals, transparency report. | Unified queue; severity filter; bulk actions |
| TP451ADM18 | Appeals | `/admin/appeals` | Appeals queue, original decision, new decision by a different reviewer. | Queue table; filters; bulk actions; original decision alongside |
| TP452ADM19 | DMCA & IP | `/admin/legal/dmca` | Takedown notices, counter-notices, repeat-infringer list. | Notice queue; timeline; templates |
| TP453ADM20 | CMS | `/admin/cms` | Banners, announcements, static pages, Help articles, versions and publishing schedules. | Editor + preview; schedule; version |
| TP454ADM21 | Notifications & Campaigns | `/admin/notifications` | Templates, lifecycle email / push, audiences, schedules, results. | Template editor; audience builder; schedule |
| TP455ADM22 | Referral & Affiliate Control | `/admin/growth` | Referral reward rules, affiliate applications, commissions, self-referral / fraud checks, payable amounts. | Rule form; application queue; fraud flags |
| TP456ADM23 | KPI & Gamification | `/admin/kpi` | KPI definitions / targets, level / badge / streak rules, leaderboard, budget cap. | Rule table; impact preview; budget cap |
| TP457ADM24 | Config & Feature Flags | `/admin/config` | Environment-specific configuration, rollout percentage, kill switch, change history. | Key-value table; environment tabs; rollout slider; change log |
| TP458ADM25 | Module Manager | `/admin/modules` | Enable / disable modules, manifest, version, dependencies (§25). | Module cards; toggle; dependency warning |
| TP459ADM26 | Localization | `/admin/i18n` | Languages, translation keys, missing translations, currencies, time zones. | Key table; missing filter; inline edit |
| TP460ADM27 | Search & Discovery | `/admin/search` | Synonyms, pinned results, blocked terms, index status. | Synonym table; pin rules; test search |
| TP461ADM28 | Analytics & Experiments | `/admin/analytics` | MRR, GMV, churn, take rate, cohorts, A/B test results. | Dashboard cards; cohort chart; A/B results table |
| TP462ADM29 | Audit Logs | `/admin/audit` | Immutable logs; filter by staff / action / time; export. | Immutable table; filters; export |
| TP463ADM30 | Privacy & Data Requests | `/admin/privacy` | Export / deletion request queue, legal hold, retention policy, consent records. | Request queue; deadline badge; legal-hold flag |
| TP464ADM31 | System Health | `/admin/system` | Service status, queues, error rates, incidents, status-page updates. | Status grid; alert list; incident timeline |
| TP465ADM32 | Developer Platform | `/admin/developers` | API keys, OAuth apps, rate limits, webhook failures, app reviews. | App table; rate-limit chart; webhook failures |
| TP466ADM33 | Staff & Security | `/admin/staff` | Staff list, roles, MFA status, time-bound elevated-access requests. | Staff table; MFA badge; access-request queue |

---
**Coverage:** TP397ADS01–TP422ADS26, TP423AFF01–TP428AFF06, TP429SUP01–TP433SUP05, and TP434ADM01–TP466ADM33.
