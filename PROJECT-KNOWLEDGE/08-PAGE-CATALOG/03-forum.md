# Page Catalog — Forum

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Page entries

### TP161FOR01 — Forum Home

1. **Page ID:** `TP161FOR01`
2. **Page Name:** Forum Home
3. **Route / URL:** `/forum`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Forum Home experience and workflow described by the source: Categories and recent threads; pinned/trending content; unanswered teaser; search.
7. **Required Components:** Information-dense list.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Categories and recent threads; pinned/trending content; unanswered teaser; search.
9. **UI / UX Requirements:** Information-dense list.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP162FOR02 — Category

1. **Page ID:** `TP162FOR02`
2. **Page Name:** Category
3. **Route / URL:** `/forum/c/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Category experience and workflow described by the source: Description, thread list and Latest/Top/Unanswered/Solved filters.
7. **Required Components:** Sticky filter bar.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Description, thread list and Latest/Top/Unanswered/Solved filters.
9. **UI / UX Requirements:** Sticky filter bar.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP163FOR03 — Thread

1. **Page ID:** `TP163FOR03`
2. **Page Name:** Thread
3. **Route / URL:** `/forum/t/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Thread experience and workflow described by the source: Question, replies, votes, highlighted accepted/best answer, tags and related threads; login CTA to reply.
7. **Required Components:** Vote rail on the left and highlighted best answer.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Question, replies, votes, highlighted accepted/best answer, tags and related threads; login CTA to reply.
9. **UI / UX Requirements:** Vote rail on the left and highlighted best answer.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP164FOR04 — Tag

1. **Page ID:** `TP164FOR04`
2. **Page Name:** Tag
3. **Route / URL:** `/forum/tag/[tag]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Tag experience and workflow described by the source: Tag description, threads and related tags.
7. **Required Components:** Tag header, thread list and Follow action.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Tag description, threads and related tags.
9. **UI / UX Requirements:** Tag header, thread list and Follow action.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP165FOR05 — Unanswered

1. **Page ID:** `TP165FOR05`
2. **Page Name:** Unanswered
3. **Route / URL:** `/forum/unanswered`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Unanswered experience and workflow described by the source: Unanswered threads, age and category filter.
7. **Required Components:** Dense list, age filter and Help CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Unanswered threads, age and category filter.
9. **UI / UX Requirements:** Dense list, age filter and Help CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP166FOR06 — Forum Search

1. **Page ID:** `TP166FOR06`
2. **Page Name:** Forum Search
3. **Route / URL:** `/forum/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Forum Search experience and workflow described by the source: Keyword search, tag/category/date/solved-state filters and highlighted results.
7. **Required Components:** Filters and highlighted matches.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Keyword search, tag/category/date/solved-state filters and highlighted results.
9. **UI / UX Requirements:** Filters and highlighted matches.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP167FOR07 — Member Profile

1. **Page ID:** `TP167FOR07`
2. **Page Name:** Member Profile
3. **Route / URL:** `/forum/u/[username]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Member Profile experience and workflow described by the source: Reputation, badges, top answers and recent activity.
7. **Required Components:** Karma badge and activity timeline.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reputation, badges, top answers and recent activity.
9. **UI / UX Requirements:** Karma badge and activity timeline.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP168FOR08 — Top Contributors

1. **Page ID:** `TP168FOR08`
2. **Page Name:** Top Contributors
3. **Route / URL:** `/forum/top`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Top Contributors experience and workflow described by the source: Weekly, monthly and all-time rankings.
7. **Required Components:** Leaderboard list and period tabs.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Weekly, monthly and all-time rankings.
9. **UI / UX Requirements:** Leaderboard list and period tabs.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP169FOR09 — Rules

1. **Page ID:** `TP169FOR09`
2. **Page Name:** Rules
3. **Route / URL:** `/forum/rules`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Rules experience and workflow described by the source: Code of conduct, guidance on asking good questions and enforcement stages.
7. **Required Components:** Numbered rules and anchor links.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Code of conduct, guidance on asking good questions and enforcement stages.
9. **UI / UX Requirements:** Numbered rules and anchor links.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP170FOR10 — New Thread

1. **Page ID:** `TP170FOR10`
2. **Page Name:** New Thread
3. **Route / URL:** `/forum/new`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the New Thread experience and workflow described by the source: Title, Markdown/rich editor, category, tags, related-question suggestions, draft autosave and preview.
7. **Required Components:** Draft autosave and similar-question suggestions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, Markdown/rich editor, category, tags, related-question suggestions, draft autosave and preview.
9. **UI / UX Requirements:** Draft autosave and similar-question suggestions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP171FOR11 — Reply Composer

1. **Page ID:** `TP171FOR11`
2. **Page Name:** Reply Composer
3. **Route / URL:** Within a thread
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reply Composer experience and workflow described by the source: Editor, quote, image/code blocks and draft.
7. **Required Components:** Inline editor, quote and draft autosave.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Editor, quote, image/code blocks and draft.
9. **UI / UX Requirements:** Inline editor, quote and draft autosave.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP172FOR12 — Thread Actions

1. **Page ID:** `TP172FOR12`
2. **Page Name:** Thread Actions
3. **Route / URL:** Within a thread
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Thread Actions experience and workflow described by the source: Upvote/downvote according to reputation; question author can accept an answer; bookmark, subscribe, report, edit/delete own content.
7. **Required Components:** Overflow menu; confirm destructive actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Upvote/downvote according to reputation; question author can accept an answer; bookmark, subscribe, report, edit/delete own content.
9. **UI / UX Requirements:** Overflow menu; confirm destructive actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP173FOR13 — Edit History

1. **Page ID:** `TP173FOR13`
2. **Page Name:** Edit History
3. **Route / URL:** `/forum/t/[slug]/history`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Edit History experience and workflow described by the source: Version list, diffs and editor identity.
7. **Required Components:** Diff view and version list.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Version list, diffs and editor identity.
9. **UI / UX Requirements:** Diff view and version list.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP174FOR14 — My Activity

1. **Page ID:** `TP174FOR14`
2. **Page Name:** My Activity
3. **Route / URL:** `/forum/me`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Activity experience and workflow described by the source: User's threads, replies, votes and drafts.
7. **Required Components:** Timeline and type filter.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** User's threads, replies, votes and drafts.
9. **UI / UX Requirements:** Timeline and type filter.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP175FOR15 — Subscriptions

1. **Page ID:** `TP175FOR15`
2. **Page Name:** Subscriptions
3. **Route / URL:** `/forum/me/following`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Subscriptions experience and workflow described by the source: Followed threads/categories/tags and notification rules.
7. **Required Components:** List with unsubscribe and digest settings.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Followed threads/categories/tags and notification rules.
9. **UI / UX Requirements:** List with unsubscribe and digest settings.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP176FOR16 — Reputation

1. **Page ID:** `TP176FOR16`
2. **Page Name:** Reputation
3. **Route / URL:** `/forum/me/reputation`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reputation experience and workflow described by the source: Karma, threshold-based privileges, badges and activity timeline.
7. **Required Components:** Timeline.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Karma, threshold-based privileges, badges and activity timeline.
9. **UI / UX Requirements:** Timeline.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP177FOR17 — Bookmarks

1. **Page ID:** `TP177FOR17`
2. **Page Name:** Bookmarks
3. **Route / URL:** `/forum/me/saved`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Bookmarks experience and workflow described by the source: Saved threads.
7. **Required Components:** Saved-thread list and folders.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Saved threads.
9. **UI / UX Requirements:** Saved-thread list and folders.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP178FOR18 — Review Queue

1. **Page ID:** `TP178FOR18`
2. **Page Name:** Review Queue
3. **Route / URL:** `/forum/review`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Review Queue experience and workflow described by the source: For trusted users: suggested edits and first-post reviews; approve/reject.
7. **Required Components:** Task cards, Approve/Reject and progress.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** For trusted users: suggested edits and first-post reviews; approve/reject.
9. **UI / UX Requirements:** Task cards, Approve/Reject and progress.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP179FOR19 — Category Moderator Panel

1. **Page ID:** `TP179FOR19`
2. **Page Name:** Category Moderator Panel
3. **Route / URL:** `/forum/c/[slug]/mod`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Category Moderator Panel experience and workflow described by the source: Pin, lock, move, merge and split threads; report queue limited to the moderator's category.
7. **Required Components:** Queue tabs and quick actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Pin, lock, move, merge and split threads; report queue limited to the moderator's category.
9. **UI / UX Requirements:** Queue tabs and quick actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP180FOR20 — Wiki / Guide Editor

1. **Page ID:** `TP180FOR20`
2. **Page Name:** Wiki / Guide Editor
3. **Route / URL:** `/forum/c/[slug]/wiki`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Wiki / Guide Editor experience and workflow described by the source: Edit category guide and manage versions.
7. **Required Components:** Rich editor, version history and publish.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Edit category guide and manage versions.
9. **UI / UX Requirements:** Rich editor, version history and publish.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP181FOR21 — Category Insights

1. **Page ID:** `TP181FOR21`
2. **Page Name:** Category Insights
3. **Route / URL:** `/forum/c/[slug]/insights`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Category Insights experience and workflow described by the source: Active members, response time and unanswered rate.
7. **Required Components:** Chart and table.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Active members, response time and unanswered rate.
9. **UI / UX Requirements:** Chart and table.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP182FOR22 — Moderator Dashboard

1. **Page ID:** `TP182FOR22`
2. **Page Name:** Moderator Dashboard
3. **Route / URL:** `/admin/forum`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Moderator Dashboard experience and workflow described by the source: Report queue, recent activity, warnings, reports, actions and logs.
7. **Required Components:** Table and bulk actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Report queue, recent activity, warnings, reports, actions and logs.
9. **UI / UX Requirements:** Table and bulk actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP183FOR23 — Reports Queue

1. **Page ID:** `TP183FOR23`
2. **Page Name:** Reports Queue
3. **Route / URL:** `/admin/forum/reports`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reports Queue experience and workflow described by the source: Content with context, moderation actions (remove/warn/lock) and logs.
7. **Required Components:** Queue table, filters and bulk actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Content with context, moderation actions (remove/warn/lock) and logs.
9. **UI / UX Requirements:** Queue table, filters and bulk actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP184FOR24 — Thread Management

1. **Page ID:** `TP184FOR24`
2. **Page Name:** Thread Management
3. **Route / URL:** `/admin/forum/threads`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Thread Management experience and workflow described by the source: Merge, split, move, pin, lock, delete and restore threads.
7. **Required Components:** Table and bulk actions for move/lock/merge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Merge, split, move, pin, lock, delete and restore threads.
9. **UI / UX Requirements:** Table and bulk actions for move/lock/merge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP185FOR25 — User Sanctions

1. **Page ID:** `TP185FOR25`
2. **Page Name:** User Sanctions
3. **Route / URL:** `/admin/forum/users`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the User Sanctions experience and workflow described by the source: Warning, mute, suspend and ban; duration, reason and appeal.
7. **Required Components:** Case table, duration selector and mandatory reason.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Warning, mute, suspend and ban; duration, reason and appeal.
9. **UI / UX Requirements:** Case table, duration selector and mandatory reason.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP186FOR26 — Spam Filter Rules

1. **Page ID:** `TP186FOR26`
2. **Page Name:** Spam Filter Rules
3. **Route / URL:** `/admin/forum/spam`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Spam Filter Rules experience and workflow described by the source: Word/link rules, new-user limits and test runs.
7. **Required Components:** Rule list, test input and hit count.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Word/link rules, new-user limits and test runs.
9. **UI / UX Requirements:** Rule list, test input and hit count.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP187FOR27 — Categories

1. **Page ID:** `TP187FOR27`
2. **Page Name:** Categories
3. **Route / URL:** `/admin/forum/categories`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Categories experience and workflow described by the source: CRUD, ordering, permissions and moderator assignment.
7. **Required Components:** Tree/reordering and permission panel.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** CRUD, ordering, permissions and moderator assignment.
9. **UI / UX Requirements:** Tree/reordering and permission panel.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP188FOR28 — Tags

1. **Page ID:** `TP188FOR28`
2. **Page Name:** Tags
3. **Route / URL:** `/admin/forum/tags`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Tags experience and workflow described by the source: Synonyms, merge and block.
7. **Required Components:** Table with merge/rename.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Synonyms, merge and block.
9. **UI / UX Requirements:** Table with merge/rename.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP189FOR29 — Reputation Rules

1. **Page ID:** `TP189FOR29`
2. **Page Name:** Reputation Rules
3. **Route / URL:** `/admin/forum/reputation`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reputation Rules experience and workflow described by the source: Reputation-point formulas and threshold-based rules.
7. **Required Components:** Rule table and preview.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reputation-point formulas and threshold-based rules.
9. **UI / UX Requirements:** Rule table and preview.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP190FOR30 — Badges

1. **Page ID:** `TP190FOR30`
2. **Page Name:** Badges
3. **Route / URL:** `/admin/forum/badges`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Badges experience and workflow described by the source: Create / edit badges and define award criteria.
7. **Required Components:** Badge grid + criteria form. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create / edit badges and define award criteria.
9. **UI / UX Requirements:** Badge grid + criteria form. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP191FOR31 — Audit Log

1. **Page ID:** `TP191FOR31`
2. **Page Name:** Audit Log
3. **Route / URL:** `/admin/forum/audit`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Audit Log experience and workflow described by the source: Immutable record of moderation actions.
7. **Required Components:** Immutable table; filters; export. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Immutable record of moderation actions.
9. **UI / UX Requirements:** Immutable table; filters; export. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 31. **IDs:** TP161FOR01, TP162FOR02, TP163FOR03, TP164FOR04, TP165FOR05, TP166FOR06, TP167FOR07, TP168FOR08, TP169FOR09, TP170FOR10, TP171FOR11, TP172FOR12, TP173FOR13, TP174FOR14, TP175FOR15, TP176FOR16, TP177FOR17, TP178FOR18, TP179FOR19, TP180FOR20, TP181FOR21, TP182FOR22, TP183FOR23, TP184FOR24, TP185FOR25, TP186FOR26, TP187FOR27, TP188FOR28, TP189FOR29, TP190FOR30, TP191FOR31.
