# Page Catalog — Public, Authentication, Onboarding & Social

Source: §36.1–§36.6 of the supplied project documentation. This file adds the previously omitted opening public pages and Social page IDs TP091–TP094. Page IDs and routes are preserved.

## Public / Guest Pages (TP001–TP017)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP001PUB01 | Landing | `/` | Hero and Sign Up CTA; showcase grid for eight modules; trending content; creator / seller earning opportunities; social proof; FAQ; footer. | Large typography; module icon grid; fast loading |
| TP002PUB02 | Explore | `/explore` | Featured content by module (Quiz, Blog, Shop, Jobs, Stock); category chips; sign-in prompt. | Module card grid; trending rails; lazy loading |
| TP003PUB03 | About | `/about` | Mission, team, values, contact link. | Story section; team grid; concise copy |
| TP004PUB04 | Plans / Pricing | `/pricing` | Free / Plus / Pro / Team comparison, annual toggle, FAQ, CTA. | Comparison table; annual toggle; highlighted plan; FAQ |
| TP005PUB05 | Programs | `/programs` | Creator, Seller, Affiliate, and Instructor program explanations, eligibility, earning models, application CTA. | Program cards; eligibility checklist; Apply CTA |
| TP006PUB06 | Global Search | `/search` | Search bar, tabs for All / People / Posts / Quiz / Products / Jobs / Stock / Tools, filters, recent and trending searches. | Recent + Trending; highlighted matches |
| TP007PUB07 | Help Center | `/help` | Search, categories, popular questions, Contact button. | Large search bar; category cards; searchable FAQ |
| TP008PUB08 | Help Article | `/help/[slug]` | Title, steps, screenshots, helpful vote, related articles. | Readable column; TOC; helpful vote; related links |
| TP009PUB09 | Contact / Support | `/contact` | Form with subject, message, file; CAPTCHA; response time; alternative channels. | Short form; category selector; success confirmation |
| TP010PUB10 | Terms of Service | `/legal/terms` | Version and effective date, table of contents, version history. | Readable column; sticky TOC; version badge |
| TP011PUB11 | Privacy Policy | `/legal/privacy` | What data is collected, why, retention period, user rights (export / delete), contact. | Readable column; sticky TOC; version badge |
| TP012PUB12 | Cookie Policy & Preferences | `/legal/cookies` | Category-based toggles and consent date. | Category toggle panel; Accept All and Save receive equal prominence |
| TP013PUB13 | Community Guidelines | `/legal/community` | Allowed / prohibited conduct, examples, sanction levels, appeal process. | Rule cards with examples |
| TP014PUB14 | Copyright / DMCA | `/legal/dmca` | Takedown form, counter-notice, repeat-infringer policy. | Step-based form; clear legal notice |
| TP015PUB15 | Referral Landing | `/invite/[code]` | Inviter name, reward explanation, Sign Up CTA. | Inviter card; single Sign Up CTA; reward preview |
| TP016PUB16 | Status Page | `/status` | Service-level status, active incidents, history, subscribe. | Service list + status dots; incident timeline; uptime bar |
| TP017PUB17 | Sitemap / Robots | `/sitemap.xml`, `/robots.txt` | Module-based sitemap and indexing rules. | Plain XML / text; no UI |

## Authentication (TP018–TP034)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP018AUTH01 | Login | `/login` | Email / phone + password, passkey, social login (Google, Apple, etc.), forgot-password and register links, show password, inline validation, CAPTCHA when suspicious, neutral error messages to prevent account enumeration, OTP. | Centered card; inline validation; show password |
| TP019AUTH02 | Register | `/register` | Email or phone, first / last name, gender, date of birth, country, password and strength meter, Terms / Privacy consent, age confirmation, optional referral code, social sign-up, CAPTCHA. | Centered card; inline validation; strength meter |
| TP020AUTH03 | Social Callback | `/auth/callback/[provider]` | Loading; first-time profile completion; failure reason and retry. | Full-screen loader; retry on failure |
| TP021AUTH04 | Email Verification | `/verify-email` | Email-sent confirmation, resend cooldown, change-email link. | Code input; resend timer; success state |
| TP022AUTH05 | Phone / OTP | `/verify-otp` | Six-digit code, timer, resend, failed-attempt limit. | Six-cell OTP input; auto-advance; resend countdown |
| TP023AUTH06 | Forgot Password | `/forgot-password` | Email / phone input; always show the same neutral confirmation message, regardless of account registration. | Single field; neutral confirmation |
| TP024AUTH07 | Reset Password | `/reset-password/[token]` | New password and confirmation, strength meter, breached-password warning; revoke all sessions on success. | Strength meter; show password; success → Login |
| TP025AUTH08 | MFA Challenge | `/mfa` | TOTP or passkey; recovery-code option; time-limited trusted-device option. | OTP input; recovery-code link; remember-device toggle |
| TP026AUTH09 | MFA Setup | `/settings/security/mfa` | Choose passkey / authenticator app, QR code, verification code, display and download recovery codes. | QR + manual key; setup stepper; backup codes |
| TP027AUTH10 | Recovery Codes | `/settings/security/recovery` | Remaining codes; generate a new set after step-up authentication; show-once warning. | Monospace code grid; copy / download; warning banner |
| TP028AUTH11 | Account Recovery | `/recover` | Identity verification when MFA is lost, cooldown information, support link. | Stepper; identity check; clear risk notice |
| TP029AUTH12 | New Device Approval | `/auth/device-approve` | New device information (location, browser); approve / deny. | Device / location card; equal prominence for Approve and Deny |
| TP030AUTH13 | Re-authentication | `/reauth` | Password / MFA before sensitive actions; explain the action. | Modal; password / MFA; easy cancel |
| TP031AUTH14 | Organization Invite Accept | `/invite/org/[token]` | Organization name, proposed role, accept / decline. | Organization card; role summary; accept / decline |
| TP032AUTH15 | Account Locked / Suspended | `/account/status` | Reason, duration, appeal form, support link. | Reason + duration banner; appeal CTA; support link |
| TP033AUTH16 | Consent / Policy Update | `/consent` | Summary of new Terms / Privacy; block access when required consent is missing. | Summary + diff; accept CTA; full-text link |
| TP034AUTH17 | Logout | `/logout` | Logout confirmation and option to log out from all devices. | Confirmation toast; all-devices option |

## Onboarding (TP035–TP041)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP035ONB01 | Welcome | `/onboarding` | Welcome, three-step stepper, Skip, interests, module pinning, tab customization. | Three-step stepper; Skip |
| TP036ONB02 | Interests | `/onboarding/interests` | Module-based category chips; minimum selection requirement. | Multi-select chips; minimum-three hint; Skip |
| TP037ONB03 | Modules Pin | `/onboarding/modules` | Choose modules for the tab bar and reorder by dragging. | Module card toggles; tab preview |
| TP038ONB04 | Follow Suggestions | `/onboarding/follow` | Suggested creators, groups, topics; Follow action. | Profile card list; Follow All / Skip |
| TP039ONB05 | Profile Setup | `/onboarding/profile` | Photo, name, username, bio, profile-completeness meter. | Avatar upload; inline validation; Skip |
| TP040ONB06 | Permissions | `/onboarding/permissions` | Notification permission with explanation; optional location permission. | Request one permission at a time and explain why |
| TP041ONB07 | Role Intro | `/onboarding/roles` | Opportunity to become a Creator / Seller / Instructor; defer option. | Role cards; benefits checklist; Start CTA |

## Social — Additional User Pages (TP091–TP094)

| ID | Page | Route | Required content and behavior | UI direction |
|---|---|---|---|---|
| TP091SOC18 | Groups | `/social/groups` | My groups, discover groups, invitations, create group. | Group cards; My Groups tab |
| TP092SOC19 | Group Page | `/g/[slug]` | Cover, feed, members, rules, files, About, role-based action bar. | Role-based action bar |
| TP093SOC20 | Create Group | `/social/groups/new` | Name, privacy, rules, cover, invitations. | Stepper; privacy selector |
| TP094SOC21 | Pages | `/social/pages` | Followed pages, discover pages, create page. | Page cards; Liked / Managed tabs |

## Catalog-wide conventions (from §36.0)

- **Guest:** Accessible without login and indexable for SEO (metadata, canonical URL, structured data).
- **User:** Login required; noindex.
- **Role-gated:** Requires the relevant IAM role (§29); otherwise route the visitor to an application page.
- **Staff:** Moderator / Support / Finance / Admin; separate Admin domain; MFA mandatory.
- **Shared shell:** TopBar + Tab Bar (bottom navigation on mobile), breadcrumbs on deep pages, and footer on public pages.
- **Minimum state coverage:** Idle / loading skeleton, empty / no-results, stale / refreshing, field validation, saving / queued / processing, success / receipt, retryable / terminal error, offline / partial failure, expired session / step-up / 401, forbidden / 403, not found / 404, conflict / 409, rate limited / 429, unavailable / 503, locked / suspended, expired / cancelled / refunded, and quarantined uploads. Page-family coverage is specified in §37.4.
- **Global elements:** Language / theme switch, offline banner, guest consent banner, and content-report button.
- **Accessibility:** Visible focus ring, keyboard navigation, tap targets of at least 44px, and alt text.
- **Security:** Step-up authentication for sensitive actions, CSRF protection, and page-level permission checks.
- **Design rules:** Put primary content in the first viewport; use Skeleton → Content; provide empty / error states; use one primary CTA; keep dashboard sidebars collapsible (icon-only when collapsed).

---
**Coverage:** TP001PUB01–TP017PUB17, TP018AUTH01–TP034AUTH17, TP035ONB01–TP041ONB07, and TP091SOC18–TP094SOC21.
