# Page Catalog — Social

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Page entries

### TP091SOC18 — Groups

1. **Page ID:** `TP091SOC18`
2. **Page Name:** Groups
3. **Route / URL:** `/social/groups`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Groups experience and workflow described by the source: My groups, discover groups, invitations, create group.
7. **Required Components:** Group cards; My Groups tab. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** My groups, discover groups, invitations, create group.
9. **UI / UX Requirements:** Group cards; My Groups tab. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP092SOC19 — Group Page

1. **Page ID:** `TP092SOC19`
2. **Page Name:** Group Page
3. **Route / URL:** `/g/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Group Page experience and workflow described by the source: Cover, feed, members, rules, files, About, role-based action bar.
7. **Required Components:** Role-based action bar. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Cover, feed, members, rules, files, About, role-based action bar.
9. **UI / UX Requirements:** Role-based action bar. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP093SOC20 — Create Group

1. **Page ID:** `TP093SOC20`
2. **Page Name:** Create Group
3. **Route / URL:** `/social/groups/new`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Create Group experience and workflow described by the source: Name, privacy, rules, cover, invitations.
7. **Required Components:** Stepper; privacy selector. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Name, privacy, rules, cover, invitations.
9. **UI / UX Requirements:** Stepper; privacy selector. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP094SOC21 — Pages

1. **Page ID:** `TP094SOC21`
2. **Page Name:** Pages
3. **Route / URL:** `/social/pages`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Pages experience and workflow described by the source: Followed pages, discover pages, create page.
7. **Required Components:** Page cards; Liked / Managed tabs. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Followed pages, discover pages, create page.
9. **UI / UX Requirements:** Page cards; Liked / Managed tabs. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP074SOC01 — Public Profile

1. **Page ID:** `TP074SOC01`
2. **Page Name:** Public Profile
3. **Route / URL:** `/u/[username]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Profile experience and workflow described by the source: Cover, avatar, name, bio, follower/post counts, public posts, Follow action (redirects to login), Report and SEO metadata.
7. **Required Components:** Cover plus avatar, public tabs and Follow/Sign Up CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Cover, avatar, name, bio, follower/post counts, public posts, Follow action (redirects to login), Report and SEO metadata.
9. **UI / UX Requirements:** Cover plus avatar, public tabs and Follow/Sign Up CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP075SOC02 — Public Post

1. **Page ID:** `TP075SOC02`
2. **Page Name:** Public Post
3. **Route / URL:** `/p/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Post experience and workflow described by the source: Full post, author, time, reaction count, readable comments, share and login prompt for interaction.
7. **Required Components:** Single-card layout, Open Graph preview and Login to Interact.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Full post, author, time, reaction count, readable comments, share and login prompt for interaction.
9. **UI / UX Requirements:** Single-card layout, Open Graph preview and Login to Interact.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP076SOC03 — Public Page

1. **Page ID:** `TP076SOC03`
2. **Page Name:** Public Page
3. **Route / URL:** `/page/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Page experience and workflow described by the source: Cover, description, public posts, contact information and Follow action.
7. **Required Components:** Cover, About, recent posts and Follow CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Cover, description, public posts, contact information and Follow action.
9. **UI / UX Requirements:** Cover, About, recent posts and Follow CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP077SOC04 — Public Group

1. **Page ID:** `TP077SOC04`
2. **Page Name:** Public Group
3. **Route / URL:** `/g/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Group experience and workflow described by the source: Name, description, rules, member count, public posts when the group is open and Join action.
7. **Required Components:** Cover, rules, Join CTA and sample posts.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Name, description, rules, member count, public posts when the group is open and Join action.
9. **UI / UX Requirements:** Cover, rules, Join CTA and sample posts.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP078SOC05 — Public Event

1. **Page ID:** `TP078SOC05`
2. **Page Name:** Public Event
3. **Route / URL:** `/event/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Event experience and workflow described by the source: Title, date/time, venue or online link, organizer and RSVP (requires login).
7. **Required Components:** Event card, date/place and RSVP CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, date/time, venue or online link, organizer and RSVP (requires login).
9. **UI / UX Requirements:** Event card, date/place and RSVP CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP079SOC06 — Hashtag

1. **Page ID:** `TP079SOC06`
2. **Page Name:** Hashtag
3. **Route / URL:** `/tag/[tag]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Hashtag experience and workflow described by the source: Top and recent posts for the tag, plus related tags.
7. **Required Components:** Top/Recent tabs and post grid.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Top and recent posts for the tag, plus related tags.
9. **UI / UX Requirements:** Top/Recent tabs and post grid.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP080SOC07 — Social Explore

1. **Page ID:** `TP080SOC07`
2. **Page Name:** Social Explore
3. **Route / URL:** `/social/explore`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Social Explore experience and workflow described by the source: Trending posts, popular creators and topics.
7. **Required Components:** Trending rails and masonry grid.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Trending posts, popular creators and topics.
9. **UI / UX Requirements:** Trending rails and masonry grid.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP081SOC08 — Public Reel

1. **Page ID:** `TP081SOC08`
2. **Page Name:** Public Reel
3. **Route / URL:** `/reel/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Public Reel experience and workflow described by the source: Video, caption, creator and share action.
7. **Required Components:** Full-screen vertical layout and sign-up prompt.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Video, caption, creator and share action.
9. **UI / UX Requirements:** Full-screen vertical layout and sign-up prompt.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP082SOC09 — Home Feed

1. **Page ID:** `TP082SOC09`
2. **Page Name:** Home Feed
3. **Route / URL:** `/social`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Home Feed experience and workflow described by the source: Stories rail, composer and text/image/video/poll/link post cards; reactions, comments, share, save and new-post indicator; virtualized list.
7. **Required Components:** Centered 680px feed, virtualized list and optimistic Like interaction.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Stories rail, composer and text/image/video/poll/link post cards; reactions, comments, share, save and new-post indicator; virtualized list.
9. **UI / UX Requirements:** Centered 680px feed, virtualized list and optimistic Like interaction.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP083SOC10 — Create Post

1. **Page ID:** `TP083SOC10`
2. **Page Name:** Create Post
3. **Route / URL:** `/social/compose`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Create Post experience and workflow described by the source: Text, media upload, audience (Public/Friends/Only me), tags, location, draft autosave and scheduling.
7. **Required Components:** Composer modal, audience selector and draft autosave.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Text, media upload, audience (Public/Friends/Only me), tags, location, draft autosave and scheduling.
9. **UI / UX Requirements:** Composer modal, audience selector and draft autosave.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP084SOC11 — Create / View Stories

1. **Page ID:** `TP084SOC11`
2. **Page Name:** Create / View Stories
3. **Route / URL:** `/social/stories`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Create / View Stories experience and workflow described by the source: Camera/upload, filters, text, audience list and 24-hour timer.
7. **Required Components:** Full-screen, progress segments and tap navigation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Camera/upload, filters, text, audience list and 24-hour timer.
9. **UI / UX Requirements:** Full-screen, progress segments and tap navigation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP085SOC12 — Post Detail

1. **Page ID:** `TP085SOC12`
2. **Page Name:** Post Detail
3. **Route / URL:** `/p/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Post Detail experience and workflow described by the source: Full post, threaded comments, reaction list, own-post edit/delete, report and comments.
7. **Required Components:** Modal on desktop; full page on mobile.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Full post, threaded comments, reaction list, own-post edit/delete, report and comments.
9. **UI / UX Requirements:** Modal on desktop; full page on mobile.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP086SOC13 — My Profile

1. **Page ID:** `TP086SOC13`
2. **Page Name:** My Profile
3. **Route / URL:** `/me`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Profile experience and workflow described by the source: Cover, avatar, stats and Posts/About/Friends/Photos/Reels tabs; Edit action.
7. **Required Components:** Sticky profile tabs.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Cover, avatar, stats and Posts/About/Friends/Photos/Reels tabs; Edit action.
9. **UI / UX Requirements:** Sticky profile tabs.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP087SOC14 — Friends

1. **Page ID:** `TP087SOC14`
2. **Page Name:** Friends
3. **Route / URL:** `/social/friends`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Friends experience and workflow described by the source: Requests, suggestions, all friends, search, unfriend and block actions.
7. **Required Components:** Card grid.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Requests, suggestions, all friends, search, unfriend and block actions.
9. **UI / UX Requirements:** Card grid.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP088SOC15 — Followers / Following

1. **Page ID:** `TP088SOC15`
2. **Page Name:** Followers / Following
3. **Route / URL:** `/u/[username]/followers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Followers / Following experience and workflow described by the source: Lists, search, remove and unfollow actions.
7. **Required Components:** List with search and Follow toggle.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Lists, search, remove and unfollow actions.
9. **UI / UX Requirements:** List with search and Follow toggle.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP089SOC16 — Photos & Albums

1. **Page ID:** `TP089SOC16`
2. **Page Name:** Photos & Albums
3. **Route / URL:** `/u/[username]/photos`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Photos & Albums experience and workflow described by the source: Grid, albums, lightbox and tagging.
7. **Required Components:** Photo grid, album cards and lightbox.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Grid, albums, lightbox and tagging.
9. **UI / UX Requirements:** Photo grid, album cards and lightbox.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP090SOC17 — Reels

1. **Page ID:** `TP090SOC17`
2. **Page Name:** Reels
3. **Route / URL:** `/social/reels`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reels experience and workflow described by the source: Full-screen vertical video, Like/Comment/Share, swipe navigation and muted autoplay.
7. **Required Components:** Swipe up/down, muted autoplay and full-screen vertical video.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Full-screen vertical video, Like/Comment/Share, swipe navigation and muted autoplay.
9. **UI / UX Requirements:** Swipe up/down, muted autoplay and full-screen vertical video.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP095SOC22 — Events

1. **Page ID:** `TP095SOC22`
2. **Page Name:** Events
3. **Route / URL:** `/social/events`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Events experience and workflow described by the source: Upcoming events, user's events, Create Event and RSVP.
7. **Required Components:** Calendar/list toggle and RSVP chips.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Upcoming events, user's events, Create Event and RSVP.
9. **UI / UX Requirements:** Calendar/list toggle and RSVP chips.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP096SOC23 — Messenger Inbox

1. **Page ID:** `TP096SOC23`
2. **Page Name:** Messenger Inbox
3. **Route / URL:** `/messages`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Messenger Inbox experience and workflow described by the source: Conversation list, search, message requests, archived conversations and chat window.
7. **Required Components:** Split view on desktop; list-to-chat on mobile.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Conversation list, search, message requests, archived conversations and chat window.
9. **UI / UX Requirements:** Split view on desktop; list-to-chat on mobile.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP097SOC24 — Messenger Chat

1. **Page ID:** `TP097SOC24`
2. **Page Name:** Messenger Chat
3. **Route / URL:** `/messages/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Messenger Chat experience and workflow described by the source: Messages, files/images/voice, reactions, replies, typing/seen indicators, block and report.
7. **Required Components:** Message-bubble thread, typing indicator and reply/react actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Messages, files/images/voice, reactions, replies, typing/seen indicators, block and report.
9. **UI / UX Requirements:** Message-bubble thread, typing indicator and reply/react actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP098SOC25 — New Chat / Group Chat

1. **Page ID:** `TP098SOC25`
2. **Page Name:** New Chat / Group Chat
3. **Route / URL:** `/messages/new`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the New Chat / Group Chat experience and workflow described by the source: Select members, group name and group image.
7. **Required Components:** Recipient-search chips.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Select members, group name and group image.
9. **UI / UX Requirements:** Recipient-search chips.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP099SOC26 — Chat Settings

1. **Page ID:** `TP099SOC26`
2. **Page Name:** Chat Settings
3. **Route / URL:** `/messages/[id]/info`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Chat Settings experience and workflow described by the source: Members, mute, media/files, leave and report.
7. **Required Components:** Toggle list; mute/block actions separated as dangerous actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Members, mute, media/files, leave and report.
9. **UI / UX Requirements:** Toggle list; mute/block actions separated as dangerous actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP100SOC27 — Call Screen

1. **Page ID:** `TP100SOC27`
2. **Page Name:** Call Screen
3. **Route / URL:** `/call/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Call Screen experience and workflow described by the source: Voice/video, mute, camera, screen share and end-call action.
7. **Required Components:** Full-screen, prominent End button and network indicator.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Voice/video, mute, camera, screen share and end-call action.
9. **UI / UX Requirements:** Full-screen, prominent End button and network indicator.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP101SOC28 — Report Flow

1. **Page ID:** `TP101SOC28`
2. **Page Name:** Report Flow
3. **Route / URL:** Modal
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Report Flow experience and workflow described by the source: Select reason, provide details, optional block and confirm.
7. **Required Components:** Bottom sheet, reason list and two-to-three-step flow.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Select reason, provide details, optional block and confirm.
9. **UI / UX Requirements:** Bottom sheet, reason list and two-to-three-step flow.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP102SOC29 — Page Manager

1. **Page ID:** `TP102SOC29`
2. **Page Name:** Page Manager
3. **Route / URL:** `/page/[slug]/manage`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Page Manager experience and workflow described by the source: Overview, insights, scheduled posts, inbox, roles and boost controls.
7. **Required Components:** Tab bar, quick post and role list.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Overview, insights, scheduled posts, inbox, roles and boost controls.
9. **UI / UX Requirements:** Tab bar, quick post and role list.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP103SOC30 — Page Insights

1. **Page ID:** `TP103SOC30`
2. **Page Name:** Page Insights
3. **Route / URL:** `/page/[slug]/insights`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Page Insights experience and workflow described by the source: Reach, engagement, follower growth, top posts and audience.
7. **Required Components:** Charts plus table and date range.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reach, engagement, follower growth, top posts and audience.
9. **UI / UX Requirements:** Charts plus table and date range.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP104SOC31 — Scheduled Posts

1. **Page ID:** `TP104SOC31`
2. **Page Name:** Scheduled Posts
3. **Route / URL:** `/social/scheduled`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Scheduled Posts experience and workflow described by the source: List, reschedule, cancel and publish now.
7. **Required Components:** Calendar plus list; edit/reschedule actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** List, reschedule, cancel and publish now.
9. **UI / UX Requirements:** Calendar plus list; edit/reschedule actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP105SOC32 — Reel Studio

1. **Page ID:** `TP105SOC32`
2. **Page Name:** Reel Studio
3. **Route / URL:** `/social/reels/studio`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reel Studio experience and workflow described by the source: Upload, trim, music, caption, cover and drafts.
7. **Required Components:** Timeline editor and preview panel.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Upload, trim, music, caption, cover and drafts.
9. **UI / UX Requirements:** Timeline editor and preview panel.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP106SOC33 — Group Admin

1. **Page ID:** `TP106SOC33`
2. **Page Name:** Group Admin
3. **Route / URL:** `/g/[slug]/admin`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Group Admin experience and workflow described by the source: Join requests, reported-content queue, rules, member management and insights.
7. **Required Components:** Member table, rules editor and queue tabs.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Join requests, reported-content queue, rules, member management and insights.
9. **UI / UX Requirements:** Member table, rules editor and queue tabs.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP107SOC34 — Creator Hub

1. **Page ID:** `TP107SOC34`
2. **Page Name:** Creator Hub
3. **Route / URL:** `/social/creator`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Creator Hub experience and workflow described by the source: Earnings, follower analytics, content performance and partner program.
7. **Required Components:** Summary cards, earnings chart and tips.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Earnings, follower analytics, content performance and partner program.
9. **UI / UX Requirements:** Summary cards, earnings chart and tips.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP108SOC35 — Reports Queue

1. **Page ID:** `TP108SOC35`
2. **Page Name:** Reports Queue
3. **Route / URL:** `/admin/social/reports`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reports Queue experience and workflow described by the source: Priority queue, contextual content and actions (remove/warn/suspend), including bulk actions.
7. **Required Components:** Filterable queue table, bulk actions, severity badge and detail drawer.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Priority queue, contextual content and actions (remove/warn/suspend), including bulk actions.
9. **UI / UX Requirements:** Filterable queue table, bulk actions, severity badge and detail drawer.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP109SOC36 — User Moderation

1. **Page ID:** `TP109SOC36`
2. **Page Name:** User Moderation
3. **Route / URL:** `/admin/social/users/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the User Moderation experience and workflow described by the source: History, strikes, restrictions, notes and appeals.
7. **Required Components:** Filterable queue table and sanction dialog; reason is mandatory.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** History, strikes, restrictions, notes and appeals.
9. **UI / UX Requirements:** Filterable queue table and sanction dialog; reason is mandatory.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP110SOC37 — Pages & Groups Review

1. **Page ID:** `TP110SOC37`
2. **Page Name:** Pages & Groups Review
3. **Route / URL:** `/admin/social/communities`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Pages & Groups Review experience and workflow described by the source: List new/suspicious communities, approve or close them.
7. **Required Components:** Review cards with Approve/Reject actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** List new/suspicious communities, approve or close them.
9. **UI / UX Requirements:** Review cards with Approve/Reject actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP111SOC38 — Hashtag & Trending Control

1. **Page ID:** `TP111SOC38`
2. **Page Name:** Hashtag & Trending Control
3. **Route / URL:** `/admin/social/trending`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Hashtag & Trending Control experience and workflow described by the source: Trending list, block and pin controls.
7. **Required Components:** Trend table with Pin/Block actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Trending list, block and pin controls.
9. **UI / UX Requirements:** Trend table with Pin/Block actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP112SOC39 — Spam & Bot Detection

1. **Page ID:** `TP112SOC39`
2. **Page Name:** Spam & Bot Detection
3. **Route / URL:** `/admin/social/spam`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Spam & Bot Detection experience and workflow described by the source: Suspicious accounts, velocity signals and actions.
7. **Required Components:** Flag table, score badge and bulk actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Suspicious accounts, velocity signals and actions.
9. **UI / UX Requirements:** Flag table, score badge and bulk actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP113SOC40 — Messenger Abuse Reports

1. **Page ID:** `TP113SOC40`
2. **Page Name:** Messenger Abuse Reports
3. **Route / URL:** `/admin/social/messages`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Messenger Abuse Reports experience and workflow described by the source: Reported messages only, handled in a privacy-respecting way, with moderation actions.
7. **Required Components:** Report queue, thread view and escalation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reported messages only, handled in a privacy-respecting way, with moderation actions.
9. **UI / UX Requirements:** Report queue, thread view and escalation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP114SOC41 — Appeals

1. **Page ID:** `TP114SOC41`
2. **Page Name:** Appeals
3. **Route / URL:** `/admin/social/appeals`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Appeals experience and workflow described by the source: Appeal list, original decision and new decision.
7. **Required Components:** Filterable queue table and bulk actions; show original decision alongside appeal.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Appeal list, original decision and new decision.
9. **UI / UX Requirements:** Filterable queue table and bulk actions; show original decision alongside appeal.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 41. **IDs:** TP091SOC18, TP092SOC19, TP093SOC20, TP094SOC21, TP074SOC01, TP075SOC02, TP076SOC03, TP077SOC04, TP078SOC05, TP079SOC06, TP080SOC07, TP081SOC08, TP082SOC09, TP083SOC10, TP084SOC11, TP085SOC12, TP086SOC13, TP087SOC14, TP088SOC15, TP089SOC16, TP090SOC17, TP095SOC22, TP096SOC23, TP097SOC24, TP098SOC25, TP099SOC26, TP100SOC27, TP101SOC28, TP102SOC29, TP103SOC30, TP104SOC31, TP105SOC32, TP106SOC33, TP107SOC34, TP108SOC35, TP109SOC36, TP110SOC37, TP111SOC38, TP112SOC39, TP113SOC40, TP114SOC41.
