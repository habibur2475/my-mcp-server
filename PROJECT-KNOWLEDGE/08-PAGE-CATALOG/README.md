# Page Catalog — Master Index

The Page Catalog is maintained in **12 separate Markdown files**. Each category has its own table; categories are not merged.

Each table uses these 12 columns: Page ID; Page Name; Route / URL; Access Level; Required Role / Permission; Page Purpose; Required Components; Required Features & Actions; UI / UX Requirements; Loading, Empty, Error & Success States; Security Requirements; Related Pages.

| # | Category | File | Page entries |
|---:|---|---|---:|
| 00 | Shared Pages | [00-shared-pages.md](00-shared-pages.md) | 91 |
| 01 | Social | [01-social.md](01-social.md) | 41 |
| 02 | Quiz | [02-quiz.md](02-quiz.md) | 46 |
| 03 | Forum | [03-forum.md](03-forum.md) | 31 |
| 04 | Blog | [04-blog.md](04-blog.md) | 40 |
| 05 | Shop | [05-shop.md](05-shop.md) | 54 |
| 06 | Jobs | [06-jobs.md](06-jobs.md) | 48 |
| 07 | Stock Media | [08-stock-media.md](08-stock-media.md) | 44 |
| 08 | Tools | [09-tools.md](09-tools.md) | 19 |
| 09 | Ads | [10-ads.md](10-ads.md) | 26 |
| 10 | Affiliate | [11-affiliate.md](11-affiliate.md) | 6 |
| 11 | Platform Admin | [12-platform-admin.md](12-platform-admin.md) | 37 |

## Uploaded PDF structural comparison

The current uploaded `Documentation v4.0 (1).pdf` was checked against the 12 Markdown category files:

- Source Section 36 contains the original Page IDs `TP001–TP466`.
- Source Section 37.4 adds `TP467–TP483` (17 append-only IDs).
- The Markdown category files contain 483 unique Page IDs, with one catalog row per ID, no duplicate IDs and no missing/extra IDs against the complete source ID range.
- This verifies Page ID inventory and sequence. All 466 original rows (`TP001–TP466`, source PDF pages 61–103) have now been visually checked for page name, route, feature and design content. Source labels that had been normalized or expanded were corrected in the category catalog and synchronized across both traceability maps. The 17 Section 37.4 append-only additions (`TP467–TP483`) were separately checked against their source names and routes. All 483 IDs are present exactly once, with no missing or extra IDs.

## Source accuracy

- Existing source rows TP001–TP466 are preserved from the original Page Catalog tables.
- Section 37.4 additions TP467–TP483 are included in their respective categories.
- Fields absent from the source are marked `Not specified in source`; no inferred page requirements are presented as original source facts. Section 36.0 and 37.4 common/page-family state profiles are now mapped to every Page ID in the traceability register as derived acceptance classifications. Exact state transitions, page-specific API error mapping and executed E2E/visual/accessibility evidence remain OPEN.
- The source groups Gigs under Jobs & Gigs. Buyer is the customer side of a gig order; Freelancer is the service-provider capability within Jobs. Neither is a separate top-level module.
- Original Jobs gig IDs remain unchanged for source traceability.

**Total:** 483 page rows; 0 duplicate IDs; 0 missing IDs.


## Access classification and authorization boundary

Access Level is classified from the page-family grouping in source Section 36 (Guest/Public, Authentication, Onboarding, User, Role-gated Creator/Provider, and Staff/Admin), then aligned with the layered authorization model in Section 29.

- Public pages expose only published/public data and still apply privacy/visibility filters.
- Authentication pages are state-dependent: some are pre-authentication; MFA, recovery and session-management actions require a valid challenge or active session.
- Onboarding pages require an authenticated principal in the onboarding state. Registration never accepts a client-selected capability role.
- User and wallet pages require an active principal and ownership/resource-scope checks. Sensitive financial/security actions require the applicable step-up, KYC and approval controls.
- Creator/provider pages require the named capability plus membership/ownership of the specific store, company, publication, category, asset, campaign or other resource.
- Staff pages require an explicit staff permission, assigned queue/resource scope, MFA/step-up and audit. “Admin” is not a universal bypass.
- Rows marked OPEN identify role types not yet defined in the canonical Section 29 model (currently HR/People Operations, Instructor, Advertiser Account Member and Affiliate account). Do not implement those pages until the role/grant model is approved.
- Required Role / Permission cells identify the access class. Exact action permission IDs must be assigned from the canonical Section 29 permission catalogue before endpoint implementation; a page's visibility is never the API authorization boundary.
- Shared page-family security requirements are derived from Sections 29, 36.0 and 37.6–37.7. Page-specific data retention, legal and business rules still require owner approval.

Fields such as Page Purpose, Components, State variants and Related Pages remain “Not specified in source” where the uploaded PDF does not define them; they must not be invented as source facts.


## Page/API/Permission/UI-State Traceability

A central working register maps all current 483 Page IDs to a derived page-family acceptance profile and records API contract, action permission, UI-state and test evidence gaps. It distinguishes source-defined facts from derived classifications and OPEN decisions. It does not invent endpoints, permission IDs or implementation evidence.

- [Page-to-API, Permission & UI-State Traceability Register](13-page-api-permission-ui-state-register.md)

- [Page-to-API Capability Map](14-page-api-capability-map.md) — source-feature-derived logical API capabilities for all 483 Page IDs; exact contracts remain OPEN.
