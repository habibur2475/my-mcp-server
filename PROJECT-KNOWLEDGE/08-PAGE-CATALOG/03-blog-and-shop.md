# Page Catalog — Blog & Shop

Source: §36.9–§36.10 of the supplied project documentation. Routes and page IDs are preserved. “In-page” means the interface is a component or modal within its parent page rather than a standalone route.

## Blog & Publishing (TP192–TP231)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP192BLOG01 | Blog Home | `/blog` | For You / Following / Latest tabs; topic rail; Editors’ Picks; article cards with title, excerpt, author, and reading time. | Card list; sticky topic chips |
| TP193BLOG02 | Topic | `/blog/topic/[slug]` | Topic introduction, leading writers, Latest / Top articles, Follow action. | Follow button; tabs |
| TP194BLOG03 | Article | `/blog/[author]/[slug]` | Title, author, date, reading time, table of contents, article body, reading progress, reactions, comments, related articles, subscription/paywall CTA, structured data. Paywall uses teaser, fade, and upgrade card. | ~680px reading column; 18–20px type; 1.7 line height; progress bar; focus mode |
| TP195BLOG04 | Author Profile | `/blog/@[username]` | Bio, articles, series, Follow / Subscribe / Tip, newsletter signup. | Tabs; newsletter signup |
| TP196BLOG05 | Publication | `/blog/pub/[slug]` | Masthead, sections, writers, About, branding. | Editorial grid; custom branding |
| TP197BLOG06 | Series | `/blog/series/[slug]` | Ordered articles, progress, author. | Series header; ordered parts; progress |
| TP198BLOG07 | Writers Directory | `/blog/writers` | Search, topics, popular writers. | Card grid; topic filter; Follow |
| TP199BLOG08 | Blog Search | `/blog/search` | Keyword search, filters, results. | Topic / date / author filters; highlighted matches |
| TP200BLOG09 | Subscribe / Membership | `/blog/@[username]/subscribe` | Tiers, prices, benefits, and checkout handoff. | Tier comparison cards; single CTA |
| TP201BLOG10 | Partner Program Info | `/blog/partner` | Eligibility, explanation of earnings, application steps. | Checklist + CTA |
| TP202BLOG11 | RSS Feed | `/blog/@[username]/feed.xml` | Article feed respecting paywall limits. | XML; no UI |

### Reader

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP203BLOG12 | Following Feed | `/blog/following` | Articles from followed writers and topics. | Card list; unread marker |
| TP204BLOG13 | Library | `/blog/library` | Saved items, reading lists, history, highlights, bookmarks. | Grid / list toggle |
| TP205BLOG14 | Reading Lists | `/blog/library/lists/[id]` | List articles, ordering, sharing. | List cards; reorder; share |
| TP206BLOG15 | Highlights & Notes | `/blog/library/highlights` | Highlights, notes, and source articles. | Quote cards; source link; export |
| TP207BLOG16 | My Subscriptions | `/blog/subscriptions` | Active subscriptions, renewal, cancellation, receipts. | List; manage / cancel; renewal date |
| TP208BLOG17 | My Responses | `/blog/me/responses` | User comments; edit and delete. | Comment list; edit / delete |
| TP209BLOG18 | Article Focus Mode | Within Article | Distraction-free reading; font and theme controls. | Hidden chrome; typography controls; progress bar |

### Writer / Publisher

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP210BLOG19 | Writer Dashboard | `/blog/studio` | Views, reads, earnings; drafts, scheduled and published stories; quick write. | Cards + table; quick write |
| TP211BLOG20 | Stories | `/blog/studio/stories` | Draft / scheduled / published stories, filters, quick actions. | Status tabs; table; row actions |
| TP212BLOG21 | Editor | `/blog/studio/edit/[id]` | Title, body, slash menu, embeds, images, autosave indicator, preview toggle, publishing controls. | Distraction-free; autosave; preview |
| TP213BLOG22 | Publish Panel | Within Editor | Cover, tags, slug, paywall, schedule, SEO title / description / canonical URL, series. | Side panel; preview |
| TP214BLOG23 | Series Manager | `/blog/studio/series` | Create series, add stories, reorder parts. | Sortable parts; add story |
| TP215BLOG24 | Publication Manager | `/blog/studio/pub/[slug]` | Masthead, sections, writers, invitations, editorial queue, branding, custom domain. | Writers table; role selector; branding form |
| TP216BLOG25 | Stats | `/blog/studio/stats` | Views, reads, read ratio, sources, reader analytics, date range. | Chart + table; date range |
| TP217BLOG26 | Story Stats | `/blog/studio/stats/[id]` | Individual story performance, drop-off, referrers. | Chart + table; source breakdown; read ratio |
| TP218BLOG27 | Earnings | `/balance/earnings?source=blog` | Blog-source earnings; Pending / Available balances and statements in Balance Hub. | Balance card; breakdown chart; statements; payout |
| TP219BLOG28 | Subscribers & Newsletter | `/blog/studio/subscribers` | Subscriber list, tiers, broadcast composer, delivery reports. | Table + composer |
| TP220BLOG29 | Membership Tiers | `/blog/studio/tiers` | Tier, price, benefits, free / paid content rules. | Tier cards; price form; benefits list |
| TP221BLOG30 | Comments Moderation | `/blog/studio/comments` | Comment queue; approve, delete, or block. | Queue list; approve / hide; bulk action |
| TP222BLOG31 | Partner Program | `/blog/studio/partner` | Eligibility checklist, application, status. | Checklist + CTA |
| TP223BLOG32 | Studio Settings | `/blog/studio/settings` | Profile, default SEO, monetization, embeds, import / export. | Grouped form; domain / SEO sections |

### Blog Admin / Moderation

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP224BLOG33 | Content Review | `/admin/blog/review` | Reported / flagged stories and moderation actions. | Queue table; preview pane; approve / reject |
| TP225BLOG34 | Editors’ Picks Scheduler | `/admin/blog/featured` | Pin, reorder, and schedule featured stories. | Calendar; drag and drop |
| TP226BLOG35 | Topics Manager | `/admin/blog/topics` | Topic CRUD, merge, featured topics. | Tree; merge / rename |
| TP227BLOG36 | Partner Applications | `/admin/blog/partner` | Application queue, eligibility checks, approve / reject. | Queue table; filters; bulk actions |
| TP228BLOG37 | Copyright / DMCA Queue | `/admin/blog/dmca` | Takedowns, counter-notices, repeat infringers. | Notice queue; counter-notice timeline |
| TP229BLOG38 | Earnings Quality Review | `/admin/blog/earnings-quality` | Suspicious reads / traffic, earnings holds, clawbacks. | Anomaly table; chart; hold / release |
| TP230BLOG39 | Newsletter Abuse | `/admin/blog/newsletters` | Spam reports, sending limits, suspensions. | Report queue; sender stats; suspend |
| TP231BLOG40 | Publication Verification | `/admin/blog/publications` | Verification requests and badges. | Checklist + documents; decision |

## E-commerce / Shop (TP232–TP285)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP232SHOP01 | Shop Home | `/shop` | Banners, flash-sale countdown, categories, recommendations, trending products, product rails. | Product rails |
| TP233SHOP02 | Category | `/shop/c/[slug]` | Subcategories, product grid, price / brand / rating / delivery filters, sorting. | Filter + grid; breadcrumbs |
| TP234SHOP03 | Search Results | `/shop/search` | Results, filters, search suggestions. Desktop filters on left; mobile filters in bottom sheet. | Desktop sidebar; mobile bottom sheet |
| TP235SHOP04 | Product Detail | `/shop/p/[slug]` | Gallery, price, discount, size / color variants, stock, cart / buy actions, estimated delivery, description, specs, reviews, Q&A, related products, seller card, structured data. | Sticky mobile buy bar |
| TP236SHOP05 | Product Reviews | `/shop/p/[slug]/reviews` | Rating distribution, filters, photo reviews, helpful votes. | Rating summary; filter; helpful vote |
| TP237SHOP06 | Seller Store | `/shop/s/[store]` | Banner, description, products, rating, policies, Follow. | Cover; rating; product grid; Follow |
| TP238SHOP07 | Brand Page | `/shop/b/[slug]` | Brand description and products. | Hero; product rails |
| TP239SHOP08 | Deals | `/shop/deals` | Active offers, countdown, category filters. | Countdown cards; discount badge |
| TP240SHOP09 | Compare | `/shop/compare` | Side-by-side products and specification differences. | Comparison table; highlighted differences |
| TP241SHOP10 | Cart (Guest) | `/cart` | Items, quantities, coupon, summary, live total, checkout according to login / guest-checkout policy. | Live total |
| TP242SHOP11 | Track Order | `/track` | Order number plus email / phone; status timeline. | Order-number input; status timeline |
| TP243SHOP12 | Policies | `/shop/policies` | Shipping, returns, refunds, warranty policies. | Readable column; sticky TOC |

### Customer

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP244SHOP13 | Checkout | `/checkout` | Four steps: Address → Delivery → Payment → Review; progress, minimal fields, coupon, totals, tokenized secure payment. | Four-step progress bar; minimal fields |
| TP245SHOP14 | Order Success | `/checkout/success/[id]` | Order number, summary, estimated delivery, invoice, next steps. | Confirmation card; next steps; track CTA |
| TP246SHOP15 | Orders | `/shop/orders` | Status tabs, search, filters. | Status tabs; order cards |
| TP247SHOP16 | Order Detail | `/shop/orders/[id]` | Status timeline, items, address, payment, PDF invoice, eligible cancellation, return, seller messaging, tracking. | Timeline component |
| TP248SHOP17 | Return / Refund Request | `/shop/orders/[id]/return` | Select items, reason, photo upload, refund / replacement resolution, pickup, status. | Stepper; reason selector; photo upload |
| TP249SHOP18 | Dispute | `/shop/orders/[id]/dispute` | Dispute reason, evidence, timeline, mediation outcome. | Thread + evidence; status timeline |
| TP250SHOP19 | Write Review | `/shop/orders/[id]/review` | Rating, text, photo / video, separate product and service ratings. | Star input; photo upload; tips |
| TP251SHOP20 | Wishlist | `/shop/wishlist` | Saved products, price-drop alerts, move to cart. | Grid; price-drop badge; move to cart |
| TP252SHOP21 | Coupons | `/shop/coupons` | Active / expired coupons, conditions, copy action. | Coupon cards; expiry; copy |
| TP253SHOP22 | Recently Viewed | `/shop/recent` | Recently viewed products; clear history. | Horizontal rail; clear |
| TP254SHOP23 | Product Q&A | Within Product Detail | Questions, seller / buyer answers, voting. | Question list; answer form; helpful vote |

### Seller

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP255SHOP24 | Seller Dashboard | `/seller` | Today’s sales, new orders, low-stock alerts, payout summary, performance score, sales / order / product / payout analytics. | Chart + table |
| TP256SHOP25 | Products | `/seller/products` | Product list and Draft / Review / Live / Rejected states; quick edit and bulk actions. | Table; filters; bulk actions; stock badge |
| TP257SHOP26 | Add / Edit Product | `/seller/products/[id]` | Basic details, media, variants, price / discount, inventory, shipping, SEO, preview, submit. | Tabbed form; image reorder; variant matrix |
| TP258SHOP27 | Bulk Import | `/seller/products/import` | CSV template, upload, error report. | Template download; upload; error report |
| TP259SHOP28 | Inventory | `/seller/inventory` | SKU-level stock, history, low-stock threshold. | Editable table; low-stock highlight |
| TP260SHOP29 | Orders | `/seller/orders` | New / packing / shipped / delivered queues; bulk label printing. | Status tabs; table; bulk ship |
| TP261SHOP30 | Order Detail | `/seller/orders/[id]` | Items, buyer address, confirmation, packing, shipment creation, tracking, cancellation. | Timeline; label print; actions |
| TP262SHOP31 | Returns & Disputes | `/seller/returns` | Requests, decisions, evidence, deadlines. | Case table; evidence view; decision |
| TP263SHOP32 | Shipping Settings | `/seller/shipping` | Zones, rates, carriers, preparation time. | Zone table; rate form |
| TP264SHOP33 | Promotions | `/seller/promotions` | Coupons, discount campaigns, flash-sale participation. | Campaign cards; schedule form |
| TP265SHOP34 | Reviews & Q&A | `/seller/reviews` | Reviews, replies, reports. | Inbox list; reply box |
| TP266SHOP35 | Analytics | `/seller/analytics` | Sales, conversion, top products, traffic sources. | Chart + table; date range |
| TP267SHOP36 | Store Settings | `/seller/store` | Store name, banner, policies, holiday mode. | Grouped form; preview |
| TP268SHOP37 | Verification (KYC) | `/seller/verification` | Business documents, identity, status. | Stepper; status badge |
| TP269SHOP38 | Performance | `/seller/performance` | Delivery time, cancellation / return rates, rating, improvement guidance. | Score cards; metric targets |
| TP270SHOP39 | Team | `/seller/team` | Invite staff; assign scoped roles. | Member table; role selector |
| TP271SHOP40 | Payouts | `/balance/payouts?source=shop` | Shop earnings and payouts in Balance Hub. | Balance card; statement table |

### Shop Admin

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP272SHOP41 | Product Moderation | `/admin/shop/products` | New / reported products, policy violations, approve / reject. | Queue table; filters; bulk actions; preview |
| TP273SHOP42 | Categories & Attributes | `/admin/shop/categories` | Category tree, attribute sets, commission rates. | Tree + attribute form |
| TP274SHOP43 | Seller Applications | `/admin/shop/applications` | Applications, document checks, approvals. | Queue table; filters; bulk actions |
| TP275SHOP44 | Seller Management | `/admin/shop/sellers` | Seller list, suspension, commission changes, performance. | Table + detail panel; suspend |
| TP276SHOP45 | Orders Overview | `/admin/shop/orders` | All orders, filters, interventions. | Table; filters; status chips |
| TP277SHOP46 | Disputes Center | `/admin/shop/disputes` | Mediation queue, evidence, decisions, SLA. | Case table; evidence panel; SLA |
| TP278SHOP47 | Refund Approvals | `/admin/shop/refunds` | Refunds above the configured threshold; second approval. | Queue table; filters; bulk actions |
| TP279SHOP48 | Fees & Commission | `/admin/shop/fees` | Commission configuration and fee rules. | Rule table; version; effective date |
| TP280SHOP49 | Campaigns & Coupons | `/admin/shop/campaigns` | Platform campaigns, flash sales, coupons. | Campaign table; budget cap |
| TP281SHOP50 | Homepage CMS | `/admin/shop/homepage` | Banners, rails, ordering, scheduling. | Block editor; preview; schedule |
| TP282SHOP51 | Shipping Carriers | `/admin/shop/carriers` | Carrier integrations, rates, tracking integration. | Carrier table; rate test |
| TP283SHOP52 | Order Fraud Review | `/admin/shop/fraud` | Risk scores, held orders, actions. | Risk table; signals panel; hold / release |
| TP284SHOP53 | Reviews Moderation | `/admin/shop/reviews` | Fake / abusive reviews and removal. | Queue table; filters; bulk actions |
| TP285SHOP54 | Tax Config | `/admin/shop/tax` | Region-specific tax rules. | Rule table by country |

---
**Coverage:** TP192BLOG01–TP231BLOG40 and TP232SHOP01–TP285SHOP54.
