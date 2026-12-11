# Page Catalog — Jobs, Stock Media & Tools

Source: §36.11–§36.13 of the supplied project documentation. Page IDs and routes are preserved.

## Jobs & Gigs Marketplace (TP286–TP333)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP286JOB01 | Jobs Home | `/jobs` | Prominent search, recommendations, categories, popular companies, smart filters. | Large search + smart filters |
| TP287JOB02 | Job Search | `/jobs/search` | Results and preview pane; filters for type, experience, salary, remote status, and date; saved searches for signed-in users. | Desktop master-detail, two columns |
| TP288JOB03 | Job Detail | `/jobs/[slug]` | Title, company, salary when available, description, requirements, benefits, sticky Apply, Save, Share, related jobs, JobPosting structured data. | Sticky Apply |
| TP289JOB04 | Company Page | `/jobs/company/[slug]` | Overview, culture, open roles, location, Follow. | Cover; About; open jobs; reviews |
| TP290JOB05 | SEO: Category / Location | `/jobs/c/[cat]`, `/jobs/in/[city]` | Job listings, average salary, filters. | Landing list; filter chips; breadcrumbs |
| TP291JOB06 | Salary Insights | `/jobs/salaries` | Salary ranges and trends by role. | Range chart; filters; source note |
| TP292JOB07 | For Employers | `/jobs/employers` | Benefits, plans and pricing, Post a Job CTA. | Value cards; pricing teaser; CTA |
| TP293JOB08 | Gigs Home | `/gigs` | Categories, popular gigs, freelancers. | Category cards; search; top sellers |
| TP294JOB09 | Gig Detail | `/gigs/[slug]` | Basic / Standard / Pro packages, description, reviews, freelancer profile, order action. | Gallery; package tabs; sticky order |
| TP295JOB10 | Talent Profile | `/talent/[username]` | Skills, portfolio, reviews, Hire / Message. | Header; portfolio; reviews; contact CTA |

### Candidate / Buyer

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP296JOB11 | Apply Flow | `/jobs/[slug]/apply` | Resume → questions → review → submit; save draft. | Stepper |
| TP297JOB12 | My Applications | `/jobs/me/applications` | Applied / Viewed / Interview / Offer / Rejected status tabs. | Status badges |
| TP298JOB13 | Application Detail | `/jobs/me/applications/[id]` | Timeline, messages, withdraw action. | Status timeline; message thread |
| TP299JOB14 | Saved Jobs | `/jobs/me/saved` | Saved jobs and expiry alerts. | Card list; remove; alert toggle |
| TP300JOB15 | Job Alerts | `/jobs/me/alerts` | Saved searches, frequency, channels. | Alert cards; frequency selector |
| TP301JOB16 | Resume Builder | `/jobs/me/resume` | Section editor, live preview, templates, PDF export. | Split editor |
| TP302JOB17 | My Job Profile | `/jobs/me/profile` | Skills, experience, education, portfolio, preferences, recruiter visibility. | Section cards; completeness meter |
| TP303JOB18 | Recommended Jobs | `/jobs/me/recommended` | AI-matched jobs, match explanations, “Not interested” action. | Match percentage badge; dismiss |
| TP304JOB19 | Interviews | `/jobs/me/interviews` | Schedule, meeting link, preparation tips. | Calendar / list; join; reschedule |
| TP305JOB20 | Assessments | `/jobs/me/assessments` | Assessments, time limits, results. | Timer; progress; distraction-free |
| TP306JOB21 | Offers | `/jobs/me/offers` | Offer details; accept, decline, or negotiate. | Offer card; confirm accept / decline |
| TP307JOB22 | Gig Orders | `/gigs/me/orders` | Purchased gigs, delivery, revisions, reviews. | Status tabs; delivery timeline; chat |

### Employer / Freelancer

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP308JOB23 | Employer Dashboard | `/employer` | Active jobs, new applications, interviews today, metrics. | Stat cards; pipeline summary |
| TP309JOB24 | Company Profile | `/employer/company` | Logo, description, culture, photos, verification status. | Live preview; branding form |
| TP310JOB25 | Post a Job | `/employer/jobs/new` | Basic details, description, requirements, salary, screening questions, pipeline stages, preview, publish / boost. | Stepper; template selector; preview |
| TP311JOB26 | My Jobs | `/employer/jobs` | Status, application count, expiry, renew / close. | Status tabs; table; row actions |
| TP312JOB27 | Applicant Pipeline | `/employer/jobs/[id]/pipeline` | Kanban: Applied → Screen → Interview → Offer → Hired; drag and drop; bulk actions; candidates. | Drag-and-drop Kanban |
| TP313JOB28 | Candidate Profile | `/employer/candidates/[id]` | Resume, answers, notes, score, explainable AI match, messaging. | Resume viewer; notes; stage selector |
| TP314JOB29 | Talent Search | `/employer/talent` | Skill / location filters, saved lists, contact. | Filters + result cards; save search |
| TP315JOB30 | Interview Scheduler | `/employer/interviews` | Calendar, proposed times, meeting links, reminders. | Calendar grid; slot picker; invite |
| TP316JOB31 | Offers | `/employer/offers` | Create and send offers; status. | Offer form; template; status |
| TP317JOB32 | Assessments Builder | `/employer/assessments` | Create assessments, assign them, view results. | Question editor; preview |
| TP318JOB33 | Team & Roles | `/employer/team` | Invite recruiters; role and job-scoped access. | Member table; role selector |
| TP319JOB34 | Analytics | `/employer/analytics` | Application sources, time-to-hire, hiring funnel. | Chart + table |
| TP320JOB35 | Plans & Billing | `/employer/billing` | Plans, job-post credits, invoices. | Plan cards; invoice table |
| TP321JOB36 | Gig Studio | `/gigs/studio` | Create / edit gigs, orders, proposals, earnings linked to Balance Hub. | Gig editor; package form; preview |

### Jobs Admin

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP322JOB37 | Job Moderation | `/admin/jobs/review` | Scam, duplicate, or policy-violating jobs and actions. | Queue table; filters; bulk actions |
| TP323JOB38 | Company Verification | `/admin/jobs/companies` | Verification requests, documents, badges. | Document viewer; checklist |
| TP324JOB39 | Employer Approvals | `/admin/jobs/employers` | New employers, limits, suspension. | Queue table; filters; bulk actions |
| TP325JOB40 | Reports | `/admin/jobs/reports` | Reported jobs / profiles and actions. | Queue table; filters; bulk actions |
| TP326JOB41 | Taxonomy | `/admin/jobs/taxonomy` | Categories, skills, titles, merging. | Tree; merge |
| TP327JOB42 | Featured Jobs | `/admin/jobs/featured` | Pin, reorder, schedule. | Sortable list; schedule |
| TP328JOB43 | AI Match Tuning | `/admin/jobs/ai-match` | Weights, fairness audits, result review. | Weight sliders; preview; version |
| TP329JOB44 | Scam Detection | `/admin/jobs/scams` | Suspicious employers, signals, blocking. | Flag table; signals; block |
| TP330JOB45 | Pricing & Plans | `/admin/jobs/plans` | Posting prices, plans, promotions. | Plan matrix; inline edit |
| TP331JOB46 | Gigs Moderation | `/admin/jobs/gigs` | Gig reviews and policy violations. | Queue table; filters; bulk actions |
| TP332JOB47 | Gig Disputes | `/admin/jobs/gig-disputes` | Mediation, evidence, decisions. | Case table; evidence |
| TP333JOB48 | Candidate Data Requests | `/admin/jobs/privacy` | Data export / deletion requests and deadlines. | Request queue; deadline badge |

## Stock Media (TP334–TP377)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP334STOCK01 | Stock Home | `/stock` | Large search; image / vector / video / audio / 3D / template type chips; trending, collections, free picks. | Large search + type chips; masonry rails |
| TP335STOCK02 | Search Results | `/stock/search` | Masonry / justified grid; filters for type, orientation, color, license, AI-generated status, and people; Save / Download quick actions. | Masonry grid; sticky filters |
| TP336STOCK03 | Category | `/stock/c/[slug]` | Featured and new category assets; filters. | Masonry grid; filter bar; breadcrumbs |
| TP337STOCK04 | Asset Detail | `/stock/a/[id]` | Large watermarked preview, license panel, download CTA, keywords, creator, similar assets, collections, applicable AI-generated label. | Preview left; license + CTA right; sticky mobile download bar |
| TP338STOCK05 | Collection | `/stock/collections/[slug]` | Curated assets, creator, save collection. | Header + masonry grid; Save All |
| TP339STOCK06 | Contributor Profile | `/stock/by/[username]` | Portfolio, download count, Follow. | Cover; stats; portfolio grid; Follow |
| TP340STOCK07 | Free Picks | `/stock/free` | Free assets and applicable terms. | Masonry grid; Free badge |
| TP341STOCK08 | Pricing / Plans | `/stock/pricing` | Free / Pro / Team comparison, credit packs, annual toggle, FAQ. | Comparison table; annual toggle |
| TP342STOCK09 | Licenses | `/stock/licenses` | License types, usage rules, examples, restrictions. | Comparison table; use-case icons |
| TP343STOCK10 | Visual Search | `/stock/visual-search` | Upload an image or provide a link; find similar assets; filter results. | Drag-and-drop image; similar grid |
| TP344STOCK11 | Contribute | `/stock/contribute` | How contributors earn, royalty rates, guidelines, application CTA. | Value cards; steps; Apply CTA |

### User

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP345STOCK12 | Library | `/stock/library` | Saved assets, boards / folder tree, downloads, licenses. | Grid + folder tree |
| TP346STOCK13 | Download Center | `/stock/library/downloads` | Re-download, choose file format, download history. | Table; re-download; license link |
| TP347STOCK14 | License Detail | `/stock/licenses/[id]` | License certificate, asset, usage rights, PDF. | Certificate layout; PDF download |
| TP348STOCK15 | Plan & Credits | `/stock/account` | Current plan, remaining credits / downloads, usage history, upgrade. | Plan card; credit meter; top-up |
| TP349STOCK16 | Checkout | `/stock/checkout` | Plan / credit pack / single asset, tax, payment, receipt. | Stepper; order summary; minimal fields |
| TP350STOCK17 | AI Studio | `/stock/ai` | Prompt, style, aspect ratio, results, history, credit usage, save to Library, usage policy. | Split canvas |
| TP351STOCK18 | Following | `/stock/following` | New work from followed creators. | Creator cards; new uploads feed |
| TP352STOCK19 | Team Workspace | `/stock/team` | Seats, shared Library, license allocation, usage reports. | Shared boards; member roles |
| TP353STOCK20 | Report Asset | Modal | Report reason (copyright / inappropriate / incorrect tags) and details. | Bottom sheet; reason; evidence |

### Contributor

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP354STOCK21 | Contributor Onboarding | `/stock/studio/onboarding` | Terms, identity / KYC, tax information, payout method, sample work. | Stepper; agreement; tax form |
| TP355STOCK22 | Contributor Dashboard | `/stock/studio` | Earnings, upload status, download trends, insights. | Chart + table |
| TP356STOCK23 | Upload Wizard | `/stock/studio/upload` | File → metadata (title, keywords, AI suggestions) → releases (model / property) → submit; bulk editing. | Four-step stepper; bulk edit |
| TP357STOCK24 | My Portfolio | `/stock/studio/assets` | Pending / Approved / Rejected assets, filters, bulk actions. | Grid; status filter; bulk edit |
| TP358STOCK25 | Rejection Feedback | `/stock/studio/assets/[id]` | Rejection reason, examples, correction and resubmission. | Reason cards; fix tips; resubmit |
| TP359STOCK26 | Releases | `/stock/studio/releases` | Upload releases, link them to assets, verification status. | Table + upload; asset link |
| TP360STOCK27 | Sales Insights | `/stock/studio/insights` | Downloads, top assets, search terms, countries. | Chart + table |
| TP361STOCK28 | Royalty Statements | `/balance/statements?source=stock` | Monthly royalties in Balance Hub. | Monthly table; PDF download |
| TP362STOCK29 | My Collections | `/stock/studio/collections` | Create collections, add assets, publish. | Board grid; reorder |
| TP363STOCK30 | Contributor Profile Edit | `/stock/studio/profile` | Bio, image, links, visibility. | Live preview form |
| TP364STOCK31 | Learn | `/stock/studio/learn` | Guidelines, common rejection reasons, demand trends. | Guide cards; video tutorials |
| TP365STOCK32 | Levels | `/stock/studio/levels` | Levels, commission rates, next-level requirements. | Progress ring; level benefits |

### Stock Admin

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP366STOCK33 | Asset Review Queue | `/admin/stock/review` | Asset preview, quality / copyright / release checks, approve / reject with reason, bulk review, QA samples. | Preview grid; approve / reject keys; reason selector |
| TP367STOCK34 | Copyright & IP Reports | `/admin/stock/ip` | DMCA, takedowns, counter-notices, repeat infringers. | Case queue; side-by-side comparison |
| TP368STOCK35 | Similarity & Duplicates | `/admin/stock/duplicates` | Suspected duplicates / stolen assets, comparison, actions. | Match-pairs view; similarity score |
| TP369STOCK36 | AI Content Policy | `/admin/stock/ai-policy` | AI-generated labels, policy checks, prohibited subjects. | Rule form; label preview |
| TP370STOCK37 | Taxonomy & Keywords | `/admin/stock/taxonomy` | Categories, keywords, synonyms. | Tree; bulk edit |
| TP371STOCK38 | Licensing Config | `/admin/stock/licensing` | License types, terms, versions. | License matrix; version |
| TP372STOCK39 | Plans & Credits | `/admin/stock/plans` | Plans, credit packs, pricing. | Plan matrix; inline edit |
| TP373STOCK40 | Contributor Management | `/admin/stock/contributors` | Levels, commissions, suspension, KYC. | Table + detail panel; level control |
| TP374STOCK41 | Royalty Runs | `/admin/stock/royalties` | Monthly calculation, review, Finance approval. | Run table; totals preview; approve |
| TP375STOCK42 | Curation | `/admin/stock/curation` | Featured collections and homepage ordering. | Drag-and-drop collections; schedule |
| TP376STOCK43 | Search Tuning | `/admin/stock/search` | Ranking, synonyms, blocked terms. | Boost rules; test query |
| TP377STOCK44 | Fraud Review | `/admin/stock/fraud` | Download abuse, account sharing, actions. | Risk table; signals panel |

## Tools (TP378–TP396)

### Public / Guest

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP378TOOL01 | Tools Home | `/tools` | Search, category grid, popular tools, favorites for signed-in users. | Search + category grid + favorites |
| TP379TOOL02 | Category | `/tools/c/[slug]` | Tool list and filters. | Tool card grid; filter; favorite star |
| TP380TOOL03 | Tool Page | `/tools/[slug]` | Inputs on left and results on right (stacked on mobile); usage limits, privacy / data-processing note, FAQ, related tools, SEO content. | Input left; result right; mobile stacked |

### User

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP381TOOL04 | Favorites | `/tools/me/favorites` | Favorite tools and ordering. | Card grid; reorder |
| TP382TOOL05 | History | `/tools/me/history` | Saved results, rerun, clear history. | List; rerun; clear |
| TP383TOOL06 | Usage & Limits | `/tools/me/usage` | Usage, plan limits, upgrade. | Meter; plan comparison; upgrade CTA |
| TP384TOOL07 | Presets | `/tools/me/presets` | Saved input configurations. | Preset cards; apply / edit |

### Tool Developer

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP385TOOL08 | Developer Console | `/tools/dev` | Developer’s tools, status, usage, earnings. | Stat cards; tool list |
| TP386TOOL09 | Create / Edit Tool | `/tools/dev/[id]` | Manifest, UI schema, input / output definitions, permission declarations. | Form + schema editor; live preview |
| TP387TOOL10 | Sandbox | `/tools/dev/[id]/test` | Test execution, logs, errors. | Split input / output; logs panel |
| TP388TOOL11 | Submit & Versions | `/tools/dev/[id]/versions` | Submit for review, version history, rollback. | Version table; changelog; submit |
| TP389TOOL12 | Tool Analytics | `/tools/dev/[id]/analytics` | Usage, error rate, reviews. | Chart + table |
| TP390TOOL13 | Developer Docs | `/tools/dev/docs` | Plugin framework guide, examples, policies. | Sidebar TOC; code blocks; search |

### Tools Admin

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP391TOOL14 | Tool Registry | `/admin/tools` | All tools, enable / disable, feature flags, limits. | Table; status toggle; version |
| TP392TOOL15 | Review Queue | `/admin/tools/review` | Review submitted tool code and behavior; approve. | Queue table; filters; bulk actions |
| TP393TOOL16 | Abuse Monitoring | `/admin/tools/abuse` | Rate-limit violations, abuse patterns, blocking. | Alert table; rate graph |
| TP394TOOL17 | Categories | `/admin/tools/categories` | Categories and ordering. | Tree; reorder |
| TP395TOOL18 | Usage Analytics | `/admin/tools/analytics` | Usage and cost by tool. | Chart + table |
| TP396TOOL19 | Limits per Plan | `/admin/tools/limits` | Usage limits by plan. | Plan × limit matrix; inline edit |

---
**Coverage:** TP286JOB01–TP333JOB48, TP334STOCK01–TP377STOCK44, and TP378TOOL01–TP396TOOL19.
