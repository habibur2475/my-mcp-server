# User Journey

**Document ID:** PF-05  
**Version:** 1.0  
**Status:** Draft  
**Category:** Project Foundation  
**Related Documents:** Project Overview · Vision and Scope · Requirements · Business Model

---

## 1. Purpose

This document describes how different users discover, access, navigate, and participate in the unified digital ecosystem.

It defines primary user journeys, shared experience principles, cross-module interactions, and important journey outcomes.

The purpose is to ensure that the platform provides one coherent experience rather than disconnected workflows across separate services.

Detailed page layouts, screen specifications, API contracts, database structures, and module-specific business rules belong in their respective specifications.

## 2. User Journey Principles

All user journeys must follow these principles:

1. **One Account:** Users should access enabled platform capabilities through one account.
2. **One Application Experience:** Navigation, identity, notifications, and account settings should remain consistent across modules.
3. **Progressive Onboarding:** Ask for information when it becomes necessary instead of requiring excessive information during registration.
4. **Multiple Participation Types:** One person may participate in different capacities without maintaining separate accounts.
5. **Contextual Access:** Users should discover relevant features based on their interests, permissions, verification, and entitlements.
6. **Consistent Interaction:** Common actions such as search, reporting, messaging, and account management should behave consistently.
7. **Transparent Transactions:** Prices, fees, terms, eligibility, and financial consequences must be visible before confirmation.
8. **Accessible Experience:** Journeys must support responsive layouts, accessibility, localization, and different device capabilities.
9. **User Control:** Users must have appropriate control over privacy, notifications, preferences, and account information.
10. **Secure by Default:** Protected actions must be authorized by the backend, regardless of frontend navigation or visibility.

## 3. User Categories

The following categories describe common participation patterns. They are not fixed application roles or mutually exclusive account types.

| User Category | Primary Objective |
|---|---|
| Guest | Discover the platform and understand available services |
| General User | Connect, communicate, explore, and use platform features |
| Student or Learner | Access learning resources and develop knowledge and skills |
| Knowledge Contributor | Share useful information, answers, and educational material |
| Content Creator | Publish and manage content across supported modules |
| Job Seeker | Discover employment opportunities and manage applications |
| Employer or Recruiter | Publish jobs and manage recruitment activities |
| Freelancer | Offer services and complete independent projects |
| Client | Discover freelancers and manage contracted work |
| Buyer | Discover and purchase products or digital assets |
| Seller | Manage products, orders, customers, and sales |
| Educator or Publisher | Create and distribute educational or informational content |
| Organization Member | Participate in organization-managed activities |
| Organization Administrator | Manage authorized organization resources and members |
| Advertiser | Create and manage approved advertising campaigns |

A single account may belong to several categories simultaneously. These categories must not be implemented as a fixed role list. Authorization must follow the platform's role, permission, resource-scope, attribute, and workflow model.

## 4. Shared User Lifecycle

The common user lifecycle provides a consistent foundation for all participation types.

### 4.1 Discovery

A person discovers the platform through public content, search engines, shared links, referrals, advertisements, or direct visits.

The person should be able to:

- Understand the platform's purpose.
- Explore publicly available information.
- Discover relevant modules and services.
- View public profiles and eligible public content.
- Understand available registration and access options.

Private information and protected functionality must remain inaccessible to guests.

### 4.2 Registration and Authentication

When a person chooses to participate in a protected feature, the platform may request registration or authentication.

The journey may include:

1. Registration initiation.
2. Required identity and account information.
3. Credential or supported authentication verification.
4. Applicable consent and policy acceptance.
5. Account creation.
6. Initial account access.

The platform should minimize unnecessary registration requirements. Verification must be requested according to the sensitivity of the action or applicable policy.

### 4.3 Initial Account Setup

After registration, users may complete relevant account setup.

Potential activities include:

- Adding a profile photo.
- Providing a display name.
- Selecting language and regional preferences.
- Adding professional or educational information.
- Setting privacy preferences.
- Configuring notification preferences.
- Discovering relevant modules.
- Connecting with people or organizations.

The platform must not force every user to complete every profile field before accessing unrelated features.

### 4.4 Personalization and Discovery

Users can discover relevant content, people, opportunities, services, and tools.

Discovery may use:

- User-selected interests.
- Search queries.
- Followed topics and communities.
- Learning interests.
- Professional skills.
- Location where relevant and permitted.
- Organization membership.
- Available modules and entitlements.
- Authorized recommendations.

Recommendations must respect privacy, authorization, content visibility, and applicable policies.

### 4.5 Participation

Users enter the relevant module and complete its activities.

The module owns its workflows and business rules while shared platform capabilities provide identity, permissions, notifications, search, media, and other approved services.

### 4.6 Ongoing Engagement

Users may return to:

- Continue learning.
- Review notifications.
- Communicate with other users.
- Manage content and activities.
- Track applications or projects.
- Manage purchases and sales.
- Review transactions.
- Update account preferences.

The platform should provide a consistent way to resume unfinished activities.

## 5. Primary User Journeys

### 5.1 Guest Journey

**Goal:** Understand the platform before creating an account.

Typical flow:

1. Open the platform.
2. View the public landing experience.
3. Explore available public modules and content.
4. Search public information where permitted.
5. View public profiles, listings, or opportunities.
6. Select an action requiring an account.
7. Continue through registration or authentication.

**Expected outcome:** The visitor understands the platform's value and can identify a relevant next step without being forced into registration for every public activity.

### 5.2 General User Journey

**Goal:** Connect with people and use the platform's everyday capabilities.

Typical flow:

1. Register or sign in.
2. Complete basic account setup.
3. Discover people, topics, and communities.
4. Follow or connect with relevant users.
5. Publish or interact with permitted content.
6. Communicate through supported messaging.
7. Receive and manage notifications.
8. Explore other relevant platform capabilities.

**Expected outcome:** The user can participate in social and everyday activities through the shared account and application experience.

### 5.3 Student and Learner Journey

**Goal:** Discover learning resources, practise, and track progress.

Typical flow:

1. Discover learning categories or educational content.
2. Open a course, lesson, or learning resource.
3. Review its description, requirements, and applicable terms.
4. Enrol or begin when permitted.
5. Access learning materials.
6. Complete lessons and learning activities.
7. Participate in quizzes or assessments.
8. Review results and explanations.
9. Track progress and achievements.
10. Discover related learning resources or opportunities.

**Expected outcome:** The learner can understand their learning progress and access relevant next steps.

Additional rules:

- Assessment results must follow the applicable assessment rules.
- Certificates or achievements must only be issued when their requirements are satisfied.
- Paid learning resources must disclose applicable prices and terms before purchase.
- Learning participation does not automatically create payable earnings.

### 5.4 Knowledge Contributor Journey

**Goal:** Share useful knowledge and participate in knowledge communities.

Typical flow:

1. Discover a relevant community, discussion, or knowledge area.
2. Read existing contributions.
3. Ask a question or prepare a contribution.
4. Submit content under the applicable rules.
5. Receive feedback or responses.
6. Update or manage the contribution where permitted.
7. Track relevant discussions and notifications.

**Expected outcome:** The contributor can participate in knowledge sharing while respecting moderation, ownership, and community policies.

### 5.5 Content Creator Journey

**Goal:** Create, publish, manage, and develop an audience for content.

Typical flow:

1. Access a module that supports content creation.
2. Review the module's publishing rules.
3. Create content in the relevant module.
4. Add required metadata and media.
5. Preview the content.
6. Submit, schedule, or publish according to module capabilities.
7. Manage published content.
8. Review available audience and performance information.
9. Participate in monetization programs only when eligible and supported.

**Expected outcome:** The creator can manage content within its owning module and access relevant audience or performance information.

**Important boundary:** Creator is a participation category, not a separate business module. Social owns social content, Learning owns learning content, Blog owns articles, and other modules own their respective content.

Monetization eligibility must be evaluated independently. Content publication or engagement metrics do not automatically create payable earnings.

### 5.6 Job Seeker Journey

**Goal:** Discover employment opportunities and manage job applications.

Typical flow:

1. Create or update a professional profile.
2. Add relevant experience, education, and skills.
3. Discover job opportunities.
4. Search and filter available vacancies.
5. Review employer information and job requirements.
6. Submit an application.
7. Track application status.
8. Receive relevant communication.
9. Participate in employer-defined recruitment stages.
10. Review the final application outcome.

**Expected outcome:** The job seeker can manage employment discovery and applications through one account.

The platform must not represent an application, interview, or paid recruitment service as a guarantee of employment.

### 5.7 Employer and Recruiter Journey

**Goal:** Publish employment opportunities and manage recruitment.

Typical flow:

1. Create or access an organization profile.
2. Complete applicable organization verification.
3. Configure authorized recruiter access.
4. Create a job listing.
5. Review job information and applicable publication terms.
6. Publish the vacancy.
7. Receive applications.
8. Review candidate information according to access permissions.
9. Manage recruitment stages.
10. Communicate with candidates.
11. Record the recruitment outcome.
12. Manage listing status and applicable service subscriptions or fees.

**Expected outcome:** Authorized organization members can manage recruitment activities with appropriate privacy and access controls.

### 5.8 Freelancer Journey

**Goal:** Present professional services and complete independent projects.

Typical flow:

1. Create or update a professional profile.
2. Add skills, experience, and portfolio information.
3. Create a service listing or discover project opportunities.
4. Review project requirements.
5. Submit a proposal or quotation.
6. Communicate with the client.
7. Agree on scope, deliverables, milestones, and commercial terms.
8. Enter the applicable contract workflow.
9. Complete and submit work.
10. Respond to permitted revision requests.
11. Obtain acceptance or follow the dispute process.
12. Receive eligible payment through the Finance workflow.
13. Manage work history and reputation.

**Expected outcome:** The freelancer can manage independent service work through a traceable contract and delivery workflow.

### 5.9 Client Journey

**Goal:** Find a suitable freelancer and complete a project.

Typical flow:

1. Discover freelancers or publish a project brief.
2. Review profiles, services, and portfolios.
3. Receive or review proposals.
4. Compare relevant experience and terms.
5. Select a freelancer.
6. Agree on scope and commercial conditions.
7. Confirm the contract.
8. Complete applicable payment steps.
9. Track milestones and delivery.
10. Review submitted work.
11. Accept deliverables or request permitted revisions.
12. Resolve disputes through the documented process when necessary.
13. Complete the transaction and provide a review where permitted.

**Expected outcome:** The client can manage project engagement, delivery, and financial obligations transparently.

### 5.10 Buyer Journey

**Goal:** Discover and purchase products or digital assets.

Typical flow:

1. Browse or search the marketplace.
2. Review product or asset information.
3. Review seller information and applicable terms.
4. Select an item.
5. Review price, fees, delivery, licensing, and refund conditions.
6. Confirm the order.
7. Complete payment through an approved provider.
8. Receive order confirmation.
9. Track delivery or access the purchased digital item.
10. Manage eligible returns, refunds, or support requests.
11. Review the transaction.

**Expected outcome:** The buyer can understand the purchase terms and track the transaction from confirmation to fulfilment.

### 5.11 Seller Journey

**Goal:** Publish products and manage marketplace sales.

Typical flow:

1. Create or access a seller account.
2. Complete applicable verification.
3. Configure store information.
4. Create product listings.
5. Add descriptions, pricing, media, and fulfilment information.
6. Submit listings for review where required.
7. Publish approved products.
8. Receive orders.
9. Manage fulfilment and customer communication.
10. Track order status.
11. Handle cancellations, returns, refunds, and disputes.
12. Review eligible settlements and financial records.

**Expected outcome:** The seller can manage marketplace operations while following listing, fulfilment, financial, and customer protection rules.

### 5.12 Educator and Publisher Journey

**Goal:** Publish educational or informational resources.

Typical flow:

1. Access the relevant publishing module.
2. Create an educator or publisher profile where required.
3. Prepare educational or informational content.
4. Review ownership, licensing, and publication requirements.
5. Submit or publish content.
6. Manage updates and audience interactions.
7. Review available performance information.
8. Manage paid resources or subscriptions where supported.
9. Review eligible financial records through the platform's Finance capabilities.

**Expected outcome:** Educators and publishers can distribute content through the relevant module without duplicating platform-wide identity or financial capabilities.

### 5.13 Organization Administrator Journey

**Goal:** Manage organization resources and authorized members.

Typical flow:

1. Create or access an organization.
2. Complete required verification.
3. Configure organization information.
4. Invite or manage members.
5. Assign authorized permissions.
6. Configure relevant organization services.
7. Manage organization-owned resources.
8. Review relevant activities and reports.
9. Handle membership and access changes.
10. Maintain organization records and compliance requirements.

**Expected outcome:** The organization administrator can manage authorized organization activities without receiving unrestricted access to unrelated platform resources.

### 5.14 Advertiser Journey

**Goal:** Create and manage approved advertising campaigns.

Typical flow:

1. Create or access an advertiser account.
2. Complete applicable verification.
3. Review advertising policies and available products.
4. Create a campaign.
5. Define audience, placement, schedule, and budget.
6. Review applicable pricing and campaign terms.
7. Submit the campaign for approval where required.
8. Activate the campaign after approval and payment conditions are satisfied.
9. Monitor delivery and performance.
10. Manage campaign changes or cancellation.
11. Review billing and campaign reports.

**Expected outcome:** Advertisers can manage campaigns with transparent commercial terms, controlled placements, and measurable reporting.

## 6. Cross-Module User Journeys

The platform should connect relevant activities across modules without merging their business ownership.

Examples:

### 6.1 Learning to Career

A learner completes relevant educational activities, builds a professional profile, and discovers employment opportunities related to their skills.

### 6.2 Social to Knowledge Sharing

A user discovers a discussion through the social experience and continues participating in the relevant forum or knowledge module.

### 6.3 Content Creation to Commerce

A creator publishes content in an appropriate module and may link to relevant products, services, or digital assets when permitted.

### 6.4 Learning to Freelancing

A learner develops skills, publishes a portfolio, and discovers freelance opportunities.

### 6.5 Professional Profile to Recruitment

A user maintains a professional profile and uses authorized profile information during job applications.

### 6.6 Digital Asset Creation to Licensing

A contributor creates a digital asset, publishes it in Stock Media, and manages eligible licensing transactions.

For every cross-module journey:

- The originating module remains the owner of its records.
- The receiving module must obtain information through approved interfaces.
- Access must be checked independently.
- User consent and privacy settings must be respected.
- Financial actions must be handled by Finance and Economy.

## 7. Shared Experience Requirements

The following capabilities should provide a consistent experience across the platform.

### 7.1 Navigation

- Provide a consistent application shell.
- Display only modules and actions available to the current user.
- Support responsive desktop and mobile navigation.
- Allow users to access relevant account and application settings.
- Avoid hardcoding a permanent list of business modules into the application shell.

### 7.2 Search and Discovery

- Provide relevant search experiences.
- Respect resource visibility and authorization.
- Support appropriate filters and sorting.
- Provide understandable empty and no-result states.
- Avoid exposing private records through search results.

### 7.3 Notifications

- Provide a unified notification experience.
- Allow users to manage notification preferences.
- Support relevant in-app and external notification channels.
- Avoid exposing sensitive information in notification previews.
- Handle failed delivery and retry behaviour according to platform standards.

### 7.4 Messaging

- Allow users to communicate where the relevant workflow permits it.
- Respect blocking, privacy, and communication permissions.
- Keep conversations connected to relevant business activities where appropriate.
- Avoid duplicating messaging infrastructure across modules.

### 7.5 Account and Profile Management

- Provide common account settings.
- Support relevant profile information without forcing unrelated fields.
- Allow privacy and visibility management.
- Provide appropriate security and session controls.
- Keep organization membership and personal identity distinct.

## 8. Transaction and Monetization Journeys

Any user journey involving payment, earning, subscription, commission, refund, or payout must follow the Business Model and Finance specifications.

The shared transaction journey should generally include:

1. Present the offer, product, service, or applicable commercial activity.
2. Display relevant terms, price, fees, and conditions.
3. Obtain user confirmation.
4. Create a traceable transaction request.
5. Verify payment or other required financial evidence.
6. Complete the relevant service, fulfilment, or contractual workflow.
7. Determine eligible financial outcomes.
8. Record authoritative financial transactions through Finance.
9. Process settlement or payout when applicable.
10. Provide transaction history and relevant notifications.

The platform must distinguish collected funds, pending amounts, participant payables, platform revenue, refunds, and settled amounts.

No user journey may promise guaranteed earnings, guaranteed employment, guaranteed sales, or guaranteed financial returns.

## 9. Exceptions and Recovery Journeys

Important journeys must define how users recover from failures.

Examples include:

- Registration or authentication failure.
- Lost access to an account.
- Verification failure or pending review.
- Restricted or suspended accounts.
- Unavailable or disabled modules.
- Failed content submission.
- Payment failure or duplicate payment notification.
- Cancelled orders or contracts.
- Failed delivery or incomplete work.
- Refund and dispute requests.
- Payout failure or returned settlement.
- Notification delivery failure.
- Data export or account closure requests.

The relevant module must define the exact state transitions, user communication, retry policy, support process, and audit requirements.

The platform must not silently discard user-submitted work or financial records when an operation fails.

## 10. Privacy, Trust, and User Control

User journeys must respect:

- Consent and applicable privacy requirements.
- Public, private, and restricted resource visibility.
- Blocking and reporting.
- Content moderation and appeals.
- Account security and session management.
- Organization access boundaries.
- Data correction, export, retention, and deletion policies.
- Financial and commercial record retention requirements.
- Age, verification, and eligibility restrictions where applicable.

Sensitive actions must provide clear feedback and must not expose another user's private information.

## 11. Journey Design and Acceptance Criteria

A journey should not be considered complete merely because a user can reach a page.

Each detailed journey specification should define:

1. Entry point and preconditions.
2. Actor and required permissions.
3. Main success path.
4. Alternative and failure paths.
5. Required user input and validation.
6. System responses and state changes.
7. Notifications and communication.
8. Data ownership and privacy requirements.
9. Financial consequences, where applicable.
10. Accessibility and responsive behaviour.
11. Audit and observability requirements.
12. Measurable acceptance criteria.

A journey is acceptable when:

- The user can complete the intended task.
- The system clearly communicates the current state.
- Authorization is enforced by the backend.
- Invalid or unauthorized actions are safely rejected.
- Failure and recovery paths are defined.
- Cross-module ownership is preserved.
- Financial outcomes are traceable.
- Relevant privacy and accessibility requirements are satisfied.

## 12. Open Decisions

The following items require further product or policy decisions:

- Which user journeys belong in the first release.
- Which activities guests can access without registration.
- Exact onboarding requirements and profile completion rules.
- Profile visibility and default privacy settings.
- Verification requirements by activity and region.
- Initial notification channels and preferences.
- Search and recommendation behaviour.
- Detailed page flows and navigation structure.
- Organization onboarding and membership approval.
- Payment, refund, dispute, and payout workflows.
- Accessibility and localization acceptance targets.
- Support, appeals, and account recovery procedures.

These decisions must be recorded in the relevant specifications before implementation.

## 13. Related Documents

- [Project Overview](01-Project-Overview.md)
- [Vision and Scope](02-vision-and-scope.md)
- [Requirements](03-requirements.md)
- [Business Model](04-business-model.md)
- [Master Index](../2-MASTER_INDEX.md)
- [Project Status](../3-PROJECT_STATUS.md)

---

**Working principle:** Design journeys around user goals, preserve module ownership, and make every important action understandable, authorized, and recoverable.
