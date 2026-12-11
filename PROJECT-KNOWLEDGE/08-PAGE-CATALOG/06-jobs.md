# Page Catalog — Jobs

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Page entries

### TP286JOB01 — Jobs Home

1. **Page ID:** `TP286JOB01`
2. **Page Name:** Jobs Home
3. **Route / URL:** `/jobs`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Jobs Home experience and workflow described by the source: Prominent search, recommendations, categories, popular companies, smart filters.
7. **Required Components:** Large search + smart filters. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Prominent search, recommendations, categories, popular companies, smart filters.
9. **UI / UX Requirements:** Large search + smart filters. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP287JOB02 — Job Search

1. **Page ID:** `TP287JOB02`
2. **Page Name:** Job Search
3. **Route / URL:** `/jobs/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Job Search experience and workflow described by the source: Results and preview pane; filters for type, experience, salary, remote status, and date; saved searches for signed-in users.
7. **Required Components:** Desktop master-detail, two columns. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Results and preview pane; filters for type, experience, salary, remote status, and date; saved searches for signed-in users.
9. **UI / UX Requirements:** Desktop master-detail, two columns. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP288JOB03 — Job Detail

1. **Page ID:** `TP288JOB03`
2. **Page Name:** Job Detail
3. **Route / URL:** `/jobs/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Job Detail experience and workflow described by the source: Title, company, salary when available, description, requirements, benefits, sticky Apply, Save, Share, related jobs, JobPosting structured data.
7. **Required Components:** Sticky Apply. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Title, company, salary when available, description, requirements, benefits, sticky Apply, Save, Share, related jobs, JobPosting structured data.
9. **UI / UX Requirements:** Sticky Apply. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP289JOB04 — Company Page

1. **Page ID:** `TP289JOB04`
2. **Page Name:** Company Page
3. **Route / URL:** `/jobs/company/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Company Page experience and workflow described by the source: Overview, culture, open roles, location, Follow.
7. **Required Components:** Cover; About; open jobs; reviews. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Overview, culture, open roles, location, Follow.
9. **UI / UX Requirements:** Cover; About; open jobs; reviews. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP290JOB05 — SEO: Category / Location

1. **Page ID:** `TP290JOB05`
2. **Page Name:** SEO: Category / Location
3. **Route / URL:** `/jobs/c/[cat]`, `/jobs/in/[city]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the SEO: Category / Location experience and workflow described by the source: Job listings, average salary, filters.
7. **Required Components:** Landing list; filter chips; breadcrumbs. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Job listings, average salary, filters.
9. **UI / UX Requirements:** Landing list; filter chips; breadcrumbs. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP291JOB06 — Salary Insights

1. **Page ID:** `TP291JOB06`
2. **Page Name:** Salary Insights
3. **Route / URL:** `/jobs/salaries`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Salary Insights experience and workflow described by the source: Salary ranges and trends by role.
7. **Required Components:** Range chart; filters; source note. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Salary ranges and trends by role.
9. **UI / UX Requirements:** Range chart; filters; source note. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP292JOB07 — For Employers

1. **Page ID:** `TP292JOB07`
2. **Page Name:** For Employers
3. **Route / URL:** `/jobs/employers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the For Employers experience and workflow described by the source: Benefits, plans and pricing, Post a Job CTA.
7. **Required Components:** Value cards; pricing teaser; CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Benefits, plans and pricing, Post a Job CTA.
9. **UI / UX Requirements:** Value cards; pricing teaser; CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP293JOB08 — Gigs Home

1. **Page ID:** `TP293JOB08`
2. **Page Name:** Gigs Home
3. **Route / URL:** `/gigs`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gigs Home experience and workflow described by the source: Categories, popular gigs, freelancers.
7. **Required Components:** Category cards; search; top sellers. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Categories, popular gigs, freelancers.
9. **UI / UX Requirements:** Category cards; search; top sellers. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP294JOB09 — Gig Detail

1. **Page ID:** `TP294JOB09`
2. **Page Name:** Gig Detail
3. **Route / URL:** `/gigs/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gig Detail experience and workflow described by the source: Basic / Standard / Pro packages, description, reviews, freelancer profile, order action.
7. **Required Components:** Gallery; package tabs; sticky order. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Basic / Standard / Pro packages, description, reviews, freelancer profile, order action.
9. **UI / UX Requirements:** Gallery; package tabs; sticky order. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP295JOB10 — Talent Profile

1. **Page ID:** `TP295JOB10`
2. **Page Name:** Talent Profile
3. **Route / URL:** `/talent/[username]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Talent Profile experience and workflow described by the source: Skills, portfolio, reviews, Hire / Message.
7. **Required Components:** Header; portfolio; reviews; contact CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Skills, portfolio, reviews, Hire / Message.
9. **UI / UX Requirements:** Header; portfolio; reviews; contact CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP296JOB11 — Apply Flow

1. **Page ID:** `TP296JOB11`
2. **Page Name:** Apply Flow
3. **Route / URL:** `/jobs/[slug]/apply`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Apply Flow experience and workflow described by the source: Resume → questions → review → submit; save draft.
7. **Required Components:** Stepper. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Resume → questions → review → submit; save draft.
9. **UI / UX Requirements:** Stepper. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP297JOB12 — My Applications

1. **Page ID:** `TP297JOB12`
2. **Page Name:** My Applications
3. **Route / URL:** `/jobs/me/applications`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Applications experience and workflow described by the source: Applied / Viewed / Interview / Offer / Rejected status tabs.
7. **Required Components:** Status badges. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Applied / Viewed / Interview / Offer / Rejected status tabs.
9. **UI / UX Requirements:** Status badges. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP298JOB13 — Application Detail

1. **Page ID:** `TP298JOB13`
2. **Page Name:** Application Detail
3. **Route / URL:** `/jobs/me/applications/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Application Detail experience and workflow described by the source: Timeline, messages, withdraw action.
7. **Required Components:** Status timeline; message thread. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Timeline, messages, withdraw action.
9. **UI / UX Requirements:** Status timeline; message thread. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP299JOB14 — Saved Jobs

1. **Page ID:** `TP299JOB14`
2. **Page Name:** Saved Jobs
3. **Route / URL:** `/jobs/me/saved`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Saved Jobs experience and workflow described by the source: Saved jobs and expiry alerts.
7. **Required Components:** Card list; remove; alert toggle. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Saved jobs and expiry alerts.
9. **UI / UX Requirements:** Card list; remove; alert toggle. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP300JOB15 — Job Alerts

1. **Page ID:** `TP300JOB15`
2. **Page Name:** Job Alerts
3. **Route / URL:** `/jobs/me/alerts`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Job Alerts experience and workflow described by the source: Saved searches, frequency, channels.
7. **Required Components:** Alert cards; frequency selector. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Saved searches, frequency, channels.
9. **UI / UX Requirements:** Alert cards; frequency selector. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP301JOB16 — Resume Builder

1. **Page ID:** `TP301JOB16`
2. **Page Name:** Resume Builder
3. **Route / URL:** `/jobs/me/resume`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Resume Builder experience and workflow described by the source: Section editor, live preview, templates, PDF export.
7. **Required Components:** Split editor. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Section editor, live preview, templates, PDF export.
9. **UI / UX Requirements:** Split editor. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP302JOB17 — My Job Profile

1. **Page ID:** `TP302JOB17`
2. **Page Name:** My Job Profile
3. **Route / URL:** `/jobs/me/profile`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Job Profile experience and workflow described by the source: Skills, experience, education, portfolio, preferences, recruiter visibility.
7. **Required Components:** Section cards; completeness meter. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Skills, experience, education, portfolio, preferences, recruiter visibility.
9. **UI / UX Requirements:** Section cards; completeness meter. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP303JOB18 — Recommended Jobs

1. **Page ID:** `TP303JOB18`
2. **Page Name:** Recommended Jobs
3. **Route / URL:** `/jobs/me/recommended`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Recommended Jobs experience and workflow described by the source: AI-matched jobs, match explanations, “Not interested” action.
7. **Required Components:** Match percentage badge; dismiss. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** AI-matched jobs, match explanations, “Not interested” action.
9. **UI / UX Requirements:** Match percentage badge; dismiss. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP304JOB19 — Interviews

1. **Page ID:** `TP304JOB19`
2. **Page Name:** Interviews
3. **Route / URL:** `/jobs/me/interviews`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Interviews experience and workflow described by the source: Schedule, meeting link, preparation tips.
7. **Required Components:** Calendar / list; join; reschedule. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Schedule, meeting link, preparation tips.
9. **UI / UX Requirements:** Calendar / list; join; reschedule. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP305JOB20 — Assessments

1. **Page ID:** `TP305JOB20`
2. **Page Name:** Assessments
3. **Route / URL:** `/jobs/me/assessments`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Assessments experience and workflow described by the source: Assessments, time limits, results.
7. **Required Components:** Timer; progress; distraction-free. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Assessments, time limits, results.
9. **UI / UX Requirements:** Timer; progress; distraction-free. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP306JOB21 — Offers

1. **Page ID:** `TP306JOB21`
2. **Page Name:** Offers
3. **Route / URL:** `/jobs/me/offers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Offers experience and workflow described by the source: Offer details; accept, decline, or negotiate.
7. **Required Components:** Offer card; confirm accept / decline. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Offer details; accept, decline, or negotiate.
9. **UI / UX Requirements:** Offer card; confirm accept / decline. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP307JOB22 — Gig Orders

1. **Page ID:** `TP307JOB22`
2. **Page Name:** Gig Orders
3. **Route / URL:** `/gigs/me/orders`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gig Orders experience and workflow described by the source: Purchased gigs, delivery, revisions, reviews.
7. **Required Components:** Status tabs; delivery timeline; chat. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Purchased gigs, delivery, revisions, reviews.
9. **UI / UX Requirements:** Status tabs; delivery timeline; chat. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP308JOB23 — Employer Dashboard

1. **Page ID:** `TP308JOB23`
2. **Page Name:** Employer Dashboard
3. **Route / URL:** `/employer`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Employer Dashboard experience and workflow described by the source: Active jobs, new applications, interviews today, metrics.
7. **Required Components:** Stat cards; pipeline summary. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Active jobs, new applications, interviews today, metrics.
9. **UI / UX Requirements:** Stat cards; pipeline summary. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP309JOB24 — Company Profile

1. **Page ID:** `TP309JOB24`
2. **Page Name:** Company Profile
3. **Route / URL:** `/employer/company`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Company Profile experience and workflow described by the source: Logo, description, culture, photos, verification status.
7. **Required Components:** Live preview; branding form. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Logo, description, culture, photos, verification status.
9. **UI / UX Requirements:** Live preview; branding form. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP310JOB25 — Post a Job

1. **Page ID:** `TP310JOB25`
2. **Page Name:** Post a Job
3. **Route / URL:** `/employer/jobs/new`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Post a Job experience and workflow described by the source: Basic details, description, requirements, salary, screening questions, pipeline stages, preview, publish / boost.
7. **Required Components:** Stepper; template selector; preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Basic details, description, requirements, salary, screening questions, pipeline stages, preview, publish / boost.
9. **UI / UX Requirements:** Stepper; template selector; preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP311JOB26 — My Jobs

1. **Page ID:** `TP311JOB26`
2. **Page Name:** My Jobs
3. **Route / URL:** `/employer/jobs`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Jobs experience and workflow described by the source: Status, application count, expiry, renew / close.
7. **Required Components:** Status tabs; table; row actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Status, application count, expiry, renew / close.
9. **UI / UX Requirements:** Status tabs; table; row actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP312JOB27 — Applicant Pipeline

1. **Page ID:** `TP312JOB27`
2. **Page Name:** Applicant Pipeline
3. **Route / URL:** `/employer/jobs/[id]/pipeline`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Applicant Pipeline experience and workflow described by the source: Kanban: Applied → Screen → Interview → Offer → Hired; drag and drop; bulk actions; candidates.
7. **Required Components:** Drag-and-drop Kanban. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Kanban: Applied → Screen → Interview → Offer → Hired; drag and drop; bulk actions; candidates.
9. **UI / UX Requirements:** Drag-and-drop Kanban. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP313JOB28 — Candidate Profile

1. **Page ID:** `TP313JOB28`
2. **Page Name:** Candidate Profile
3. **Route / URL:** `/employer/candidates/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Candidate Profile experience and workflow described by the source: Resume, answers, notes, score, explainable AI match, messaging.
7. **Required Components:** Resume viewer; notes; stage selector. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Resume, answers, notes, score, explainable AI match, messaging.
9. **UI / UX Requirements:** Resume viewer; notes; stage selector. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP314JOB29 — Talent Search

1. **Page ID:** `TP314JOB29`
2. **Page Name:** Talent Search
3. **Route / URL:** `/employer/talent`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Talent Search experience and workflow described by the source: Skill / location filters, saved lists, contact.
7. **Required Components:** Filters + result cards; save search. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Skill / location filters, saved lists, contact.
9. **UI / UX Requirements:** Filters + result cards; save search. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP315JOB30 — Interview Scheduler

1. **Page ID:** `TP315JOB30`
2. **Page Name:** Interview Scheduler
3. **Route / URL:** `/employer/interviews`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Interview Scheduler experience and workflow described by the source: Calendar, proposed times, meeting links, reminders.
7. **Required Components:** Calendar grid; slot picker; invite. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Calendar, proposed times, meeting links, reminders.
9. **UI / UX Requirements:** Calendar grid; slot picker; invite. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP316JOB31 — Offers

1. **Page ID:** `TP316JOB31`
2. **Page Name:** Offers
3. **Route / URL:** `/employer/offers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Offers experience and workflow described by the source: Create and send offers; status.
7. **Required Components:** Offer form; template; status. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create and send offers; status.
9. **UI / UX Requirements:** Offer form; template; status. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP317JOB32 — Assessments Builder

1. **Page ID:** `TP317JOB32`
2. **Page Name:** Assessments Builder
3. **Route / URL:** `/employer/assessments`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Assessments Builder experience and workflow described by the source: Create assessments, assign them, view results.
7. **Required Components:** Question editor; preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create assessments, assign them, view results.
9. **UI / UX Requirements:** Question editor; preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP318JOB33 — Team & Roles

1. **Page ID:** `TP318JOB33`
2. **Page Name:** Team & Roles
3. **Route / URL:** `/employer/team`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Team & Roles experience and workflow described by the source: Invite recruiters; role and job-scoped access.
7. **Required Components:** Member table; role selector. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Invite recruiters; role and job-scoped access.
9. **UI / UX Requirements:** Member table; role selector. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP319JOB34 — Analytics

1. **Page ID:** `TP319JOB34`
2. **Page Name:** Analytics
3. **Route / URL:** `/employer/analytics`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Analytics experience and workflow described by the source: Application sources, time-to-hire, hiring funnel.
7. **Required Components:** Chart + table. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Application sources, time-to-hire, hiring funnel.
9. **UI / UX Requirements:** Chart + table. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP320JOB35 — Plans & Billing

1. **Page ID:** `TP320JOB35`
2. **Page Name:** Plans & Billing
3. **Route / URL:** `/employer/billing`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Plans & Billing experience and workflow described by the source: Plans, job-post credits, invoices.
7. **Required Components:** Plan cards; invoice table. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Plans, job-post credits, invoices.
9. **UI / UX Requirements:** Plan cards; invoice table. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP321JOB36 — Gig Studio

1. **Page ID:** `TP321JOB36`
2. **Page Name:** Gig Studio
3. **Route / URL:** `/gigs/studio`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gig Studio experience and workflow described by the source: Create / edit gigs, orders, proposals, earnings linked to Balance Hub.
7. **Required Components:** Gig editor; package form; preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create / edit gigs, orders, proposals, earnings linked to Balance Hub.
9. **UI / UX Requirements:** Gig editor; package form; preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP322JOB37 — Job Moderation

1. **Page ID:** `TP322JOB37`
2. **Page Name:** Job Moderation
3. **Route / URL:** `/admin/jobs/review`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Job Moderation experience and workflow described by the source: Scam, duplicate, or policy-violating jobs and actions.
7. **Required Components:** Queue table; filters; bulk actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Scam, duplicate, or policy-violating jobs and actions.
9. **UI / UX Requirements:** Queue table; filters; bulk actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP323JOB38 — Company Verification

1. **Page ID:** `TP323JOB38`
2. **Page Name:** Company Verification
3. **Route / URL:** `/admin/jobs/companies`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Company Verification experience and workflow described by the source: Verification requests, documents, badges.
7. **Required Components:** Document viewer; checklist. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Verification requests, documents, badges.
9. **UI / UX Requirements:** Document viewer; checklist. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP324JOB39 — Employer Approvals

1. **Page ID:** `TP324JOB39`
2. **Page Name:** Employer Approvals
3. **Route / URL:** `/admin/jobs/employers`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Employer Approvals experience and workflow described by the source: New employers, limits, suspension.
7. **Required Components:** Queue table; filters; bulk actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** New employers, limits, suspension.
9. **UI / UX Requirements:** Queue table; filters; bulk actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP325JOB40 — Reports

1. **Page ID:** `TP325JOB40`
2. **Page Name:** Reports
3. **Route / URL:** `/admin/jobs/reports`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Reports experience and workflow described by the source: Reported jobs / profiles and actions.
7. **Required Components:** Queue table; filters; bulk actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Reported jobs / profiles and actions.
9. **UI / UX Requirements:** Queue table; filters; bulk actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP326JOB41 — Taxonomy

1. **Page ID:** `TP326JOB41`
2. **Page Name:** Taxonomy
3. **Route / URL:** `/admin/jobs/taxonomy`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Taxonomy experience and workflow described by the source: Categories, skills, titles, merging.
7. **Required Components:** Tree; merge. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Categories, skills, titles, merging.
9. **UI / UX Requirements:** Tree; merge. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP327JOB42 — Featured Jobs

1. **Page ID:** `TP327JOB42`
2. **Page Name:** Featured Jobs
3. **Route / URL:** `/admin/jobs/featured`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Featured Jobs experience and workflow described by the source: Pin, reorder, schedule.
7. **Required Components:** Sortable list; schedule. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Pin, reorder, schedule.
9. **UI / UX Requirements:** Sortable list; schedule. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP328JOB43 — AI Match Tuning

1. **Page ID:** `TP328JOB43`
2. **Page Name:** AI Match Tuning
3. **Route / URL:** `/admin/jobs/ai-match`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the AI Match Tuning experience and workflow described by the source: Weights, fairness audits, result review.
7. **Required Components:** Weight sliders; preview; version. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Weights, fairness audits, result review.
9. **UI / UX Requirements:** Weight sliders; preview; version. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP329JOB44 — Scam Detection

1. **Page ID:** `TP329JOB44`
2. **Page Name:** Scam Detection
3. **Route / URL:** `/admin/jobs/scams`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Scam Detection experience and workflow described by the source: Suspicious employers, signals, blocking.
7. **Required Components:** Flag table; signals; block. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Suspicious employers, signals, blocking.
9. **UI / UX Requirements:** Flag table; signals; block. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP330JOB45 — Pricing & Plans

1. **Page ID:** `TP330JOB45`
2. **Page Name:** Pricing & Plans
3. **Route / URL:** `/admin/jobs/plans`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Pricing & Plans experience and workflow described by the source: Posting prices, plans, promotions.
7. **Required Components:** Plan matrix; inline edit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Posting prices, plans, promotions.
9. **UI / UX Requirements:** Plan matrix; inline edit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP331JOB46 — Gigs Moderation

1. **Page ID:** `TP331JOB46`
2. **Page Name:** Gigs Moderation
3. **Route / URL:** `/admin/jobs/gigs`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gigs Moderation experience and workflow described by the source: Gig reviews and policy violations.
7. **Required Components:** Queue table; filters; bulk actions. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Gig reviews and policy violations.
9. **UI / UX Requirements:** Queue table; filters; bulk actions. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP332JOB47 — Gig Disputes

1. **Page ID:** `TP332JOB47`
2. **Page Name:** Gig Disputes
3. **Route / URL:** `/admin/jobs/gig-disputes`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Gig Disputes experience and workflow described by the source: Mediation, evidence, decisions.
7. **Required Components:** Case table; evidence. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Mediation, evidence, decisions.
9. **UI / UX Requirements:** Case table; evidence. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP333JOB48 — Candidate Data Requests

1. **Page ID:** `TP333JOB48`
2. **Page Name:** Candidate Data Requests
3. **Route / URL:** `/admin/jobs/privacy`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Candidate Data Requests experience and workflow described by the source: Data export / deletion requests and deadlines.
7. **Required Components:** Request queue; deadline badge. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Data export / deletion requests and deadlines.
9. **UI / UX Requirements:** Request queue; deadline badge. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 48. **IDs:** TP286JOB01, TP287JOB02, TP288JOB03, TP289JOB04, TP290JOB05, TP291JOB06, TP292JOB07, TP293JOB08, TP294JOB09, TP295JOB10, TP296JOB11, TP297JOB12, TP298JOB13, TP299JOB14, TP300JOB15, TP301JOB16, TP302JOB17, TP303JOB18, TP304JOB19, TP305JOB20, TP306JOB21, TP307JOB22, TP308JOB23, TP309JOB24, TP310JOB25, TP311JOB26, TP312JOB27, TP313JOB28, TP314JOB29, TP315JOB30, TP316JOB31, TP317JOB32, TP318JOB33, TP319JOB34, TP320JOB35, TP321JOB36, TP322JOB37, TP323JOB38, TP324JOB39, TP325JOB40, TP326JOB41, TP327JOB42, TP328JOB43, TP329JOB44, TP330JOB45, TP331JOB46, TP332JOB47, TP333JOB48.
