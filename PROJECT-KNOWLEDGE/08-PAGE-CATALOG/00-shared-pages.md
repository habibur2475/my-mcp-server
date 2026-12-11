# Page Catalog — Shared Pages

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Shared access, state and security conventions

- Guest/public pages are accessible without sign-in. User pages require authentication. Role-gated pages require explicit IAM grants. Staff pages require least-privilege staff permissions and MFA.
- Shared UI: TopBar, mobile Tab Bar, breadcrumbs on deep routes, public-page footer, language/theme controls, offline banner, consent banner where applicable, and report action on user content.
- Accessibility: visible focus, keyboard navigation, minimum 44px touch targets, alt text, responsive layouts, screen-reader semantics and reduced-motion support.
- Shared states: idle/loading skeleton; empty/no-results; stale/refreshing; field validation; saving/queued/processing; success/receipt; retryable/terminal error; offline/partial failure; expired session/step-up/401; forbidden/403; not found/404; conflict/409; rate-limited/429; unavailable/503; locked/suspended; expired/cancelled/refunded; and quarantined uploads.
- Security baseline: server-side authorization on every request, CSRF protection for cookie-authenticated mutations, safe validation, rate limiting, audit logging for sensitive actions, and step-up authentication for sensitive operations.
- Conditional scope: Organization, HRMS and LMS entries TP469–TP479 are future/conditional surfaces, not MVP commitments without product approval. HRMS fields require strict access, audit and retention controls.

## Page entries

### TP001PUB01 — Landing

1. **Page ID:** `TP001PUB01`
2. **Page Name:** Landing
3. **Route / URL:** `/`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Landing experience and workflow described by the source: Hero and Sign Up CTA; showcase grid for eight modules; trending content; creator / seller earning opportunities; social proof; FAQ; footer.
7. **Required Components:** Large typography; module icon grid; fast loading. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Hero and Sign Up CTA; showcase grid for eight modules; trending content; creator / seller earning opportunities; social proof; FAQ; footer.
9. **UI / UX Requirements:** Large typography; module icon grid; fast loading. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP002PUB02 — Explore

1. **Page ID:** `TP002PUB02`
2. **Page Name:** Explore
3. **Route / URL:** `/explore`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Explore experience and workflow described by the source: Featured content by module (Quiz, Blog, Shop, Jobs, Stock); category chips; sign-in prompt.
7. **Required Components:** Module card grid; trending rails; lazy loading. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Featured content by module (Quiz, Blog, Shop, Jobs, Stock); category chips; sign-in prompt.
9. **UI / UX Requirements:** Module card grid; trending rails; lazy loading. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP003PUB03 — About

1. **Page ID:** `TP003PUB03`
2. **Page Name:** About
3. **Route / URL:** `/about`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the About experience and workflow described by the source: Mission, team, values, contact link.
7. **Required Components:** Story section; team grid; concise copy. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Mission, team, values, contact link.
9. **UI / UX Requirements:** Story section; team grid; concise copy. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP004PUB04 — Plans / Pricing

1. **Page ID:** `TP004PUB04`
2. **Page Name:** Plans / Pricing
3. **Route / URL:** `/pricing`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Plans / Pricing experience and workflow described by the source: Free / Plus / Pro / Team comparison, annual toggle, FAQ, CTA.
7. **Required Components:** Comparison table; annual toggle; highlighted plan; FAQ. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Free / Plus / Pro / Team comparison, annual toggle, FAQ, CTA.
9. **UI / UX Requirements:** Comparison table; annual toggle; highlighted plan; FAQ. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP005PUB05 — Programs

1. **Page ID:** `TP005PUB05`
2. **Page Name:** Programs
3. **Route / URL:** `/programs`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Programs experience and workflow described by the source: Creator, Seller, Affiliate, and Instructor program explanations, eligibility, earning models, application CTA.
7. **Required Components:** Program cards; eligibility checklist; Apply CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Creator, Seller, Affiliate, and Instructor program explanations, eligibility, earning models, application CTA.
9. **UI / UX Requirements:** Program cards; eligibility checklist; Apply CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP006PUB06 — Global Search

1. **Page ID:** `TP006PUB06`
2. **Page Name:** Global Search
3. **Route / URL:** `/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Global Search experience and workflow described by the source: Search input; tabs for All, People, Posts, Quiz, Products, Jobs, Stock Assets and Tools; filters; recent and trending searches.
7. **Required Components:** Recent and Trending sections; highlight matched terms.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Search input; tabs for All, People, Posts, Quiz, Products, Jobs, Stock Assets and Tools; filters; recent and trending searches.
9. **UI / UX Requirements:** Recent and Trending sections; highlight matched terms.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP007PUB07 — Help Center

1. **Page ID:** `TP007PUB07`
2. **Page Name:** Help Center
3. **Route / URL:** `/help`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Help Center experience and workflow described by the source: Search, categories, popular questions and a Contact button.
7. **Required Components:** Prominent search bar, category cards and searchable FAQs.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Search, categories, popular questions and a Contact button.
9. **UI / UX Requirements:** Prominent search bar, category cards and searchable FAQs.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP008PUB08 — Help Article

1. **Page ID:** `TP008PUB08`
2. **Page Name:** Help Article
3. **Route / URL:** `/help/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Help Article experience and workflow described by the source: Title, step-by-step content, screenshots, helpfulness vote and related articles.
7. **Required Components:** Readable content column, table of contents, helpfulness vote and related links.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, step-by-step content, screenshots, helpfulness vote and related articles.
9. **UI / UX Requirements:** Readable content column, table of contents, helpfulness vote and related links.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP009PUB09 — Contact / Support

1. **Page ID:** `TP009PUB09`
2. **Page Name:** Contact / Support
3. **Route / URL:** `/contact`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contact / Support experience and workflow described by the source: Form with subject, message and file attachment; CAPTCHA; response-time information and alternative channels.
7. **Required Components:** Short form, category selector and success confirmation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Form with subject, message and file attachment; CAPTCHA; response-time information and alternative channels.
9. **UI / UX Requirements:** Short form, category selector and success confirmation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP010PUB10 — Terms of Service

1. **Page ID:** `TP010PUB10`
2. **Page Name:** Terms of Service
3. **Route / URL:** `/legal/terms`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Terms of Service experience and workflow described by the source: Version and effective date, table of contents and version history.
7. **Required Components:** Readable content column, sticky table of contents and version badge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Version and effective date, table of contents and version history.
9. **UI / UX Requirements:** Readable content column, sticky table of contents and version badge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP011PUB11 — Privacy Policy

1. **Page ID:** `TP011PUB11`
2. **Page Name:** Privacy Policy
3. **Route / URL:** `/legal/privacy`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Privacy Policy experience and workflow described by the source: Data collected, purposes, retention, user rights (export/delete) and contact details.
7. **Required Components:** Readable content column, sticky table of contents and version badge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Data collected, purposes, retention, user rights (export/delete) and contact details.
9. **UI / UX Requirements:** Readable content column, sticky table of contents and version badge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP012PUB12 — Cookie Policy & Preferences

1. **Page ID:** `TP012PUB12`
2. **Page Name:** Cookie Policy & Preferences
3. **Route / URL:** `/legal/cookies`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Cookie Policy & Preferences experience and workflow described by the source: Category-based toggles and consent date.
7. **Required Components:** Category toggle panel; Accept All and Save must have equal visual prominence.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Category-based toggles and consent date.
9. **UI / UX Requirements:** Category toggle panel; Accept All and Save must have equal visual prominence.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP013PUB13 — Community Guidelines

1. **Page ID:** `TP013PUB13`
2. **Page Name:** Community Guidelines
3. **Route / URL:** `/legal/community`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Community Guidelines experience and workflow described by the source: Allowed and prohibited conduct, examples, enforcement stages and appeal process.
7. **Required Components:** Rule cards, each with examples.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Allowed and prohibited conduct, examples, enforcement stages and appeal process.
9. **UI / UX Requirements:** Rule cards, each with examples.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP014PUB14 — Copyright / DMCA

1. **Page ID:** `TP014PUB14`
2. **Page Name:** Copyright / DMCA
3. **Route / URL:** `/legal/dmca`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Copyright / DMCA experience and workflow described by the source: Takedown form, counter-notice and repeat-infringer policy.
7. **Required Components:** Step-based form and clearly visible legal notice.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Takedown form, counter-notice and repeat-infringer policy.
9. **UI / UX Requirements:** Step-based form and clearly visible legal notice.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP015PUB15 — Referral Landing

1. **Page ID:** `TP015PUB15`
2. **Page Name:** Referral Landing
3. **Route / URL:** `/invite/[code]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Referral Landing experience and workflow described by the source: Inviter's name, explanation of any reward terms and a Sign Up CTA.
7. **Required Components:** Inviter card, one primary Sign Up CTA and reward preview.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Inviter's name, explanation of any reward terms and a Sign Up CTA.
9. **UI / UX Requirements:** Inviter card, one primary Sign Up CTA and reward preview.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP016PUB16 — Status Page

1. **Page ID:** `TP016PUB16`
2. **Page Name:** Status Page
3. **Route / URL:** `/status`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Status Page experience and workflow described by the source: Service-by-service status, ongoing incidents, incident history and subscription option.
7. **Required Components:** Service list with status indicators, incident timeline and uptime bar.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Service-by-service status, ongoing incidents, incident history and subscription option.
9. **UI / UX Requirements:** Service list with status indicators, incident timeline and uptime bar.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP017PUB17 — Sitemap / Robots

1. **Page ID:** `TP017PUB17`
2. **Page Name:** Sitemap / Robots
3. **Route / URL:** `/sitemap.xml`, `/robots.txt`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Sitemap / Robots experience and workflow described by the source: Module-based sitemap and indexing rules.
7. **Required Components:** Plain XML/text; no UI.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Module-based sitemap and indexing rules.
9. **UI / UX Requirements:** Plain XML/text; no UI.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP018AUTH01 — Login

1. **Page ID:** `TP018AUTH01`
2. **Page Name:** Login
3. **Route / URL:** `/login`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Login experience and workflow described by the source: Email/phone and password; passkey button; social login (e.g. Google, Apple); forgot-password link; registration link; show-password control; inline validation; CAPTCHA when suspicious; generic error messaging to prevent account enumeration; OTP.
7. **Required Components:** Centered card, inline validation and show-password control.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Email/phone and password; passkey button; social login (e.g. Google, Apple); forgot-password link; registration link; show-password control; inline validation; CAPTCHA when suspicious; generic error messaging to prevent account enumeration; OTP.
9. **UI / UX Requirements:** Centered card, inline validation and show-password control.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP019AUTH02 — Register

1. **Page ID:** `TP019AUTH02`
2. **Page Name:** Register
3. **Route / URL:** `/register`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Register experience and workflow described by the source: Email or phone, first and last name, gender, date of birth, country, password and strength meter, Terms/Privacy consent, age confirmation, optional referral code, social sign-up and CAPTCHA.
7. **Required Components:** Centered card, inline validation, show-password control and strength meter.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Email or phone, first and last name, gender, date of birth, country, password and strength meter, Terms/Privacy consent, age confirmation, optional referral code, social sign-up and CAPTCHA.
9. **UI / UX Requirements:** Centered card, inline validation, show-password control and strength meter.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP020AUTH03 — Social Callback

1. **Page ID:** `TP020AUTH03`
2. **Page Name:** Social Callback
3. **Route / URL:** `/auth/callback/[provider]`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Social Callback experience and workflow described by the source: Loading state; first-time profile-completion flow; failure reason and retry.
7. **Required Components:** Full-screen loader; retry on failure.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Loading state; first-time profile-completion flow; failure reason and retry.
9. **UI / UX Requirements:** Full-screen loader; retry on failure.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP021AUTH04 — Email Verification

1. **Page ID:** `TP021AUTH04`
2. **Page Name:** Email Verification
3. **Route / URL:** `/verify-email`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Email Verification experience and workflow described by the source: “Email sent” message, resend with cooldown timer and link to change email.
7. **Required Components:** Code input, resend timer and success state.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** “Email sent” message, resend with cooldown timer and link to change email.
9. **UI / UX Requirements:** Code input, resend timer and success state.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP022AUTH05 — Phone / OTP

1. **Page ID:** `TP022AUTH05`
2. **Page Name:** Phone / OTP
3. **Route / URL:** `/verify-otp`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Phone / OTP experience and workflow described by the source: Six-digit code input, timer, resend and failed-attempt limit.
7. **Required Components:** Six-digit OTP input, auto-advance and resend countdown.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Six-digit code input, timer, resend and failed-attempt limit.
9. **UI / UX Requirements:** Six-digit OTP input, auto-advance and resend countdown.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP023AUTH06 — Forgot Password

1. **Page ID:** `TP023AUTH06`
2. **Page Name:** Forgot Password
3. **Route / URL:** `/forgot-password`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Forgot Password experience and workflow described by the source: Email/phone input; always show the same neutral response indicating that instructions have been sent if the account is registered.
7. **Required Components:** One field and neutral confirmation message.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Email/phone input; always show the same neutral response indicating that instructions have been sent if the account is registered.
9. **UI / UX Requirements:** One field and neutral confirmation message.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP024AUTH07 — Reset Password

1. **Page ID:** `TP024AUTH07`
2. **Page Name:** Reset Password
3. **Route / URL:** `/reset-password/[token]`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Reset Password experience and workflow described by the source: New password and confirmation, strength meter, breached-password warning; revoke all sessions after successful reset.
7. **Required Components:** Strength meter, show-password control and success state leading to Login.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** New password and confirmation, strength meter, breached-password warning; revoke all sessions after successful reset.
9. **UI / UX Requirements:** Strength meter, show-password control and success state leading to Login.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP025AUTH08 — MFA Challenge

1. **Page ID:** `TP025AUTH08`
2. **Page Name:** MFA Challenge
3. **Route / URL:** `/mfa`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the MFA Challenge experience and workflow described by the source: TOTP code or passkey; use-recovery-code option; time-limited trusted-device option.
7. **Required Components:** OTP input, recovery-code link and remember-device toggle.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** TOTP code or passkey; use-recovery-code option; time-limited trusted-device option.
9. **UI / UX Requirements:** OTP input, recovery-code link and remember-device toggle.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP026AUTH09 — MFA Setup

1. **Page ID:** `TP026AUTH09`
2. **Page Name:** MFA Setup
3. **Route / URL:** `/settings/security/mfa`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the MFA Setup experience and workflow described by the source: Choose passkey or authenticator app; QR code, verification code and display/download of recovery codes.
7. **Required Components:** QR plus manual key, stepper and backup-code step.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Choose passkey or authenticator app; QR code, verification code and display/download of recovery codes.
9. **UI / UX Requirements:** QR plus manual key, stepper and backup-code step.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP027AUTH10 — Recovery Codes

1. **Page ID:** `TP027AUTH10`
2. **Page Name:** Recovery Codes
3. **Route / URL:** `/settings/security/recovery`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Recovery Codes experience and workflow described by the source: Remaining codes; generate a new set after step-up authentication; one-time-display warning.
7. **Required Components:** Monospaced code grid, copy/download and warning banner.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Remaining codes; generate a new set after step-up authentication; one-time-display warning.
9. **UI / UX Requirements:** Monospaced code grid, copy/download and warning banner.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP028AUTH11 — Account Recovery

1. **Page ID:** `TP028AUTH11`
2. **Page Name:** Account Recovery
3. **Route / URL:** `/recover`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Account Recovery experience and workflow described by the source: Identity-verification steps when MFA is lost, information about the cooling-off period and support link.
7. **Required Components:** Stepper, identity check and clear risk notice.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Identity-verification steps when MFA is lost, information about the cooling-off period and support link.
9. **UI / UX Requirements:** Stepper, identity check and clear risk notice.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP029AUTH12 — New Device Approval

1. **Page ID:** `TP029AUTH12`
2. **Page Name:** New Device Approval
3. **Route / URL:** `/auth/device-approve`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the New Device Approval experience and workflow described by the source: New-device information (location and browser) and approve/deny actions.
7. **Required Components:** Device/location card; Approve and Deny have equal prominence.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** New-device information (location and browser) and approve/deny actions.
9. **UI / UX Requirements:** Device/location card; Approve and Deny have equal prominence.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP030AUTH13 — Re-authentication

1. **Page ID:** `TP030AUTH13`
2. **Page Name:** Re-authentication
3. **Route / URL:** `/reauth`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Re-authentication experience and workflow described by the source: Password/MFA challenge before a sensitive action; explain the action being authorized.
7. **Required Components:** Modal, password/MFA and simple Cancel action.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Password/MFA challenge before a sensitive action; explain the action being authorized.
9. **UI / UX Requirements:** Modal, password/MFA and simple Cancel action.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP031AUTH14 — Organization Invite Accept

1. **Page ID:** `TP031AUTH14`
2. **Page Name:** Organization Invite Accept
3. **Route / URL:** `/invite/org/[token]`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Organization Invite Accept experience and workflow described by the source: Organization name, proposed role and Accept/Decline actions.
7. **Required Components:** Organization card and role summary; Accept/Decline.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Organization name, proposed role and Accept/Decline actions.
9. **UI / UX Requirements:** Organization card and role summary; Accept/Decline.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP032AUTH15 — Account Locked / Suspended

1. **Page ID:** `TP032AUTH15`
2. **Page Name:** Account Locked / Suspended
3. **Route / URL:** `/account/status`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Account Locked / Suspended experience and workflow described by the source: Reason, duration, appeal form and support link.
7. **Required Components:** Reason and duration banner, Appeal CTA and support link.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reason, duration, appeal form and support link.
9. **UI / UX Requirements:** Reason and duration banner, Appeal CTA and support link.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP033AUTH16 — Consent / Policy Update

1. **Page ID:** `TP033AUTH16`
2. **Page Name:** Consent / Policy Update
3. **Route / URL:** `/consent`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Consent / Policy Update experience and workflow described by the source: Summary of new Terms/Privacy; required consent blocks access where legally/product-required.
7. **Required Components:** Summary plus change comparison, Accept CTA and full-text link.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Summary of new Terms/Privacy; required consent blocks access where legally/product-required.
9. **UI / UX Requirements:** Summary plus change comparison, Accept CTA and full-text link.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP034AUTH17 — Logout

1. **Page ID:** `TP034AUTH17`
2. **Page Name:** Logout
3. **Route / URL:** `/logout`
4. **Access Level:** Guest and signed-in user, depending on the authentication flow
5. **Required Role / Permission:** Guest for public steps; authenticated account owner for protected steps.
6. **Page Purpose:** Provide the Logout experience and workflow described by the source: Confirm logout and offer “log out from all devices”.
7. **Required Components:** Confirmation toast and all-devices option.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Confirm logout and offer “log out from all devices”.
9. **UI / UX Requirements:** Confirmation toast and all-devices option.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP035ONB01 — Welcome

1. **Page ID:** `TP035ONB01`
2. **Page Name:** Welcome
3. **Route / URL:** `/onboarding`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Welcome experience and workflow described by the source: Welcome, three-step stepper, Skip, interests, module pinning and tab customization.
7. **Required Components:** Three-step stepper and Skip option.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Welcome, three-step stepper, Skip, interests, module pinning and tab customization.
9. **UI / UX Requirements:** Three-step stepper and Skip option.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP036ONB02 — Interests

1. **Page ID:** `TP036ONB02`
2. **Page Name:** Interests
3. **Route / URL:** `/onboarding/interests`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Interests experience and workflow described by the source: Module-based category chips and minimum selection guidance.
7. **Required Components:** Multi-select chips, minimum-three hint and Skip.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Module-based category chips and minimum selection guidance.
9. **UI / UX Requirements:** Multi-select chips, minimum-three hint and Skip.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP037ONB03 — Module Pinning

1. **Page ID:** `TP037ONB03`
2. **Page Name:** Module Pinning
3. **Route / URL:** `/onboarding/modules`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Module Pinning experience and workflow described by the source: Choose which modules appear in the tab bar and reorder them by dragging.
7. **Required Components:** Module-card toggles and tab preview.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Choose which modules appear in the tab bar and reorder them by dragging.
9. **UI / UX Requirements:** Module-card toggles and tab preview.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP038ONB04 — Follow Suggestions

1. **Page ID:** `TP038ONB04`
2. **Page Name:** Follow Suggestions
3. **Route / URL:** `/onboarding/follow`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Follow Suggestions experience and workflow described by the source: Suggested creators, groups and topics with Follow action.
7. **Required Components:** Profile-card list, Follow All and Skip.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Suggested creators, groups and topics with Follow action.
9. **UI / UX Requirements:** Profile-card list, Follow All and Skip.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP039ONB05 — Profile Setup

1. **Page ID:** `TP039ONB05`
2. **Page Name:** Profile Setup
3. **Route / URL:** `/onboarding/profile`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Profile Setup experience and workflow described by the source: Photo, name, username, bio and profile-completion meter.
7. **Required Components:** Avatar upload, inline validation and Skip.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Photo, name, username, bio and profile-completion meter.
9. **UI / UX Requirements:** Avatar upload, inline validation and Skip.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP040ONB06 — Permissions

1. **Page ID:** `TP040ONB06`
2. **Page Name:** Permissions
3. **Route / URL:** `/onboarding/permissions`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Permissions experience and workflow described by the source: Explain notification permission and optional location permission.
7. **Required Components:** Request one permission at a time and explain why it is needed.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Explain notification permission and optional location permission.
9. **UI / UX Requirements:** Request one permission at a time and explain why it is needed.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP041ONB07 — Role Introduction

1. **Page ID:** `TP041ONB07`
2. **Page Name:** Role Introduction
3. **Route / URL:** `/onboarding/roles`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Role Introduction experience and workflow described by the source: Opportunities to become a Creator, Seller or Instructor, with a “Later” option.
7. **Required Components:** Role cards, benefits checklist and Start CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Opportunities to become a Creator, Seller or Instructor, with a “Later” option.
9. **UI / UX Requirements:** Role cards, benefits checklist and Start CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP042USR01 — Universal Home

1. **Page ID:** `TP042USR01`
2. **Page Name:** Universal Home
3. **Route / URL:** `/home`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Universal Home experience and workflow described by the source: Module switcher, personalized feed/recommendations, daily quiz, streak, next-best action and notification summary.
7. **Required Components:** Module tab bar, mixed cards and skeleton loading.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Module switcher, personalized feed/recommendations, daily quiz, streak, next-best action and notification summary.
9. **UI / UX Requirements:** Module tab bar, mixed cards and skeleton loading.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP043USR02 — Notifications

1. **Page ID:** `TP043USR02`
2. **Page Name:** Notifications
3. **Route / URL:** `/notifications`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Notifications experience and workflow described by the source: Group by date; All/Module/Unread filters; mark all as read; swipe actions.
7. **Required Components:** Unread dot and swipe actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Group by date; All/Module/Unread filters; mark all as read; swipe actions.
9. **UI / UX Requirements:** Unread dot and swipe actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP044USR03 — Saved / Bookmarks

1. **Page ID:** `TP044USR03`
2. **Page Name:** Saved / Bookmarks
3. **Route / URL:** `/saved`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Saved / Bookmarks experience and workflow described by the source: Module tabs, collections and remove action.
7. **Required Components:** Grid/list toggle, type filter and collection folders.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Module tabs, collections and remove action.
9. **UI / UX Requirements:** Grid/list toggle, type filter and collection folders.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP045USR04 — Activity History

1. **Page ID:** `TP045USR04`
2. **Page Name:** Activity History
3. **Route / URL:** `/activity`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Activity History experience and workflow described by the source: Recent activity, filters and delete option.
7. **Required Components:** Timeline, type filter and delete item.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Recent activity, filters and delete option.
9. **UI / UX Requirements:** Timeline, type filter and delete item.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP046USR05 — My Roles & Workspaces

1. **Page ID:** `TP046USR05`
2. **Page Name:** My Roles & Workspaces
3. **Route / URL:** `/roles`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the My Roles & Workspaces experience and workflow described by the source: User's role list, dashboard link for each role and application status.
7. **Required Components:** Role-switcher cards and active badge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** User's role list, dashboard link for each role and application status.
9. **UI / UX Requirements:** Role-switcher cards and active badge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP047USR06 — Become a Role

1. **Page ID:** `TP047USR06`
2. **Page Name:** Become a Role
3. **Route / URL:** `/become/[role]`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Become a Role experience and workflow described by the source: Eligibility checklist, application form, document upload and Pending/Approved/Rejected status with reason.
7. **Required Components:** Role cards, requirements checklist and application stepper.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Eligibility checklist, application form, document upload and Pending/Approved/Rejected status with reason.
9. **UI / UX Requirements:** Role cards, requirements checklist and application stepper.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP048USR07 — Account Settings

1. **Page ID:** `TP048USR07`
2. **Page Name:** Account Settings
3. **Route / URL:** `/settings/account`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Account Settings experience and workflow described by the source: Name, username, email/phone changes (step-up), language, timezone, currency, privacy, security, notifications, language, theme, tab layout and data settings.
7. **Required Components:** Left navigation and right-side form; on mobile, list-to-detail navigation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Name, username, email/phone changes (step-up), language, timezone, currency, privacy, security, notifications, language, theme, tab layout and data settings.
9. **UI / UX Requirements:** Left navigation and right-side form; on mobile, list-to-detail navigation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP049USR08 — Profile Settings

1. **Page ID:** `TP049USR08`
2. **Page Name:** Profile Settings
3. **Route / URL:** `/settings/profile`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Profile Settings experience and workflow described by the source: Photo, cover image, bio, links and visibility.
7. **Required Components:** Live preview and inline editing.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Photo, cover image, bio, links and visibility.
9. **UI / UX Requirements:** Live preview and inline editing.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP050USR09 — Security Settings

1. **Page ID:** `TP050USR09`
2. **Page Name:** Security Settings
3. **Route / URL:** `/settings/security`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Security Settings experience and workflow described by the source: Change password, MFA, passkeys, active sessions/devices, login alerts and suspicious activity.
7. **Required Components:** Session list; visually separate dangerous actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Change password, MFA, passkeys, active sessions/devices, login alerts and suspicious activity.
9. **UI / UX Requirements:** Session list; visually separate dangerous actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP051USR10 — Privacy Settings

1. **Page ID:** `TP051USR10`
2. **Page Name:** Privacy Settings
3. **Route / URL:** `/settings/privacy`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Privacy Settings experience and workflow described by the source: Profile visibility, block list, hide name from leaderboard and tracking consent.
7. **Required Components:** Toggles with short explanations.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Profile visibility, block list, hide name from leaderboard and tracking consent.
9. **UI / UX Requirements:** Toggles with short explanations.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP052USR11 — Notification Settings

1. **Page ID:** `TP052USR11`
2. **Page Name:** Notification Settings
3. **Route / URL:** `/settings/notifications`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Notification Settings experience and workflow described by the source: Type-by-channel matrix and quiet hours/digest; security notifications cannot be disabled.
7. **Required Components:** Channel × notification-type matrix of toggles.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Type-by-channel matrix and quiet hours/digest; security notifications cannot be disabled.
9. **UI / UX Requirements:** Channel × notification-type matrix of toggles.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP053USR12 — Appearance Settings

1. **Page ID:** `TP053USR12`
2. **Page Name:** Appearance Settings
3. **Route / URL:** `/settings/appearance`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Appearance Settings experience and workflow described by the source: Theme, tab layout, density and font size.
7. **Required Components:** Theme preview and font-size slider.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Theme, tab layout, density and font size.
9. **UI / UX Requirements:** Theme preview and font-size slider.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP054USR13 — Connected Accounts

1. **Page ID:** `TP054USR13`
2. **Page Name:** Connected Accounts
3. **Route / URL:** `/settings/connections`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Connected Accounts experience and workflow described by the source: Social account connections and disconnect actions.
7. **Required Components:** App rows and Revoke button.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Social account connections and disconnect actions.
9. **UI / UX Requirements:** App rows and Revoke button.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP055USR14 — Developer Settings

1. **Page ID:** `TP055USR14`
2. **Page Name:** Developer Settings
3. **Route / URL:** `/settings/developer`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Developer Settings experience and workflow described by the source: API keys, webhooks and usage limits, when the user has the required role.
7. **Required Components:** Masked API keys, Copy and rotation confirmation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** API keys, webhooks and usage limits, when the user has the required role.
9. **UI / UX Requirements:** Masked API keys, Copy and rotation confirmation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP056USR15 — Data & Account Settings

1. **Page ID:** `TP056USR15`
2. **Page Name:** Data & Account Settings
3. **Route / URL:** `/settings/data`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Data & Account Settings experience and workflow described by the source: Request data export and delete account (step-up plus cooling-off period).
7. **Required Components:** Separate danger zone and confirmation modal.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Request data export and delete account (step-up plus cooling-off period).
9. **UI / UX Requirements:** Separate danger zone and confirmation modal.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP057USR16 — Verification / KYC

1. **Page ID:** `TP057USR16`
2. **Page Name:** Verification / KYC
3. **Route / URL:** `/settings/verification`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Verification / KYC experience and workflow described by the source: Verification level (Basic/Full), document upload, status and privacy explanation.
7. **Required Components:** Stepper, document-upload guide and status badge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Verification level (Basic/Full), document upload, status and privacy explanation.
9. **UI / UX Requirements:** Stepper, document-upload guide and status badge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP058USR17 — Subscription & Billing

1. **Page ID:** `TP058USR17`
2. **Page Name:** Subscription & Billing
3. **Route / URL:** `/billing`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Subscription & Billing experience and workflow described by the source: Current plan, upgrade/downgrade, invoices, payment methods and cancellation.
7. **Required Components:** Plan card, invoice table and cancellation confirmation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Current plan, upgrade/downgrade, invoices, payment methods and cancellation.
9. **UI / UX Requirements:** Plan card, invoice table and cancellation confirmation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP059USR18 — Addresses

1. **Page ID:** `TP059USR18`
2. **Page Name:** Addresses
3. **Route / URL:** `/settings/addresses`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Addresses experience and workflow described by the source: Address list, default address, add and edit.
7. **Required Components:** Address-card list and default badge.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Address list, default address, add and edit.
9. **UI / UX Requirements:** Address-card list and default badge.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP060USR19 — Referrals

1. **Page ID:** `TP060USR19`
2. **Page Name:** Referrals
3. **Route / URL:** `/referrals`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Referrals experience and workflow described by the source: Personal code/link, invitation status, earned rewards and sharing action.
7. **Required Components:** Share card, progress bar and reward list.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Personal code/link, invitation status, earned rewards and sharing action.
9. **UI / UX Requirements:** Share card, progress bar and reward list.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP061USR20 — Quests & Rewards

1. **Page ID:** `TP061USR20`
2. **Page Name:** Quests & Rewards
3. **Route / URL:** `/rewards`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Quests & Rewards experience and workflow described by the source: Active quests, levels/badges, streak and redeemable benefits.
7. **Required Components:** Quest cards, progress ring and Claim CTA.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Active quests, levels/badges, streak and redeemable benefits.
9. **UI / UX Requirements:** Quest cards, progress ring and Claim CTA.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP062USR21 — My KPI Dashboard

1. **Page ID:** `TP062USR21`
2. **Page Name:** My KPI Dashboard
3. **Route / URL:** `/me/performance`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the My KPI Dashboard experience and workflow described by the source: Personal metrics, targets versus achievements, trends, next-best action and rank.
7. **Required Components:** Stat cards, trend chart and goal progress.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Personal metrics, targets versus achievements, trends, next-best action and rank.
9. **UI / UX Requirements:** Stat cards, trend chart and goal progress.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP063BAL01 — Balance Overview

1. **Page ID:** `TP063BAL01`
2. **Page Name:** Balance Overview
3. **Route / URL:** `/balance`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Balance Overview experience and workflow described by the source: Four separate balance cards: Promotional Credits, Service Balance, Earnings Payable and Cash Reward; Pending/Available/Reserved states; recent transactions; top-up/withdrawal actions.
7. **Required Components:** Separate four balance cards, filterable list and quick actions.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Four separate balance cards: Promotional Credits, Service Balance, Earnings Payable and Cash Reward; Pending/Available/Reserved states; recent transactions; top-up/withdrawal actions.
9. **UI / UX Requirements:** Separate four balance cards, filterable list and quick actions.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP064BAL02 — Earnings

1. **Page ID:** `TP064BAL02`
2. **Page Name:** Earnings
3. **Route / URL:** `/balance/earnings`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Earnings experience and workflow described by the source: Earnings by source (Blog, Shop, Stock, Affiliate), filters and charts.
7. **Required Components:** Source-breakdown chart and Pending/Available tabs.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Earnings by source (Blog, Shop, Stock, Affiliate), filters and charts.
9. **UI / UX Requirements:** Source-breakdown chart and Pending/Available tabs.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP065BAL03 — Promotional Credits

1. **Page ID:** `TP065BAL03`
2. **Page Name:** Promotional Credits
3. **Route / URL:** `/balance/credits`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Promotional Credits experience and workflow described by the source: Credit list, expiry, usage rules and eligible spending destinations.
7. **Required Components:** Credit cards, expiry badges and usage list.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Credit list, expiry, usage rules and eligible spending destinations.
9. **UI / UX Requirements:** Credit cards, expiry badges and usage list.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP066BAL04 — Service Balance (Ad Budget)

1. **Page ID:** `TP066BAL04`
2. **Page Name:** Service Balance (Ad Budget)
3. **Route / URL:** `/balance/service`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Service Balance (Ad Budget) experience and workflow described by the source: Advance, used/remaining amounts, top-up if approved and refund policy.
7. **Required Components:** Balance card, top-up CTA and spend chart.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Advance, used/remaining amounts, top-up if approved and refund policy.
9. **UI / UX Requirements:** Balance card, top-up CTA and spend chart.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP067BAL05 — Transactions

1. **Page ID:** `TP067BAL05`
2. **Page Name:** Transactions
3. **Route / URL:** `/balance/transactions`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Transactions experience and workflow described by the source: Filterable ledger view, source module, status and receipt download.
7. **Required Components:** Filterable list, type icon and detail drawer.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Filterable ledger view, source module, status and receipt download.
9. **UI / UX Requirements:** Filterable list, type icon and detail drawer.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP068BAL06 — Statements

1. **Page ID:** `TP068BAL06`
2. **Page Name:** Statements
3. **Route / URL:** `/balance/statements`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Statements experience and workflow described by the source: Monthly/yearly statements in PDF/CSV.
7. **Required Components:** Month selector and PDF download.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Monthly/yearly statements in PDF/CSV.
9. **UI / UX Requirements:** Month selector and PDF download.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP069BAL07 — Payout Methods

1. **Page ID:** `TP069BAL07`
2. **Page Name:** Payout Methods
3. **Route / URL:** `/balance/methods`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Payout Methods experience and workflow described by the source: Bank/mobile-wallet methods, verification status and cooling-off notice when changing destination.
7. **Required Components:** Method cards, verified badge and add flow.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Bank/mobile-wallet methods, verification status and cooling-off notice when changing destination.
9. **UI / UX Requirements:** Method cards, verified badge and add flow.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP070BAL08 — Request Payout

1. **Page ID:** `TP070BAL08`
2. **Page Name:** Request Payout
3. **Route / URL:** `/balance/payout`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Request Payout experience and workflow described by the source: Amount, method, fee, estimated timing, step-up MFA and confirmation.
7. **Required Components:** Stepper, fee preview and confirmation.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Amount, method, fee, estimated timing, step-up MFA and confirmation.
9. **UI / UX Requirements:** Stepper, fee preview and confirmation.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP071BAL09 — Payout History

1. **Page ID:** `TP071BAL09`
2. **Page Name:** Payout History
3. **Route / URL:** `/balance/payouts`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Payout History experience and workflow described by the source: Requested/In Transit/Paid/Failed status, reason and receipt.
7. **Required Components:** Status-badge table and timeline.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Requested/In Transit/Paid/Failed status, reason and receipt.
9. **UI / UX Requirements:** Status-badge table and timeline.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP072BAL10 — Tax & Invoices

1. **Page ID:** `TP072BAL10`
2. **Page Name:** Tax & Invoices
3. **Route / URL:** `/balance/tax`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Tax & Invoices experience and workflow described by the source: Tax forms, invoices and annual summary.
7. **Required Components:** Table with downloads and tax-form status.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Tax forms, invoices and annual summary.
9. **UI / UX Requirements:** Table with downloads and tax-form status.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP073BAL11 — Refunds & Disputes

1. **Page ID:** `TP073BAL11`
2. **Page Name:** Refunds & Disputes
3. **Route / URL:** `/balance/disputes`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Refunds & Disputes experience and workflow described by the source: Active disputes, evidence upload, timeline and outcome.
7. **Required Components:** Case cards, status timeline and evidence upload.. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Active disputes, evidence upload, timeline and outcome.
9. **UI / UX Requirements:** Case cards, status timeline and evidence upload.. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP429SUP01 — Support Home

1. **Page ID:** `TP429SUP01`
2. **Page Name:** Support Home
3. **Route / URL:** `/support`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Support Home experience and workflow described by the source: Open tickets, create ticket, Help Center search, contact hours, estimated response time.
7. **Required Components:** Search bar; open tickets; new-ticket CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Open tickets, create ticket, Help Center search, contact hours, estimated response time.
9. **UI / UX Requirements:** Search bar; open tickets; new-ticket CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP430SUP02 — New Ticket

1. **Page ID:** `TP430SUP02`
2. **Page Name:** New Ticket
3. **Route / URL:** `/support/new`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the New Ticket experience and workflow described by the source: Topic and module, message, attachments, related order / payout / report link.
7. **Required Components:** Short form; category selector; file upload. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Topic and module, message, attachments, related order / payout / report link.
9. **UI / UX Requirements:** Short form; category selector; file upload. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP431SUP03 — My Tickets

1. **Page ID:** `TP431SUP03`
2. **Page Name:** My Tickets
3. **Route / URL:** `/support/tickets`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the My Tickets experience and workflow described by the source: Open / Waiting / Resolved statuses, filters, search.
7. **Required Components:** Status tabs; search. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Open / Waiting / Resolved statuses, filters, search.
9. **UI / UX Requirements:** Status tabs; search. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP432SUP04 — Ticket Detail

1. **Page ID:** `TP432SUP04`
2. **Page Name:** Ticket Detail
3. **Route / URL:** `/support/tickets/[id]`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Ticket Detail experience and workflow described by the source: Conversation, attachments, status timeline, reopen, post-resolution rating.
7. **Required Components:** Thread; status timeline; reopen / rate. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Conversation, attachments, status timeline, reopen, post-resolution rating.
9. **UI / UX Requirements:** Thread; status timeline; reopen / rate. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP433SUP05 — Decision Appeal

1. **Page ID:** `TP433SUP05`
2. **Page Name:** Decision Appeal
3. **Route / URL:** `/appeals/[id]`
4. **Access Level:** Signed-in user
5. **Required Role / Permission:** Authenticated USER; enforce ownership and resource-level permissions.
6. **Page Purpose:** Provide the Decision Appeal experience and workflow described by the source: Reason for content / account decision, appeal form, deadline, outcome.
7. **Required Components:** Decision summary; appeal form; deadline. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reason for content / account decision, appeal form, deadline, outcome.
9. **UI / UX Requirements:** Decision summary; appeal form; deadline. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP467AUTH18 — Active Sessions & Devices

1. **Page ID:** `TP467AUTH18`
2. **Page Name:** Active Sessions & Devices
3. **Route / URL:** `/settings/security/sessions`
4. **Access Level:** Signed-in account owner
5. **Required Role / Permission:** Signed-in account owner
6. **Page Purpose:** Provide the Active Sessions & Devices experience and workflow described by the source: Where supported by the provider, show active session/device metadata, last-seen time and revoke actions. Clearly label any limitation if full session visibility is unavailable.
7. **Required Components:** Session/device list; last-seen metadata; revoke action. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Where supported by the provider, show active session/device metadata, last-seen time and revoke actions. Clearly label any limitation if full session visibility is unavailable.
9. **UI / UX Requirements:** Session/device list; last-seen metadata; revoke action. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP468AUTH19 — Device Detail / Revoke

1. **Page ID:** `TP468AUTH19`
2. **Page Name:** Device Detail / Revoke
3. **Route / URL:** `/settings/security/sessions/[deviceId]`
4. **Access Level:** Signed-in account owner
5. **Required Role / Permission:** Signed-in account owner
6. **Page Purpose:** Provide the Device Detail / Revoke experience and workflow described by the source: Show device/session information and sign-in history; require step-up authentication; support revoke-one and revoke-all. Precise location must not be shown by default.
7. **Required Components:** Device detail; sign-in history; step-up challenge; revoke actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Show device/session information and sign-in history; require step-up authentication; support revoke-one and revoke-all. Precise location must not be shown by default.
9. **UI / UX Requirements:** Device detail; sign-in history; step-up challenge; revoke actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP469ORG01 — Organization Overview

1. **Page ID:** `TP469ORG01`
2. **Page Name:** Organization Overview
3. **Route / URL:** `/org/[orgSlug]`
4. **Access Level:** Organization member with scoped access
5. **Required Role / Permission:** Organization member with scoped access
6. **Page Purpose:** Provide the Organization Overview experience and workflow described by the source: Organization status, teams, pending approvals and scoped role navigation.
7. **Required Components:** Organization summary; team overview; pending approvals; scoped navigation. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Organization status, teams, pending approvals and scoped role navigation.
9. **UI / UX Requirements:** Organization summary; team overview; pending approvals; scoped navigation. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP470ORG02 — People & Teams

1. **Page ID:** `TP470ORG02`
2. **Page Name:** People & Teams
3. **Route / URL:** `/org/[orgSlug]/people`
4. **Access Level:** Organization member with people-read permission
5. **Required Role / Permission:** Organization member with people-read permission
6. **Page Purpose:** Provide the People & Teams experience and workflow described by the source: Member/employee directory, status, team/manager and scope-filtered access.
7. **Required Components:** People directory; team/manager filters; status indicators. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Member/employee directory, status, team/manager and scope-filtered access.
9. **UI / UX Requirements:** People directory; team/manager filters; status indicators. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP471ORG03 — Invite & Membership

1. **Page ID:** `TP471ORG03`
2. **Page Name:** Invite & Membership
3. **Route / URL:** `/org/[orgSlug]/people/invite`
4. **Access Level:** Organization member with invite/manage-members permission
5. **Required Role / Permission:** Organization member with invite/manage-members permission
6. **Page Purpose:** Provide the Invite & Membership experience and workflow described by the source: Invitee, minimum role/scope, approved expiry policy, review, and pending/accepted/expired/revoked states.
7. **Required Components:** Invitation form; role/scope selector; invitation status. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Invitee, minimum role/scope, approved expiry policy, review, and pending/accepted/expired/revoked states.
9. **UI / UX Requirements:** Invitation form; role/scope selector; invitation status. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP472HRMS01 — Employee Record

1. **Page ID:** `TP472HRMS01`
2. **Page Name:** Employee Record
3. **Route / URL:** `/org/[orgSlug]/hr/people/[employeeId]`
4. **Access Level:** HR-authorized staff with employee-record scope
5. **Required Role / Permission:** HR-authorized staff with employee-record scope
6. **Page Purpose:** Provide the Employee Record experience and workflow described by the source: Minimum HR profile, manager/team/employment status; highly restricted fields, audit and retention controls.
7. **Required Components:** Restricted employee profile; manager/team/status fields; audit view. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Minimum HR profile, manager/team/employment status; highly restricted fields, audit and retention controls.
9. **UI / UX Requirements:** Restricted employee profile; manager/team/status fields; audit view. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP473HRMS02 — HR Workflow Inbox

1. **Page ID:** `TP473HRMS02`
2. **Page Name:** HR Workflow Inbox
3. **Route / URL:** `/org/[orgSlug]/hr/workflows`
4. **Access Level:** HR/workflow approver with scoped permission
5. **Required Role / Permission:** HR/workflow approver with scoped permission
6. **Page Purpose:** Provide the HR Workflow Inbox experience and workflow described by the source: Joiner/mover/leaver and leave/request approvals; status, approver, evidence and audit.
7. **Required Components:** Workflow inbox; approval actions; evidence and audit timeline. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Joiner/mover/leaver and leave/request approvals; status, approver, evidence and audit.
9. **UI / UX Requirements:** Workflow inbox; approval actions; evidence and audit timeline. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP474LMS01 — Learning Catalog

1. **Page ID:** `TP474LMS01`
2. **Page Name:** Learning Catalog
3. **Route / URL:** `/learn`
4. **Access Level:** Guest for public catalog; USER for personalized enrollment state
5. **Required Role / Permission:** Guest for public catalog; USER for personalized enrollment state
6. **Page Purpose:** Provide the Learning Catalog experience and workflow described by the source: Published courses, accessibility/language, filters and enrollment state.
7. **Required Components:** Course cards; accessibility/language filters; enrollment status. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Published courses, accessibility/language, filters and enrollment state.
9. **UI / UX Requirements:** Course cards; accessibility/language filters; enrollment status. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP475LMS02 — Course Detail

1. **Page ID:** `TP475LMS02`
2. **Page Name:** Course Detail
3. **Route / URL:** `/learn/courses/[slug]`
4. **Access Level:** Guest for public details; eligible USER for enrollment
5. **Required Role / Permission:** Guest for public details; eligible USER for enrollment
6. **Page Purpose:** Provide the Course Detail experience and workflow described by the source: Version, outcomes, lessons, access/price only if approved, and enrollment CTA.
7. **Required Components:** Course overview; lesson list; enrollment CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Version, outcomes, lessons, access/price only if approved, and enrollment CTA.
9. **UI / UX Requirements:** Course overview; lesson list; enrollment CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP476LMS03 — Course Player & Progress

1. **Page ID:** `TP476LMS03`
2. **Page Name:** Course Player & Progress
3. **Route / URL:** `/learn/courses/[courseId]/learn`
4. **Access Level:** Enrolled USER
5. **Required Role / Permission:** Enrolled USER
6. **Page Purpose:** Provide the Course Player & Progress experience and workflow described by the source: Lesson, save/resume, progress, offline and error states.
7. **Required Components:** Lesson player; progress indicator; save/resume controls. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Lesson, save/resume, progress, offline and error states.
9. **UI / UX Requirements:** Lesson player; progress indicator; save/resume controls. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP477LMS04 — Assessment

1. **Page ID:** `TP477LMS04`
2. **Page Name:** Assessment
3. **Route / URL:** `/learn/assessments/[assessmentId]`
4. **Access Level:** Enrolled USER with assessment access
5. **Required Role / Permission:** Enrolled USER with assessment access
6. **Page Purpose:** Provide the Assessment experience and workflow described by the source: Versioned questions, attempts, server-side result, retry and appeal rules.
7. **Required Components:** Assessment interface; attempt counter; result/appeal view. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Versioned questions, attempts, server-side result, retry and appeal rules.
9. **UI / UX Requirements:** Assessment interface; attempt counter; result/appeal view. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP478LMS05 — Certificate Detail

1. **Page ID:** `TP478LMS05`
2. **Page Name:** Certificate Detail
3. **Route / URL:** `/learn/certificates/[certificateId]`
4. **Access Level:** Public verification view; owner download requires USER
5. **Required Role / Permission:** Public verification view; owner download requires USER
6. **Page Purpose:** Provide the Certificate Detail experience and workflow described by the source: Issuer, course version, issue/revoke status, verification and download.
7. **Required Components:** Certificate view; verification status; download action. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Issuer, course version, issue/revoke status, verification and download.
9. **UI / UX Requirements:** Certificate view; verification status; download action. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP479LMS06 — Instructor Course Studio

1. **Page ID:** `TP479LMS06`
2. **Page Name:** Instructor Course Studio
3. **Route / URL:** `/learn/studio/courses`
4. **Access Level:** Approved instructor role; earnings only after approval
5. **Required Role / Permission:** Approved instructor role; earnings only after approval
6. **Page Purpose:** Provide the Instructor Course Studio experience and workflow described by the source: Draft/version/review/publish; enrollment and earnings only if approved.
7. **Required Components:** Course editor; version history; review/publish workflow. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Draft/version/review/publish; enrollment and earnings only if approved.
9. **UI / UX Requirements:** Course editor; version history; review/publish workflow. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 91. **IDs:** TP001PUB01, TP002PUB02, TP003PUB03, TP004PUB04, TP005PUB05, TP006PUB06, TP007PUB07, TP008PUB08, TP009PUB09, TP010PUB10, TP011PUB11, TP012PUB12, TP013PUB13, TP014PUB14, TP015PUB15, TP016PUB16, TP017PUB17, TP018AUTH01, TP019AUTH02, TP020AUTH03, TP021AUTH04, TP022AUTH05, TP023AUTH06, TP024AUTH07, TP025AUTH08, TP026AUTH09, TP027AUTH10, TP028AUTH11, TP029AUTH12, TP030AUTH13, TP031AUTH14, TP032AUTH15, TP033AUTH16, TP034AUTH17, TP035ONB01, TP036ONB02, TP037ONB03, TP038ONB04, TP039ONB05, TP040ONB06, TP041ONB07, TP042USR01, TP043USR02, TP044USR03, TP045USR04, TP046USR05, TP047USR06, TP048USR07, TP049USR08, TP050USR09, TP051USR10, TP052USR11, TP053USR12, TP054USR13, TP055USR14, TP056USR15, TP057USR16, TP058USR17, TP059USR18, TP060USR19, TP061USR20, TP062USR21, TP063BAL01, TP064BAL02, TP065BAL03, TP066BAL04, TP067BAL05, TP068BAL06, TP069BAL07, TP070BAL08, TP071BAL09, TP072BAL10, TP073BAL11, TP429SUP01, TP430SUP02, TP431SUP03, TP432SUP04, TP433SUP05, TP467AUTH18, TP468AUTH19, TP469ORG01, TP470ORG02, TP471ORG03, TP472HRMS01, TP473HRMS02, TP474LMS01, TP475LMS02, TP476LMS03, TP477LMS04, TP478LMS05, TP479LMS06.
