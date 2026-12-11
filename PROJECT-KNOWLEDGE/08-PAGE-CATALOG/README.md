# 36. Page Catalog — Structure and Access Rules

The source page catalog defines page IDs, page names, routes, page contents and design guidance. Existing IDs TP001–TP466 are immutable. Additional IDs TP467–TP483 are appended in Section 37.4; do not reuse or renumber an existing ID.

## 36.0 How to read the catalog

Platform-wide pages come first: public/guest, authentication, onboarding, common user/account, Balance Hub, Affiliate, Support and staff/admin pages. Module pages follow in four access groups:
1. Guest/Public
2. Signed-in User
3. Creator/Seller/Provider (role-gated)
4. Admin/Moderator

Each catalog row is intended to specify: Page ID, page name, route, page contents and design guidance.

## Access definitions

| Access class | Meaning |
|---|---|
| Guest | Available without sign-in; indexable for SEO with metadata, canonical URL and structured data |
| User | Sign-in required; noindex |
| Role | Requires a specific IAM role (Section 29); otherwise route to the “Apply” page |
| Staff | Moderator/Support/Finance/Admin; separate Admin domain and mandatory MFA |

## Common elements and states

- Structure: TopBar + Tab Bar (Bottom Navigation on mobile), breadcrumbs on deep pages and footer on public pages.
- Universal: language/theme switch, offline banner, consent banner for guests and Report action on content.
- Accessibility: focus ring, keyboard navigation, 44px+ tap targets and alt text.
- Security: step-up authentication for sensitive actions, CSRF protection and page-level permission checks.
- Dashboard sidebars are collapsible; collapsed state shows icons and hover expands the sidebar.

Minimum common UI-state coverage:
- Idle/loading (skeleton), empty/no-results, stale/refreshing, field validation.
- Saving/queued/processing, success/receipt, retryable/terminal error.
- Offline/partial failure, expired session/step-up/401, forbidden/403, not found/404.
- Conflict/409, rate limited/429, unavailable/503.
- Locked/suspended, expired/cancelled/refunded and quarantined upload.

Section 37.4 adds page-family acceptance requirements: auth, feed/search, money, media/UGC and admin/moderation. Loading/empty/error/403/404 alone is not sufficient.

## Platform-wide catalog groups

| Source subsection | Page ID range | Page family |
|---|---|---|
| 36.1 | TP001PUB01–TP017PUB17 | Public/Guest |
| 36.2 | TP018AUTH01–TP034AUTH17 | Authentication |
| 36.3 | TP035ONB01–TP041ONB07 | Onboarding |
| 36.4 | TP042USR01–TP062USR21 | Common user/account |
| 36.5 | TP063BAL01–TP073BAL11 | Balance Hub |
| 36.15 | Affiliate and Support pages (see source IDs TP424–TP433) | Affiliate/Support |
| 36.16 | TP434ADM01–TP466ADM33 | Platform Admin Console |

The source includes module-specific guest, user, creator/provider and admin/moderator pages for Social/Messenger, Quiz, Forum, Stock Media, Tools, Blog, Shop and Jobs. The source also adds TP467–TP483 for sessions/devices, organizations, conditional HRMS/LMS, Developer Platform and Launch Readiness.

## Selected public page examples

| Page ID | Page | Route | Main content |
|---|---|---|---|
| TP001PUB01 | Landing | / | Hero/sign-up CTA, module showcase, trending content, creator/seller earning opportunities, social proof, FAQ and footer |
| TP002PUB02 | Explore | /explore | Featured module content, category chips and sign-in prompt |
| TP003PUB03 | About | /about | Mission, team, values and contact links |
| TP004PUB04 | Plans/Pricing | /pricing | Free/Plus/Pro/Team comparison, annual toggle, FAQ and CTA |
| TP005PUB05 | Programs | /programs | Creator/Seller/Affiliate/Instructor program explanation, eligibility and application CTA |
| TP006PUB06 | Global Search | /search | Search tabs and filters for people, posts, quizzes, products, jobs, stock and tools |
| TP007PUB07 | Help Center | /help | Search, categories, popular questions and contact |
| TP010PUB10 | Terms of Service | /legal/terms | Version, effective date, table of contents and history |
| TP011PUB11 | Privacy Policy | /legal/privacy | Data collected, purpose, retention, user rights and contact |
| TP012PUB12 | Cookie Policy & Preferences | /legal/cookies | Category toggles, consent date, Accept All and Save |
| TP014PUB14 | Copyright/DMCA | /legal/dmca | Takedown form, counter-notice and repeat-infringer policy |
| TP016PUB16 | Status Page | /status | Service status, incidents, history and subscription |

## Authentication and account page examples

| Page ID | Page | Route |
|---|---|---|
| TP018AUTH01 | Login | /login |
| TP019AUTH02 | Register | /register |
| TP021AUTH04 | Email Verification | /verify-email |
| TP022AUTH05 | Phone/OTP | /verify-otp |
| TP023AUTH06 | Forgot Password | /forgot-password |
| TP024AUTH07 | Reset Password | /reset-password/[token] |
| TP025AUTH08 | MFA Challenge | /mfa |
| TP026AUTH09 | MFA Setup | /settings/security/mfa |
| TP028AUTH11 | Account Recovery | /recover |
| TP035ONB01 | Welcome | /onboarding |
| TP042USR01 | Universal Home | /home |
| TP043USR02 | Notifications | /notifications |
| TP046USR05 | My Roles & Workspaces | /roles |
| TP048USR07 | Account Settings | /settings/account |
| TP056USR15 | Data & Account | /settings/data |
| TP058USR17 | Subscription & Billing | /billing |

## Balance Hub page examples

| Page ID | Page | Route |
|---|---|---|
| TP063BAL01 | Overview | /balance |
| TP064BAL02 | Earnings | /balance/earnings |
| TP065BAL03 | Promotional Credits | /balance/credits |
| TP067BAL05 | Transactions | /balance/transactions |
| TP068BAL06 | Statements | /balance/statements |
| TP069BAL07 | Payout Methods | /balance/methods |
| TP070BAL08 | Request Payout | /balance/payout |
| TP071BAL09 | Payout History | /balance/payouts |
| TP072BAL10 | Tax & Invoices | /balance/tax |
| TP073BAL11 | Refunds & Disputes | /balance/disputes |

## Important note on completeness

This English index establishes the catalog structure, access rules, page families and selected platform-wide entries. The full row-by-row translation of every source page TP001–TP466 remains a separate completion task; this file does not claim that all 466 source rows have already been translated. The source DOCX remains unchanged and is linked from [Start Here](../START_HERE.md).
