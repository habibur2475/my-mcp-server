# 13–15. Stock Media, Tools and Blog Modules

## 13. Stock Media

### Purpose and asset types
An asset marketplace with Free and Premium tiers. Supported asset types: Photos; Vectors (SVG/AI/EPS); Illustrations; Icons; Videos/Footage; Audio/Music/SFX; 3D Models; PSD/Figma/Canva templates; Mockups; Fonts; Presentation/Social Templates; and AI-generated assets (with a separate label).

### Core capabilities
- Search and filters: type, orientation, color, size/resolution, license, free/premium, date, popularity and AI/non-AI.
- Asset detail: watermarked preview, metadata, tags, license information, contributor, related/similar assets and download.
- Collections/Boards, Favorites, Download History and re-download.
- Contributor Portal: upload, metadata editor, submission status, earnings and payout.
- Licensing: Free (Attribution), Standard, Extended and Editorial. Each download receives a PDF License Certificate.

### Advanced capabilities
- Visual Search by uploaded image; similar assets using CLIP embeddings and pgvector/OpenSearch k-NN; color and semantic text search. These are later capabilities: pgvector/OpenSearch and their supporting runtime are not Phase 0/1 dependencies and require a demonstrated search need, measurable acceptance criteria and ADR.
- AI tagging/metadata extraction (title, tags, category and color) is an optional later capability. Do not add a Python/ML runtime in Phase 0/1; require an approved model/provider, data-handling and privacy review, evaluation, measurable benefit and ADR.
- Upload pipeline: presigned multipart upload → virus scan → format/quality check → duplicate detection (perceptual hash) → AI/human review queue → publish. Generate watermarked previews and thumbnails automatically.
- Secure delivery: signed, expiring download URL; originals stay in private buckets; hotlink protection.
- Credits/download limits: daily Free limit; subscription monthly credits; pay-per-asset; Team/Enterprise seats.
- AI Generation Studio: text-to-image/vector/edit, background removal, upscale and variations, credit-based. This is a later, separately approved provider integration; respect training opt-out and AI disclosure, and do not assume it is part of the Phase 0/1 stack.
- Legal/trust: model/property releases, copyright/DMCA workflow, content fingerprinting, trademark/logo detection, contributor KYC and tax form.
- Contributor growth: views/downloads/revenue per asset, trending keyword insights, contributor commission tiers, bulk upload (SFTP/API) and collection promotion.
- Integrations: Figma/Canva/Photoshop plugins, public API/API key (Developer Plan), social share and portfolio links.

## 14. Tools

### Tool architecture
Each tool is a plugin with a tool.config.ts containing id, name, category, inputSchema and run(). Adding a tool should mean adding one folder. A shared ToolLayout follows Input → Run → Result → Share/Copy/Download. Run client-side where practical for privacy and lower server cost.

### Categories and examples

| Category | Examples |
|---|---|
| Text | Word/character counter, case converter, diff checker, Markdown preview, Unicode ↔ legacy font converter (Bengali, Hindi, etc.) |
| Image | Resize, compress, crop, format converter, AI background removal, QR generator |
| PDF/File | Merge, split, compress, PDF ↔ image/Word |
| Developer | JSON formatter, Base64, regex tester, JWT decoder, hash, UUID, cron builder |
| Calculator | EMI/loan, Zakat, tax, currency, unit, date, BMI, percentage |
| Utility | Password generator, link shortener, Pomodoro timer, notes, color picker |
| AI | Summarizer, translator, grammar checker, content writer |

Tool features: Favorites, Recent, History, Share Result, Embed, free/premium limits, API access, Tool Request Form and usage analytics.

## 15. Blog and Publishing

### Roles
- Reader: read, follow, bookmark, comment and subscribe.
- Writer: write and publish articles (immediately, with verified email).
- Partner Writer: approved for the Partner Program and eligible for monetization.
- Publication Owner/Editor: manage a publication, invite writers and run editorial review.
- Staff (Editorial/Moderator): curation, takedown and demonetization.

### Core capabilities
- Block-based rich-text editor (Tiptap/ProseMirror), Markdown shortcuts, slash menu, floating toolbar, image/video/code/table/callout/quote, autosave and distraction-free mode.
- Drafts, scheduled publishing, version history/restore and desktop/mobile/SEO/reader previews.
- Cover image, subtitle, topics/tags, series, reading time, table of contents and custom slug.
- Clap/Like reactions, two-level nested comments, highlights/private notes, bookmarks/reading lists and sharing.
- Follow authors/topics/publications; notifications and email digest.
- Embeds: YouTube/Vimeo, social post, Gist/code, Quiz, Shop product, Stock asset, map and poll.

### Advanced capabilities
- Multi-author Publications with Owner/Editor/Writer roles and Draft → Review → Approved → Published workflow; style guide, custom domain (CNAME + automatic SSL) and branding.
- Newsletters: subscriber list, email broadcast, free/paid tiers, welcome series and open/click analytics.
- Paywall: Free, Members-only, one-time Paid and Metered (example: three free articles per month); server-side gating and SEO-friendly teaser.
- Co-authoring, inline suggestions, import from Medium/WordPress/Substack/Markdown, export, cross-post and canonical URL.
- Optional credit-based AI Assist: outline, grammar/style, title/SEO suggestions, summary, translation and text-to-speech narration; option to disclose AI use.
- Audio/podcast mode, long-form series, collections and print/PDF/ePub export.
- Comment moderation, author Q&A and audience insights.

### Writer Studio and revenue
Writer Studio includes Dashboard, Stories (Drafts/Scheduled/Published), Editor, Stats (Views, Reads, Read Ratio, Followers, Traffic Source, Geography), Earnings (by source; Pending/Available; statements), Subscribers/Newsletter, Comments and Settings (pricing, paywall defaults, domain, payout, tax). Creator earnings also appear in Creator Hub.

Revenue sources in the source include:
- Membership Pool allocated among Partner articles read by each Plus/Pro member.
- Paid/paywalled articles.
- Author subscriptions/newsletters (source's starting platform fee ~10%).
- Tips/donations through Wallet.
- In-article native ad revenue share (source's starting share ~50% for Partner writers).
- Affiliate/embed commissions from Shop/Stock.
- Sponsored Post Marketplace with escrow (source's starting platform fee 10–15%).
- Commissioned/bounty articles from Jobs or Forum.

The percentages are explicitly starting assumptions and configurable through the Fee Engine. Membership Pool allocation is reader-allocated: each member's monthly pool portion is distributed among that member's Partner articles read, weighted by a capped function of verified reading time, scroll depth, completion and return factors. If the member reads nothing, the allocation goes to the Quality Bonus Pool.

### Earnings integrity
1. Ingest minimized, consent/visibility-aware reading-event batches. Heartbeat interval and thresholds remain TBD after privacy, anti-abuse and product tests.
2. NestJS validates schema, ownership, deduplication, session visibility and configured velocity/risk rules. VPN/proxy alone is not a rejection reason.
3. Deterministic, replayable TypeScript/SQL aggregation creates versioned estimated earning snapshots. No Temporal or ClickHouse requirement in the MVP.
4. Close an approved accounting period using a frozen versioned attribution/rule set, reconcile the eligible net pool and create balanced pending ledger postings. Finance/legal approval is required for fees, taxes, withholding and hold/release periods.
5. Pay out only through a launch-market-verified provider/local rail. Cadence, minimum, statement fields and currency require approval.
6. Fraud/plagiarism cases enter review/appeal. Approved corrections create linked reversal/adjustment entries and immutable audit events; never edit posted ledger entries.

All stages must be idempotent and replayable. The Writer Dashboard distinguishes Estimated from Final earnings.

### Partner Program, moderation and discovery
- Starting eligibility assumptions: verified account, at least three published original articles, policy compliance, KYC/tax form and supported payout region.
- Applications use automated checks plus editorial review; provide reasons and allow reapplication.
- Original content only; disclose AI assistance; policy strikes suspend monetization.
- Writers choose per-article monetization: on/off, Free, Members-only or Paid.
- Plagiarism/duplicate detection, translated-spam detection, low-quality/AI spam, clickbait, link spam and fake-engagement detection.
- Report → Review → Strike → Appeal; copyright/DMCA workflow; Editors' Picks and featured curation; distribution increases as trust grows.
- Content policy prohibits hate, fraud, misinformation, adult and illegal content.
- Discovery: For You, Following, Latest and Topic Feeds; daily/weekly digest and push.
- SEO: Next.js SSG/ISR, Article/NewsArticle structured data, canonical, sitemap, Open Graph/Twitter Card, RSS/Atom and paywall markup.
- Search covers Article, Author, Topic and Publication with typo tolerance and semantic search.

### Ecosystem integration
Forum threads/answers can expand into articles; new articles can auto-share to Social; Shop/Stock embeds support affiliate attribution; Blog articles can embed Quiz; Jobs supports author portfolios and commissioned writing; Ads placements include in-article slots and promoted-article feed cadence.

### Data/API/events/permissions
- Store ProseMirror JSON as the canonical content and rendered HTML/Markdown as cache; create post_versions on each publish; use MediaPort for media.
- Example API: POST /api/v1/blog/posts; PATCH /api/v1/blog/posts/{id}; POST /api/v1/blog/posts/{id}/publish; GET /api/v1/blog/feed; POST /api/v1/blog/reading-events (batch); GET /api/v1/blog/studio/earnings.
- Events: post.published, post.updated, post.unpublished, reading.validated, earnings.accrued, partner.approved, payout.requested.
- Permissions: blog:post:create/update/publish/delete, blog:post:monetize, blog:publication:manage, blog:partner:apply, blog:earnings:view, blog:post:takedown (Staff).
- Entitlements: blog.post.max_drafts, blog.newsletter.send_per_month, blog.custom_domain, blog.ai_assist_credits.
