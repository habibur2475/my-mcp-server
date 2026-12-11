# Page Catalog — Stock Media

**Source:** `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2). Existing IDs TP001–TP466 are preserved; Section 37.4 additions TP467–TP483 are included as append-only IDs.

## Page entries

### TP334STOCK01 — Stock Home

1. **Page ID:** `TP334STOCK01`
2. **Page Name:** Stock Home
3. **Route / URL:** `/stock`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Stock Home experience and workflow described by the source: Large search; image / vector / video / audio / 3D / template type chips; trending, collections, free picks.
7. **Required Components:** Large search + type chips; masonry rails. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Large search; image / vector / video / audio / 3D / template type chips; trending, collections, free picks.
9. **UI / UX Requirements:** Large search + type chips; masonry rails. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP335STOCK02 — Search Results

1. **Page ID:** `TP335STOCK02`
2. **Page Name:** Search Results
3. **Route / URL:** `/stock/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Search Results experience and workflow described by the source: Masonry / justified grid; filters for type, orientation, color, license, AI-generated status, and people; Save / Download quick actions.
7. **Required Components:** Masonry grid; sticky filters. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Masonry / justified grid; filters for type, orientation, color, license, AI-generated status, and people; Save / Download quick actions.
9. **UI / UX Requirements:** Masonry grid; sticky filters. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP336STOCK03 — Category

1. **Page ID:** `TP336STOCK03`
2. **Page Name:** Category
3. **Route / URL:** `/stock/c/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Category experience and workflow described by the source: Featured and new category assets; filters.
7. **Required Components:** Masonry grid; filter bar; breadcrumbs. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Featured and new category assets; filters.
9. **UI / UX Requirements:** Masonry grid; filter bar; breadcrumbs. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP337STOCK04 — Asset Detail

1. **Page ID:** `TP337STOCK04`
2. **Page Name:** Asset Detail
3. **Route / URL:** `/stock/a/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Asset Detail experience and workflow described by the source: Large watermarked preview, license panel, download CTA, keywords, creator, similar assets, collections, applicable AI-generated label.
7. **Required Components:** Preview left; license + CTA right; sticky mobile download bar. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Large watermarked preview, license panel, download CTA, keywords, creator, similar assets, collections, applicable AI-generated label.
9. **UI / UX Requirements:** Preview left; license + CTA right; sticky mobile download bar. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP338STOCK05 — Collection

1. **Page ID:** `TP338STOCK05`
2. **Page Name:** Collection
3. **Route / URL:** `/stock/collections/[slug]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Collection experience and workflow described by the source: Curated assets, creator, save collection.
7. **Required Components:** Header + masonry grid; Save All. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Curated assets, creator, save collection.
9. **UI / UX Requirements:** Header + masonry grid; Save All. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP339STOCK06 — Contributor Profile

1. **Page ID:** `TP339STOCK06`
2. **Page Name:** Contributor Profile
3. **Route / URL:** `/stock/by/[username]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contributor Profile experience and workflow described by the source: Portfolio, download count, Follow.
7. **Required Components:** Cover; stats; portfolio grid; Follow. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Portfolio, download count, Follow.
9. **UI / UX Requirements:** Cover; stats; portfolio grid; Follow. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP340STOCK07 — Free Picks

1. **Page ID:** `TP340STOCK07`
2. **Page Name:** Free Picks
3. **Route / URL:** `/stock/free`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Free Picks experience and workflow described by the source: Free assets and applicable terms.
7. **Required Components:** Masonry grid; Free badge. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Free assets and applicable terms.
9. **UI / UX Requirements:** Masonry grid; Free badge. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP341STOCK08 — Pricing / Plans

1. **Page ID:** `TP341STOCK08`
2. **Page Name:** Pricing / Plans
3. **Route / URL:** `/stock/pricing`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Pricing / Plans experience and workflow described by the source: Free / Pro / Team comparison, credit packs, annual toggle, FAQ.
7. **Required Components:** Comparison table; annual toggle. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Free / Pro / Team comparison, credit packs, annual toggle, FAQ.
9. **UI / UX Requirements:** Comparison table; annual toggle. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP342STOCK09 — Licenses

1. **Page ID:** `TP342STOCK09`
2. **Page Name:** Licenses
3. **Route / URL:** `/stock/licenses`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Licenses experience and workflow described by the source: License types, usage rules, examples, restrictions.
7. **Required Components:** Comparison table; use-case icons. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** License types, usage rules, examples, restrictions.
9. **UI / UX Requirements:** Comparison table; use-case icons. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP343STOCK10 — Visual Search

1. **Page ID:** `TP343STOCK10`
2. **Page Name:** Visual Search
3. **Route / URL:** `/stock/visual-search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Visual Search experience and workflow described by the source: Upload an image or provide a link; find similar assets; filter results.
7. **Required Components:** Drag-and-drop image; similar grid. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Upload an image or provide a link; find similar assets; filter results.
9. **UI / UX Requirements:** Drag-and-drop image; similar grid. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP344STOCK11 — Contribute

1. **Page ID:** `TP344STOCK11`
2. **Page Name:** Contribute
3. **Route / URL:** `/stock/contribute`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contribute experience and workflow described by the source: How contributors earn, royalty rates, guidelines, application CTA.
7. **Required Components:** Value cards; steps; Apply CTA. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** How contributors earn, royalty rates, guidelines, application CTA.
9. **UI / UX Requirements:** Value cards; steps; Apply CTA. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP345STOCK12 — Library

1. **Page ID:** `TP345STOCK12`
2. **Page Name:** Library
3. **Route / URL:** `/stock/library`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Library experience and workflow described by the source: Saved assets, boards / folder tree, downloads, licenses.
7. **Required Components:** Grid + folder tree. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Saved assets, boards / folder tree, downloads, licenses.
9. **UI / UX Requirements:** Grid + folder tree. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP346STOCK13 — Download Center

1. **Page ID:** `TP346STOCK13`
2. **Page Name:** Download Center
3. **Route / URL:** `/stock/library/downloads`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Download Center experience and workflow described by the source: Re-download, choose file format, download history.
7. **Required Components:** Table; re-download; license link. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Re-download, choose file format, download history.
9. **UI / UX Requirements:** Table; re-download; license link. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP347STOCK14 — License Detail

1. **Page ID:** `TP347STOCK14`
2. **Page Name:** License Detail
3. **Route / URL:** `/stock/licenses/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the License Detail experience and workflow described by the source: License certificate, asset, usage rights, PDF.
7. **Required Components:** Certificate layout; PDF download. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** License certificate, asset, usage rights, PDF.
9. **UI / UX Requirements:** Certificate layout; PDF download. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP348STOCK15 — Plan & Credits

1. **Page ID:** `TP348STOCK15`
2. **Page Name:** Plan & Credits
3. **Route / URL:** `/stock/account`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Plan & Credits experience and workflow described by the source: Current plan, remaining credits / downloads, usage history, upgrade.
7. **Required Components:** Plan card; credit meter; top-up. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Current plan, remaining credits / downloads, usage history, upgrade.
9. **UI / UX Requirements:** Plan card; credit meter; top-up. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP349STOCK16 — Checkout

1. **Page ID:** `TP349STOCK16`
2. **Page Name:** Checkout
3. **Route / URL:** `/stock/checkout`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Checkout experience and workflow described by the source: Plan / credit pack / single asset, tax, payment, receipt.
7. **Required Components:** Stepper; order summary; minimal fields. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Plan / credit pack / single asset, tax, payment, receipt.
9. **UI / UX Requirements:** Stepper; order summary; minimal fields. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP350STOCK17 — AI Studio

1. **Page ID:** `TP350STOCK17`
2. **Page Name:** AI Studio
3. **Route / URL:** `/stock/ai`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the AI Studio experience and workflow described by the source: Prompt, style, aspect ratio, results, history, credit usage, save to Library, usage policy.
7. **Required Components:** Split canvas. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Prompt, style, aspect ratio, results, history, credit usage, save to Library, usage policy.
9. **UI / UX Requirements:** Split canvas. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP351STOCK18 — Following

1. **Page ID:** `TP351STOCK18`
2. **Page Name:** Following
3. **Route / URL:** `/stock/following`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Following experience and workflow described by the source: New work from followed creators.
7. **Required Components:** Creator cards; new uploads feed. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** New work from followed creators.
9. **UI / UX Requirements:** Creator cards; new uploads feed. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP352STOCK19 — Team Workspace

1. **Page ID:** `TP352STOCK19`
2. **Page Name:** Team Workspace
3. **Route / URL:** `/stock/team`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Team Workspace experience and workflow described by the source: Seats, shared Library, license allocation, usage reports.
7. **Required Components:** Shared boards; member roles. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Seats, shared Library, license allocation, usage reports.
9. **UI / UX Requirements:** Shared boards; member roles. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP353STOCK20 — Report Asset

1. **Page ID:** `TP353STOCK20`
2. **Page Name:** Report Asset
3. **Route / URL:** Modal
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Report Asset experience and workflow described by the source: Report reason (copyright / inappropriate / incorrect tags) and details.
7. **Required Components:** Bottom sheet; reason; evidence. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Report reason (copyright / inappropriate / incorrect tags) and details.
9. **UI / UX Requirements:** Bottom sheet; reason; evidence. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP354STOCK21 — Contributor Onboarding

1. **Page ID:** `TP354STOCK21`
2. **Page Name:** Contributor Onboarding
3. **Route / URL:** `/stock/studio/onboarding`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contributor Onboarding experience and workflow described by the source: Terms, identity / KYC, tax information, payout method, sample work.
7. **Required Components:** Stepper; agreement; tax form. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Terms, identity / KYC, tax information, payout method, sample work.
9. **UI / UX Requirements:** Stepper; agreement; tax form. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP355STOCK22 — Contributor Dashboard

1. **Page ID:** `TP355STOCK22`
2. **Page Name:** Contributor Dashboard
3. **Route / URL:** `/stock/studio`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contributor Dashboard experience and workflow described by the source: Earnings, upload status, download trends, insights.
7. **Required Components:** Chart + table. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Earnings, upload status, download trends, insights.
9. **UI / UX Requirements:** Chart + table. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP356STOCK23 — Upload Wizard

1. **Page ID:** `TP356STOCK23`
2. **Page Name:** Upload Wizard
3. **Route / URL:** `/stock/studio/upload`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Upload Wizard experience and workflow described by the source: File → metadata (title, keywords, AI suggestions) → releases (model / property) → submit; bulk editing.
7. **Required Components:** Four-step stepper; bulk edit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** File → metadata (title, keywords, AI suggestions) → releases (model / property) → submit; bulk editing.
9. **UI / UX Requirements:** Four-step stepper; bulk edit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP357STOCK24 — My Portfolio

1. **Page ID:** `TP357STOCK24`
2. **Page Name:** My Portfolio
3. **Route / URL:** `/stock/studio/assets`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Portfolio experience and workflow described by the source: Pending / Approved / Rejected assets, filters, bulk actions.
7. **Required Components:** Grid; status filter; bulk edit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Pending / Approved / Rejected assets, filters, bulk actions.
9. **UI / UX Requirements:** Grid; status filter; bulk edit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP358STOCK25 — Rejection Feedback

1. **Page ID:** `TP358STOCK25`
2. **Page Name:** Rejection Feedback
3. **Route / URL:** `/stock/studio/assets/[id]`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Rejection Feedback experience and workflow described by the source: Rejection reason, examples, correction and resubmission.
7. **Required Components:** Reason cards; fix tips; resubmit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Rejection reason, examples, correction and resubmission.
9. **UI / UX Requirements:** Reason cards; fix tips; resubmit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP359STOCK26 — Releases

1. **Page ID:** `TP359STOCK26`
2. **Page Name:** Releases
3. **Route / URL:** `/stock/studio/releases`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Releases experience and workflow described by the source: Upload releases, link them to assets, verification status.
7. **Required Components:** Table + upload; asset link. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Upload releases, link them to assets, verification status.
9. **UI / UX Requirements:** Table + upload; asset link. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP360STOCK27 — Sales Insights

1. **Page ID:** `TP360STOCK27`
2. **Page Name:** Sales Insights
3. **Route / URL:** `/stock/studio/insights`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Sales Insights experience and workflow described by the source: Downloads, top assets, search terms, countries.
7. **Required Components:** Chart + table. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Downloads, top assets, search terms, countries.
9. **UI / UX Requirements:** Chart + table. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP361STOCK28 — Royalty Statements

1. **Page ID:** `TP361STOCK28`
2. **Page Name:** Royalty Statements
3. **Route / URL:** `/balance/statements?source=stock`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Royalty Statements experience and workflow described by the source: Monthly royalties in Balance Hub.
7. **Required Components:** Monthly table; PDF download. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Monthly royalties in Balance Hub.
9. **UI / UX Requirements:** Monthly table; PDF download. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP362STOCK29 — My Collections

1. **Page ID:** `TP362STOCK29`
2. **Page Name:** My Collections
3. **Route / URL:** `/stock/studio/collections`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the My Collections experience and workflow described by the source: Create collections, add assets, publish.
7. **Required Components:** Board grid; reorder. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Create collections, add assets, publish.
9. **UI / UX Requirements:** Board grid; reorder. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP363STOCK30 — Contributor Profile Edit

1. **Page ID:** `TP363STOCK30`
2. **Page Name:** Contributor Profile Edit
3. **Route / URL:** `/stock/studio/profile`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contributor Profile Edit experience and workflow described by the source: Bio, image, links, visibility.
7. **Required Components:** Live preview form. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Bio, image, links, visibility.
9. **UI / UX Requirements:** Live preview form. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP364STOCK31 — Learn

1. **Page ID:** `TP364STOCK31`
2. **Page Name:** Learn
3. **Route / URL:** `/stock/studio/learn`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Learn experience and workflow described by the source: Guidelines, common rejection reasons, demand trends.
7. **Required Components:** Guide cards; video tutorials. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Guidelines, common rejection reasons, demand trends.
9. **UI / UX Requirements:** Guide cards; video tutorials. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP365STOCK32 — Levels

1. **Page ID:** `TP365STOCK32`
2. **Page Name:** Levels
3. **Route / URL:** `/stock/studio/levels`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Levels experience and workflow described by the source: Levels, commission rates, next-level requirements.
7. **Required Components:** Progress ring; level benefits. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Levels, commission rates, next-level requirements.
9. **UI / UX Requirements:** Progress ring; level benefits. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP366STOCK33 — Asset Review Queue

1. **Page ID:** `TP366STOCK33`
2. **Page Name:** Asset Review Queue
3. **Route / URL:** `/admin/stock/review`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Asset Review Queue experience and workflow described by the source: Asset preview, quality / copyright / release checks, approve / reject with reason, bulk review, QA samples.
7. **Required Components:** Preview grid; approve / reject keys; reason selector. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Asset preview, quality / copyright / release checks, approve / reject with reason, bulk review, QA samples.
9. **UI / UX Requirements:** Preview grid; approve / reject keys; reason selector. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP367STOCK34 — Copyright & IP Reports

1. **Page ID:** `TP367STOCK34`
2. **Page Name:** Copyright & IP Reports
3. **Route / URL:** `/admin/stock/ip`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Copyright & IP Reports experience and workflow described by the source: DMCA, takedowns, counter-notices, repeat infringers.
7. **Required Components:** Case queue; side-by-side comparison. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** DMCA, takedowns, counter-notices, repeat infringers.
9. **UI / UX Requirements:** Case queue; side-by-side comparison. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP368STOCK35 — Similarity & Duplicates

1. **Page ID:** `TP368STOCK35`
2. **Page Name:** Similarity & Duplicates
3. **Route / URL:** `/admin/stock/duplicates`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Similarity & Duplicates experience and workflow described by the source: Suspected duplicates / stolen assets, comparison, actions.
7. **Required Components:** Match-pairs view; similarity score. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Suspected duplicates / stolen assets, comparison, actions.
9. **UI / UX Requirements:** Match-pairs view; similarity score. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP369STOCK36 — AI Content Policy

1. **Page ID:** `TP369STOCK36`
2. **Page Name:** AI Content Policy
3. **Route / URL:** `/admin/stock/ai-policy`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the AI Content Policy experience and workflow described by the source: AI-generated labels, policy checks, prohibited subjects.
7. **Required Components:** Rule form; label preview. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** AI-generated labels, policy checks, prohibited subjects.
9. **UI / UX Requirements:** Rule form; label preview. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP370STOCK37 — Taxonomy & Keywords

1. **Page ID:** `TP370STOCK37`
2. **Page Name:** Taxonomy & Keywords
3. **Route / URL:** `/admin/stock/taxonomy`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Taxonomy & Keywords experience and workflow described by the source: Categories, keywords, synonyms.
7. **Required Components:** Tree; bulk edit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Categories, keywords, synonyms.
9. **UI / UX Requirements:** Tree; bulk edit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP371STOCK38 — Licensing Config

1. **Page ID:** `TP371STOCK38`
2. **Page Name:** Licensing Config
3. **Route / URL:** `/admin/stock/licensing`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Licensing Config experience and workflow described by the source: License types, terms, versions.
7. **Required Components:** License matrix; version. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** License types, terms, versions.
9. **UI / UX Requirements:** License matrix; version. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP372STOCK39 — Plans & Credits

1. **Page ID:** `TP372STOCK39`
2. **Page Name:** Plans & Credits
3. **Route / URL:** `/admin/stock/plans`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Plans & Credits experience and workflow described by the source: Plans, credit packs, pricing.
7. **Required Components:** Plan matrix; inline edit. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Plans, credit packs, pricing.
9. **UI / UX Requirements:** Plan matrix; inline edit. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP373STOCK40 — Contributor Management

1. **Page ID:** `TP373STOCK40`
2. **Page Name:** Contributor Management
3. **Route / URL:** `/admin/stock/contributors`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Contributor Management experience and workflow described by the source: Levels, commissions, suspension, KYC.
7. **Required Components:** Table + detail panel; level control. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Levels, commissions, suspension, KYC.
9. **UI / UX Requirements:** Table + detail panel; level control. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP374STOCK41 — Royalty Runs

1. **Page ID:** `TP374STOCK41`
2. **Page Name:** Royalty Runs
3. **Route / URL:** `/admin/stock/royalties`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Royalty Runs experience and workflow described by the source: Monthly calculation, review, Finance approval.
7. **Required Components:** Run table; totals preview; approve. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Monthly calculation, review, Finance approval.
9. **UI / UX Requirements:** Run table; totals preview; approve. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP375STOCK42 — Curation

1. **Page ID:** `TP375STOCK42`
2. **Page Name:** Curation
3. **Route / URL:** `/admin/stock/curation`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Curation experience and workflow described by the source: Featured collections and homepage ordering.
7. **Required Components:** Drag-and-drop collections; schedule. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Featured collections and homepage ordering.
9. **UI / UX Requirements:** Drag-and-drop collections; schedule. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP376STOCK43 — Search Tuning

1. **Page ID:** `TP376STOCK43`
2. **Page Name:** Search Tuning
3. **Route / URL:** `/admin/stock/search`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Search Tuning experience and workflow described by the source: Ranking, synonyms, blocked terms.
7. **Required Components:** Boost rules; test query. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Ranking, synonyms, blocked terms.
9. **UI / UX Requirements:** Boost rules; test query. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.
---

### TP377STOCK44 — Fraud Review

1. **Page ID:** `TP377STOCK44`
2. **Page Name:** Fraud Review
3. **Route / URL:** `/admin/stock/fraud`
4. **Access Level:** Guest / Public
5. **Required Role / Permission:** No sign-in; public-read permission only.
6. **Page Purpose:** Provide the Fraud Review experience and workflow described by the source: Download abuse, account sharing, actions.
7. **Required Components:** Risk table; signals panel. The source does not provide a separate component inventory; derive the final component tree from these UI requirements during design.
8. **Required Features & Actions:** Download abuse, account sharing, actions.
9. **UI / UX Requirements:** Risk table; signals panel. Preserve responsive behavior, accessible focus/keyboard interaction and consistent platform navigation.
10. **Loading, Empty, Error & Success States:** Apply the shared state contract and relevant page-family states. The source does not enumerate every state separately for this page; define and test page-specific loading, empty, validation, success, retry, forbidden, not-found, offline and conflict states as applicable.
11. **Security Requirements:** Enforce authentication and page/resource-level authorization; validate ownership and organization scope server-side; use CSRF protection for cookie-authenticated mutations, rate limits and safe input validation; audit sensitive actions. Require step-up authentication for sensitive account/financial actions and MFA for staff surfaces. Add module-specific controls required by the source.
12. **Related Pages:** Not explicitly mapped in the source catalog. Add verified internal links and workflow relationships during route/UX design; do not infer authorization from navigation visibility.

**Source note:** Fields not separately specified in the source are marked for design/IAM definition rather than treated as confirmed requirements.

---

**Page count:** 44. **IDs:** TP334STOCK01, TP335STOCK02, TP336STOCK03, TP337STOCK04, TP338STOCK05, TP339STOCK06, TP340STOCK07, TP341STOCK08, TP342STOCK09, TP343STOCK10, TP344STOCK11, TP345STOCK12, TP346STOCK13, TP347STOCK14, TP348STOCK15, TP349STOCK16, TP350STOCK17, TP351STOCK18, TP352STOCK19, TP353STOCK20, TP354STOCK21, TP355STOCK22, TP356STOCK23, TP357STOCK24, TP358STOCK25, TP359STOCK26, TP360STOCK27, TP361STOCK28, TP362STOCK29, TP363STOCK30, TP364STOCK31, TP365STOCK32, TP366STOCK33, TP367STOCK34, TP368STOCK35, TP369STOCK36, TP370STOCK37, TP371STOCK38, TP372STOCK39, TP373STOCK40, TP374STOCK41, TP375STOCK42, TP376STOCK43, TP377STOCK44.
