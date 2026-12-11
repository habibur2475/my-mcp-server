# Page Catalog — Blog

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Page entries

### TP192BLOG01 — Blog Home

1. **Page ID:** `TP192BLOG01`
2. **Page Name:** Blog Home
3. **Route / URL:** `/blog`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Blog Home experience and workflow described by the source: For You / Following / Latest tabs; topic rail; Editors’ Picks; article cards with title, excerpt, author, and reading time.
7. **Required Components:** Card list; sticky topic chips. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** For You / Following / Latest tabs; topic rail; Editors’ Picks; article cards with title, excerpt, author, and reading time.
9. **UI / UX Requirements:** Card list; sticky topic chips. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP193BLOG02 — Topic

1. **Page ID:** `TP193BLOG02`
2. **Page Name:** Topic
3. **Route / URL:** `/blog/topic/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Topic experience and workflow described by the source: Topic introduction, leading writers, Latest / Top articles, Follow action.
7. **Required Components:** Follow button; tabs. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Topic introduction, leading writers, Latest / Top articles, Follow action.
9. **UI / UX Requirements:** Follow button; tabs. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP194BLOG03 — Article

1. **Page ID:** `TP194BLOG03`
2. **Page Name:** Article
3. **Route / URL:** `/blog/[author]/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Article experience and workflow described by the source: Title, author, date, reading time, table of contents, article body, reading progress, reactions, comments, related articles, subscription/paywall CTA, structured data. Paywall uses teaser, fade, and upgrade card.
7. **Required Components:** ~680px reading column; 18–20px type; 1.7 line height; progress bar; focus mode. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, author, date, reading time, table of contents, article body, reading progress, reactions, comments, related articles, subscription/paywall CTA, structured data. Paywall uses teaser, fade, and upgrade card.
9. **UI / UX Requirements:** ~680px reading column; 18–20px type; 1.7 line height; progress bar; focus mode. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP195BLOG04 — Author Profile

1. **Page ID:** `TP195BLOG04`
2. **Page Name:** Author Profile
3. **Route / URL:** `/blog/@[username]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Author Profile experience and workflow described by the source: Bio, articles, series, Follow / Subscribe / Tip, newsletter signup.
7. **Required Components:** Tabs; newsletter signup. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Bio, articles, series, Follow / Subscribe / Tip, newsletter signup.
9. **UI / UX Requirements:** Tabs; newsletter signup. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP196BLOG05 — Publication

1. **Page ID:** `TP196BLOG05`
2. **Page Name:** Publication
3. **Route / URL:** `/blog/pub/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Publication experience and workflow described by the source: Masthead, sections, writers, About, branding.
7. **Required Components:** Editorial grid; custom branding. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Masthead, sections, writers, About, branding.
9. **UI / UX Requirements:** Editorial grid; custom branding. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP197BLOG06 — Series

1. **Page ID:** `TP197BLOG06`
2. **Page Name:** Series
3. **Route / URL:** `/blog/series/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Series experience and workflow described by the source: Ordered articles, progress, author.
7. **Required Components:** Series header; ordered parts; progress. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Ordered articles, progress, author.
9. **UI / UX Requirements:** Series header; ordered parts; progress. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP198BLOG07 — Writers Directory

1. **Page ID:** `TP198BLOG07`
2. **Page Name:** Writers Directory
3. **Route / URL:** `/blog/writers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Writers Directory experience and workflow described by the source: Search, topics, popular writers.
7. **Required Components:** Card grid; topic filter; Follow. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Search, topics, popular writers.
9. **UI / UX Requirements:** Card grid; topic filter; Follow. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP199BLOG08 — Blog Search

1. **Page ID:** `TP199BLOG08`
2. **Page Name:** Blog Search
3. **Route / URL:** `/blog/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Blog Search experience and workflow described by the source: Keyword search, filters, results.
7. **Required Components:** Topic / date / author filters; highlighted matches. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Keyword search, filters, results.
9. **UI / UX Requirements:** Topic / date / author filters; highlighted matches. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP200BLOG09 — Subscribe / Membership

1. **Page ID:** `TP200BLOG09`
2. **Page Name:** Subscribe / Membership
3. **Route / URL:** `/blog/@[username]/subscribe`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Subscribe / Membership experience and workflow described by the source: Tiers, prices, benefits, and checkout handoff.
7. **Required Components:** Tier comparison cards; single CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Tiers, prices, benefits, and checkout handoff.
9. **UI / UX Requirements:** Tier comparison cards; single CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP201BLOG10 — Partner Program Info

1. **Page ID:** `TP201BLOG10`
2. **Page Name:** Partner Program Info
3. **Route / URL:** `/blog/partner`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Partner Program Info experience and workflow described by the source: Eligibility, explanation of earnings, application steps.
7. **Required Components:** Checklist + CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Eligibility, explanation of earnings, application steps.
9. **UI / UX Requirements:** Checklist + CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP202BLOG11 — RSS Feed

1. **Page ID:** `TP202BLOG11`
2. **Page Name:** RSS Feed
3. **Route / URL:** `/blog/@[username]/feed.xml`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the RSS Feed experience and workflow described by the source: Article feed respecting paywall limits.
7. **Required Components:** XML; no UI. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Article feed respecting paywall limits.
9. **UI / UX Requirements:** XML; no UI. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP203BLOG12 — Following Feed

1. **Page ID:** `TP203BLOG12`
2. **Page Name:** Following Feed
3. **Route / URL:** `/blog/following`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Following Feed experience and workflow described by the source: Articles from followed writers and topics.
7. **Required Components:** Card list; unread marker. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Articles from followed writers and topics.
9. **UI / UX Requirements:** Card list; unread marker. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP204BLOG13 — Library

1. **Page ID:** `TP204BLOG13`
2. **Page Name:** Library
3. **Route / URL:** `/blog/library`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Library experience and workflow described by the source: Saved items, reading lists, history, highlights, bookmarks.
7. **Required Components:** Grid / list toggle. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Saved items, reading lists, history, highlights, bookmarks.
9. **UI / UX Requirements:** Grid / list toggle. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP205BLOG14 — Reading Lists

1. **Page ID:** `TP205BLOG14`
2. **Page Name:** Reading Lists
3. **Route / URL:** `/blog/library/lists/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reading Lists experience and workflow described by the source: List articles, ordering, sharing.
7. **Required Components:** List cards; reorder; share. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** List articles, ordering, sharing.
9. **UI / UX Requirements:** List cards; reorder; share. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP206BLOG15 — Highlights & Notes

1. **Page ID:** `TP206BLOG15`
2. **Page Name:** Highlights & Notes
3. **Route / URL:** `/blog/library/highlights`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Highlights & Notes experience and workflow described by the source: Highlights, notes, and source articles.
7. **Required Components:** Quote cards; source link; export. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Highlights, notes, and source articles.
9. **UI / UX Requirements:** Quote cards; source link; export. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP207BLOG16 — My Subscriptions

1. **Page ID:** `TP207BLOG16`
2. **Page Name:** My Subscriptions
3. **Route / URL:** `/blog/subscriptions`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Subscriptions experience and workflow described by the source: Active subscriptions, renewal, cancellation, receipts.
7. **Required Components:** List; manage / cancel; renewal date. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Active subscriptions, renewal, cancellation, receipts.
9. **UI / UX Requirements:** List; manage / cancel; renewal date. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP208BLOG17 — My Responses

1. **Page ID:** `TP208BLOG17`
2. **Page Name:** My Responses
3. **Route / URL:** `/blog/me/responses`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Responses experience and workflow described by the source: User comments; edit and delete.
7. **Required Components:** Comment list; edit / delete. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** User comments; edit and delete.
9. **UI / UX Requirements:** Comment list; edit / delete. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP209BLOG18 — Article Focus Mode

1. **Page ID:** `TP209BLOG18`
2. **Page Name:** Article Focus Mode
3. **Route / URL:** Within Article
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Article Focus Mode experience and workflow described by the source: Distraction-free reading; font and theme controls.
7. **Required Components:** Hidden chrome; typography controls; progress bar. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Distraction-free reading; font and theme controls.
9. **UI / UX Requirements:** Hidden chrome; typography controls; progress bar. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP210BLOG19 — Writer Dashboard

1. **Page ID:** `TP210BLOG19`
2. **Page Name:** Writer Dashboard
3. **Route / URL:** `/blog/studio`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Writer Dashboard experience and workflow described by the source: Views, reads, earnings; drafts, scheduled and published stories; quick write.
7. **Required Components:** Cards + table; quick write. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Views, reads, earnings; drafts, scheduled and published stories; quick write.
9. **UI / UX Requirements:** Cards + table; quick write. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP211BLOG20 — Stories

1. **Page ID:** `TP211BLOG20`
2. **Page Name:** Stories
3. **Route / URL:** `/blog/studio/stories`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Stories experience and workflow described by the source: Draft / scheduled / published stories, filters, quick actions.
7. **Required Components:** Status tabs; table; row actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Draft / scheduled / published stories, filters, quick actions.
9. **UI / UX Requirements:** Status tabs; table; row actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP212BLOG21 — Editor

1. **Page ID:** `TP212BLOG21`
2. **Page Name:** Editor
3. **Route / URL:** `/blog/studio/edit/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Editor experience and workflow described by the source: Title, body, slash menu, embeds, images, autosave indicator, preview toggle, publishing controls.
7. **Required Components:** Distraction-free; autosave; preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, body, slash menu, embeds, images, autosave indicator, preview toggle, publishing controls.
9. **UI / UX Requirements:** Distraction-free; autosave; preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP213BLOG22 — Publish Panel

1. **Page ID:** `TP213BLOG22`
2. **Page Name:** Publish Panel
3. **Route / URL:** Within Editor
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Publish Panel experience and workflow described by the source: Cover, tags, slug, paywall, schedule, SEO title / description / canonical URL, series.
7. **Required Components:** Side panel; preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Cover, tags, slug, paywall, schedule, SEO title / description / canonical URL, series.
9. **UI / UX Requirements:** Side panel; preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP214BLOG23 — Series Manager

1. **Page ID:** `TP214BLOG23`
2. **Page Name:** Series Manager
3. **Route / URL:** `/blog/studio/series`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Series Manager experience and workflow described by the source: Create series, add stories, reorder parts.
7. **Required Components:** Sortable parts; add story. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create series, add stories, reorder parts.
9. **UI / UX Requirements:** Sortable parts; add story. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP215BLOG24 — Publication Manager

1. **Page ID:** `TP215BLOG24`
2. **Page Name:** Publication Manager
3. **Route / URL:** `/blog/studio/pub/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Publication Manager experience and workflow described by the source: Masthead, sections, writers, invitations, editorial queue, branding, custom domain.
7. **Required Components:** Writers table; role selector; branding form. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Masthead, sections, writers, invitations, editorial queue, branding, custom domain.
9. **UI / UX Requirements:** Writers table; role selector; branding form. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP216BLOG25 — Stats

1. **Page ID:** `TP216BLOG25`
2. **Page Name:** Stats
3. **Route / URL:** `/blog/studio/stats`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Stats experience and workflow described by the source: Views, reads, read ratio, sources, reader analytics, date range.
7. **Required Components:** Chart + table; date range. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Views, reads, read ratio, sources, reader analytics, date range.
9. **UI / UX Requirements:** Chart + table; date range. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP217BLOG26 — Story Stats

1. **Page ID:** `TP217BLOG26`
2. **Page Name:** Story Stats
3. **Route / URL:** `/blog/studio/stats/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Story Stats experience and workflow described by the source: Individual story performance, drop-off, referrers.
7. **Required Components:** Chart + table; source breakdown; read ratio. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Individual story performance, drop-off, referrers.
9. **UI / UX Requirements:** Chart + table; source breakdown; read ratio. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP218BLOG27 — Earnings

1. **Page ID:** `TP218BLOG27`
2. **Page Name:** Earnings
3. **Route / URL:** `/balance/earnings?source=blog`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Earnings experience and workflow described by the source: Blog-source earnings; Pending / Available balances and statements in Balance Hub.
7. **Required Components:** Balance card; breakdown chart; statements; payout. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Blog-source earnings; Pending / Available balances and statements in Balance Hub.
9. **UI / UX Requirements:** Balance card; breakdown chart; statements; payout. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP219BLOG28 — Subscribers & Newsletter

1. **Page ID:** `TP219BLOG28`
2. **Page Name:** Subscribers & Newsletter
3. **Route / URL:** `/blog/studio/subscribers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Subscribers & Newsletter experience and workflow described by the source: Subscriber list, tiers, broadcast composer, delivery reports.
7. **Required Components:** Table + composer. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Subscriber list, tiers, broadcast composer, delivery reports.
9. **UI / UX Requirements:** Table + composer. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP220BLOG29 — Membership Tiers

1. **Page ID:** `TP220BLOG29`
2. **Page Name:** Membership Tiers
3. **Route / URL:** `/blog/studio/tiers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Membership Tiers experience and workflow described by the source: Tier, price, benefits, free / paid content rules.
7. **Required Components:** Tier cards; price form; benefits list. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Tier, price, benefits, free / paid content rules.
9. **UI / UX Requirements:** Tier cards; price form; benefits list. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP221BLOG30 — Comments Moderation

1. **Page ID:** `TP221BLOG30`
2. **Page Name:** Comments Moderation
3. **Route / URL:** `/blog/studio/comments`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Comments Moderation experience and workflow described by the source: Comment queue; approve, delete, or block.
7. **Required Components:** Queue list; approve / hide; bulk action. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Comment queue; approve, delete, or block.
9. **UI / UX Requirements:** Queue list; approve / hide; bulk action. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP222BLOG31 — Partner Program

1. **Page ID:** `TP222BLOG31`
2. **Page Name:** Partner Program
3. **Route / URL:** `/blog/studio/partner`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Partner Program experience and workflow described by the source: Eligibility checklist, application, status.
7. **Required Components:** Checklist + CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Eligibility checklist, application, status.
9. **UI / UX Requirements:** Checklist + CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP223BLOG32 — Studio Settings

1. **Page ID:** `TP223BLOG32`
2. **Page Name:** Studio Settings
3. **Route / URL:** `/blog/studio/settings`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Studio Settings experience and workflow described by the source: Profile, default SEO, monetization, embeds, import / export.
7. **Required Components:** Grouped form; domain / SEO sections. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Profile, default SEO, monetization, embeds, import / export.
9. **UI / UX Requirements:** Grouped form; domain / SEO sections. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP224BLOG33 — Content Review

1. **Page ID:** `TP224BLOG33`
2. **Page Name:** Content Review
3. **Route / URL:** `/admin/blog/review`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Content Review experience and workflow described by the source: Reported / flagged stories and moderation actions.
7. **Required Components:** Queue table; preview pane; approve / reject. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reported / flagged stories and moderation actions.
9. **UI / UX Requirements:** Queue table; preview pane; approve / reject. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP225BLOG34 — Editors’ Picks Scheduler

1. **Page ID:** `TP225BLOG34`
2. **Page Name:** Editors’ Picks Scheduler
3. **Route / URL:** `/admin/blog/featured`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Editors’ Picks Scheduler experience and workflow described by the source: Pin, reorder, and schedule featured stories.
7. **Required Components:** Calendar; drag and drop. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Pin, reorder, and schedule featured stories.
9. **UI / UX Requirements:** Calendar; drag and drop. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP226BLOG35 — Topics Manager

1. **Page ID:** `TP226BLOG35`
2. **Page Name:** Topics Manager
3. **Route / URL:** `/admin/blog/topics`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Topics Manager experience and workflow described by the source: Topic CRUD, merge, featured topics.
7. **Required Components:** Tree; merge / rename. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Topic CRUD, merge, featured topics.
9. **UI / UX Requirements:** Tree; merge / rename. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP227BLOG36 — Partner Applications

1. **Page ID:** `TP227BLOG36`
2. **Page Name:** Partner Applications
3. **Route / URL:** `/admin/blog/partner`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Partner Applications experience and workflow described by the source: Application queue, eligibility checks, approve / reject.
7. **Required Components:** Queue table; filters; bulk actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Application queue, eligibility checks, approve / reject.
9. **UI / UX Requirements:** Queue table; filters; bulk actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP228BLOG37 — Copyright / DMCA Queue

1. **Page ID:** `TP228BLOG37`
2. **Page Name:** Copyright / DMCA Queue
3. **Route / URL:** `/admin/blog/dmca`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Copyright / DMCA Queue experience and workflow described by the source: Takedowns, counter-notices, repeat infringers.
7. **Required Components:** Notice queue; counter-notice timeline. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Takedowns, counter-notices, repeat infringers.
9. **UI / UX Requirements:** Notice queue; counter-notice timeline. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP229BLOG38 — Earnings Quality Review

1. **Page ID:** `TP229BLOG38`
2. **Page Name:** Earnings Quality Review
3. **Route / URL:** `/admin/blog/earnings-quality`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Earnings Quality Review experience and workflow described by the source: Suspicious reads / traffic, earnings holds, clawbacks.
7. **Required Components:** Anomaly table; chart; hold / release. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Suspicious reads / traffic, earnings holds, clawbacks.
9. **UI / UX Requirements:** Anomaly table; chart; hold / release. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP230BLOG39 — Newsletter Abuse

1. **Page ID:** `TP230BLOG39`
2. **Page Name:** Newsletter Abuse
3. **Route / URL:** `/admin/blog/newsletters`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Newsletter Abuse experience and workflow described by the source: Spam reports, sending limits, suspensions.
7. **Required Components:** Report queue; sender stats; suspend. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Spam reports, sending limits, suspensions.
9. **UI / UX Requirements:** Report queue; sender stats; suspend. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP231BLOG40 — Publication Verification

1. **Page ID:** `TP231BLOG40`
2. **Page Name:** Publication Verification
3. **Route / URL:** `/admin/blog/publications`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Publication Verification experience and workflow described by the source: Verification requests and badges.
7. **Required Components:** Checklist + documents; decision. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Verification requests and badges.
9. **UI / UX Requirements:** Checklist + documents; decision. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 40. **IDs:** TP192BLOG01, TP193BLOG02, TP194BLOG03, TP195BLOG04, TP196BLOG05, TP197BLOG06, TP198BLOG07, TP199BLOG08, TP200BLOG09, TP201BLOG10, TP202BLOG11, TP203BLOG12, TP204BLOG13, TP205BLOG14, TP206BLOG15, TP207BLOG16, TP208BLOG17, TP209BLOG18, TP210BLOG19, TP211BLOG20, TP212BLOG21, TP213BLOG22, TP214BLOG23, TP215BLOG24, TP216BLOG25, TP217BLOG26, TP218BLOG27, TP219BLOG28, TP220BLOG29, TP221BLOG30, TP222BLOG31, TP223BLOG32, TP224BLOG33, TP225BLOG34, TP226BLOG35, TP227BLOG36, TP228BLOG37, TP229BLOG38, TP230BLOG39, TP231BLOG40.
