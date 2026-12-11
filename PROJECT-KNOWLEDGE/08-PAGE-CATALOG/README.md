# Page Catalog — Master Index

This directory contains **13 separate Markdown files**: one Shared Pages catalog and twelve standalone module catalogs. No module categories are merged. Each page entry uses the same 12-field specification:

1. Page ID
2. Page Name
3. Route / URL
4. Access Level
5. Required Role / Permission
6. Page Purpose
7. Required Components
8. Required Features & Actions
9. UI / UX Requirements
10. Loading, Empty, Error & Success States
11. Security Requirements
12. Related Pages

## Catalog files

| # | Category | File | Page entries |
|---:|---|---|---:|
| 00 | Shared Pages | [00-shared-pages.md](00-shared-pages.md) | 91 |
| 01 | Social | [01-social.md](01-social.md) | 41 |
| 02 | Quiz | [02-quiz.md](02-quiz.md) | 46 |
| 03 | Forum | [03-forum.md](03-forum.md) | 31 |
| 04 | Blog | [04-blog.md](04-blog.md) | 40 |
| 05 | Shop | [05-shop.md](05-shop.md) | 54 |
| 06 | Jobs | [06-jobs.md](06-jobs.md) | 48 |
| 07 | Freelancing | [07-freelancing.md](07-freelancing.md) | 0 |
| 08 | Stock Media | [08-stock-media.md](08-stock-media.md) | 44 |
| 09 | Tools | [09-tools.md](09-tools.md) | 19 |
| 10 | Ads | [10-ads.md](10-ads.md) | 26 |
| 11 | Affiliate | [11-affiliate.md](11-affiliate.md) | 6 |
| 12 | Platform Admin | [12-platform-admin.md](12-platform-admin.md) | 37 |

## Source and validation

- Source: `Documentation v4.0.docx` (internal title `PROJECT_CONTEXT.md`, version 4.2).
- Original page IDs TP001–TP466 are retained; Section 37.4 additions TP467–TP483 are included as append-only IDs.
- The source does not define standalone Freelancing page rows. Its separate file records this gap instead of inventing page entries.
- Where the source does not separately specify a component inventory, state matrix, permission code or related-page map, the entry marks that item for design/IAM definition rather than presenting an assumption as source fact.
- Shared state and security baselines are documented in `00-shared-pages.md`; module-specific implementation must still add page-family acceptance tests.

**Total page rows:** 483. **Duplicate IDs:** 0. **Missing IDs in TP001–TP483:** 0.
