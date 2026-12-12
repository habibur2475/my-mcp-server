# Messaging and Notifications Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 1.0  
**Document Type:** Platform Core Specification  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**File Path:** `PROJECT-KNOWLEDGE/03-PLATFORM-CORE/04-messaging-and-notifications.md`

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) · [Authentication and Users](01-authentication-and-users.md) · [Roles and Permissions](02-roles-and-permissions.md) · [Organization and Tenancy](03-organization-and-tenancy.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md) · [Caching and Queues](../08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md)

---

## 1. Purpose and Scope

This specification defines shared platform capabilities for notification creation, user notification preferences, notification inboxes, delivery orchestration, and communication-channel integration.

The platform serves individuals and organizations across multiple business modules. A user may need to receive relevant updates through an in-app inbox, email, mobile or browser push, SMS, or other approved channels. The design must provide a consistent, secure, auditable, and extensible way for authorized modules and platform services to request notifications without coupling every module to individual delivery providers.

This specification covers:

- Notification events, requests, and lifecycle.
- In-app notification inbox and read state.
- User and organization notification preferences.
- Channel selection, templates, localization, and delivery orchestration.
- Provider integration boundaries and delivery outcomes.
- Retry, idempotency, queue processing, and failure handling.
- Security, authorization, privacy, abuse prevention, and audit.
- Integration contracts for business modules and identity/security events.

It does not define a complete direct-message or group-conversation business domain, final database schema, exact API endpoints, a mandatory delivery vendor, commercial communication pricing, or jurisdiction-specific legal conclusions. Those belong to the owning specifications and approved implementation decisions.

The requirements below describe the target design. They are not evidence that the capability has been implemented, tested, or deployed.

## 2. Core Architectural Decision and Boundaries

### 2.1 Shared Platform Capability

Messaging and Notifications is a shared Platform Core capability. It provides reusable notification and delivery infrastructure to the Application Shell, platform services, and independently governed business modules.

The capability must not become a general-purpose owner of unrelated module business rules.

### 2.2 Notifications Are Not Direct Conversations

A **notification** informs a recipient that an event, status change, request, or action may require attention. Examples include a new connection request, course update, job application status, order update, or account-security alert.

A **conversation message** is user-authored or system-authored content exchanged within a conversation between participants. Direct and group conversations have their own membership, message history, moderation, attachment, blocking, and retention rules.

These concepts must remain distinct:

- The notification capability may alert a user that a new conversation message exists.
- It must not become the authoritative store for conversation content or conversation membership.
- A notification preview must not bypass the privacy and authorization rules of the owning conversation.
- Marking a notification as read must not automatically mark the underlying conversation message as read unless the owning conversation domain explicitly defines that integration.
- Deleting or muting a notification must not delete or mute the underlying conversation.

The user-facing direct and group conversation domain remains owned by the Social module or a separately justified Message module. The decision to extract a separate Message module is governed by Module Boundaries and the relevant business-module specification. This document defines shared notification and delivery contracts, not that extraction decision.

### 2.3 Channel Adapters Are Not Business Owners

Email, SMS, push, and in-app delivery are channels. A channel adapter transports an approved notification; it does not decide whether the underlying business event is valid, whether a user is eligible, or whether a transaction has succeeded.

The originating domain remains authoritative for its business state. Notification delivery must never be treated as proof that the underlying action or transaction completed.

## 3. Design Goals

The system must:

1. Provide one consistent notification experience across the unified platform.
2. Support multiple independently managed business modules without hardcoded module lists.
3. Separate notification intent, notification records, and channel delivery attempts.
4. Respect user preferences while preserving mandatory security and service communications.
5. Prevent unauthorized disclosure across users, organizations, and tenants.
6. Support localization, accessibility, and responsive in-app experiences.
7. Handle duplicate events, retries, provider failures, and delayed delivery safely.
8. Allow delivery providers to be changed without rewriting business modules.
9. Preserve traceability for security-sensitive and operationally important notifications.
10. Start with a simple implementation compatible with the modular monolith architecture.

## 4. Non-Goals

This specification does not:

- Define direct-message conversation membership, message history, typing indicators, or conversation moderation.
- Guarantee real-time or instantaneous delivery across every channel.
- Guarantee that an email, SMS, or push notification was viewed by a human.
- Define marketing campaign management, advertising placements, or bulk promotional messaging.
- Define authentication OTP or account-verification workflows; those remain with Authentication and Users and the relevant security controls.
- Define financial transaction truth, order state, job state, or other source-domain business state.
- Require a particular queue, event broker, WebSocket technology, push provider, email provider, or SMS provider.
- Require every notification to be delivered through every available channel.

## 5. Core Concepts and Terminology

| Term | Meaning | Owner |
|---|---|---|
| Notification intent | A validated request to inform one or more eligible recipients | Originating module or platform service |
| Notification | A recipient-specific, user-visible record of an event or update | Messaging and Notifications |
| Notification template | A versioned presentation definition for a notification type and locale | Messaging and Notifications, with approved content ownership |
| Channel | A delivery method such as in-app, email, SMS, or push | Messaging and Notifications |
| Delivery attempt | One attempt to hand a notification to a channel provider or transport | Messaging and Notifications |
| Provider | An external or internal system that transports a notification | Provider adapter |
| Preference | A user's permitted choice about notification categories and channels | Messaging and Notifications |
| Subscription | A user's or service's configured interest in a supported event category | Owning preference or module contract |
| Recipient | The identity or explicitly authorized destination that may receive a notification | Originating domain and identity |
| Delivery receipt | A provider or transport response about an attempted delivery | Channel adapter |
| Conversation message | Content exchanged within a conversation | Social or the separately approved Message module |

A delivery receipt is not equivalent to proof of reading, comprehension, or successful completion of the originating business action.

## 6. Notification Categories and Priority

Notification categories must be registered and owned by the originating module or platform capability. The platform must not rely on a fixed hardcoded list of business modules.

A category definition should identify:

- A stable category key and owning module or platform service.
- A human-readable label and description.
- The event or notification types included.
- Allowed channels and default preference behaviour.
- Whether the category is optional, operational, or security-critical.
- Applicable privacy classification and retention policy.
- Whether user-level or organization-level preferences may apply.
- The template or presentation contract.
- Any required rate, frequency, or deduplication policy.

Priority should express urgency, not authorization. A high-priority notification does not gain permission to expose additional data or bypass tenant boundaries.

The initial priority vocabulary may distinguish informational, normal, important, and urgent notifications. Exact user-interface treatment and operational service levels remain open until validated.

## 7. Notification Lifecycle

A notification may move through a lifecycle such as:

1. Requested — an authorized source submits a notification intent.
2. Validated — schema, recipient, category, policy, and context checks pass.
3. Accepted — the system records the notification intent for processing.
4. Created — a recipient-specific in-app notification record is persisted, where applicable.
5. Queued — eligible channel delivery work is scheduled.
6. Attempted — a channel adapter attempts delivery.
7. Accepted by provider — the provider acknowledges the request.
8. Delivered — a provider reports a delivery outcome where that channel supports reliable reporting.
9. Failed or suppressed — delivery is permanently rejected, temporarily failed beyond policy, or not attempted because of policy.
10. Read or acted upon — the user interacts with the in-app notification or an explicitly tracked action.

Not every channel supports every state. The system must preserve the distinction between accepted, provider-accepted, delivered, read, and acted upon. It must not invent a delivery or read receipt when the provider does not supply one.

A notification may be read while an email attempt remains pending, or an email may be accepted while the in-app record is unread. Channel outcomes and inbox state must not be collapsed into one ambiguous status.

## 8. In-App Notification Inbox

The platform should provide a unified in-app notification inbox with:

- Recipient-specific notification records.
- Read and unread state.
- Creation time and relevant event time where distinct.
- Category and priority.
- Safe title, summary, and optional action reference.
- Pagination or cursor-based retrieval.
- Filtering by supported category and read state.
- Individual and supported bulk read-state updates.
- User-controlled dismissal or archival where policy permits.
- A safe navigation target that is re-authorized when opened.

The inbox must not expose private resource details merely because a notification was generated. Before rendering sensitive previews or opening a target resource, the application must recheck current authorization and resource visibility.

A notification action reference must be treated as an untrusted navigation hint, not as a grant of access. The destination module must enforce its own authorization.

The system must define whether dismissed records remain recoverable and how long inbox records are retained. These policies are open decisions until the Privacy and Data Lifecycle specification establishes approved rules.

## 9. Notification Preferences

Users should be able to manage preferences at the supported levels:

- Global optional-notification settings.
- Category-level preferences.
- Channel-level preferences.
- Optional frequency or digest preferences where supported.
- Quiet hours and time-zone-aware scheduling where appropriate.
- Organization-specific preferences only where the organization is authorized to manage that category and the user is informed.

Preference evaluation must follow a documented precedence model. A more specific preference may refine a general preference only where policy permits. Organization administrators must not silently override a user's personal preferences for optional communications.

Preferences cannot override mandatory security controls, legally required service notices, or other communications that an approved policy classifies as non-optional. The system must minimize such mandatory categories and explain them clearly to users.

A user opting out of a channel must not automatically lose access to the underlying in-app notification or business record.

Preference changes must be validated, auditable where appropriate, and applied to future delivery decisions. They must not silently rewrite historical delivery records.

## 10. Channel Support and Selection

The architecture may support the following channel types through adapters:

| Channel | Intended use | Important limitation |
|---|---|---|
| In-app | Unified inbox and application-level alerts | Requires an authenticated application context |
| Email | Account, workflow, and selected service communications | Provider acceptance does not prove inbox placement or reading |
| Mobile push | Timely alerts to registered application devices | Device tokens expire or become invalid; display may be controlled by device settings |
| Browser push | Alerts to supported browser subscriptions | Permission and browser support are user-controlled |
| SMS | Carefully selected time-sensitive or recovery-related communications | Cost, privacy, delivery uncertainty, and regional support must be considered |
| Future approved channels | Additional transports introduced through reviewed adapters | Must satisfy the same security, privacy, and preference contracts |

Channel availability is a product and operational decision. The system must not assume that every user has every channel or that a channel is available in every region.

Channel selection should consider:

- Notification category and policy.
- User preferences and consent where applicable.
- Verified or eligible destination status where required.
- Channel availability and provider health.
- Quiet hours and scheduled delivery policy.
- Duplicate suppression and frequency limits.
- Privacy classification and content sensitivity.
- User account and organization lifecycle restrictions.

The system must not send sensitive details through a channel whose confidentiality and destination verification are insufficient for that content.

## 11. Templates, Localization, and Accessibility

Notification templates must be versioned, validated, and associated with a registered notification type.

Templates should support:

- Locale-aware title and body content.
- Safe variable substitution with strict type and length validation.
- Plain-text and supported rich presentation variants.
- Accessible labels and meaningful action text.
- Channel-specific length and formatting constraints.
- A fallback locale defined by product policy.
- Preview and approval workflows for sensitive or high-volume templates.

Do not allow arbitrary HTML, script, executable markup, or untrusted template expressions from ordinary module input.

User-generated content inserted into a notification must be treated as untrusted text and safely encoded for the destination channel. Avoid embedding private message content, personal data, financial details, or sensitive identifiers unless the recipient, channel, and policy explicitly permit it.

Templates must not misrepresent business state. For example, a notification may say an order update is available, but it must not claim payment succeeded unless the authoritative commerce and finance domains confirm that state.

## 12. Integration with Business Modules and Platform Services

Any registered module may request supported notifications through a documented application interface or validated domain event.

The originating module must:

- Decide that the underlying business event is valid.
- Determine eligible recipients using its authoritative domain data.
- Supply only the minimum information needed for notification generation.
- Identify its registered event and notification type.
- Enforce its own business rules before publishing the intent.
- Provide a safe resource reference rather than relying on a client-supplied destination.
- Avoid sending secrets or unnecessary personal data in event payloads.

Messaging and Notifications must:

- Validate the source module and event contract.
- Validate recipient identifiers and relevant tenant or organization context.
- Resolve category policy, template, and preferences.
- Apply deduplication, rate, and abuse controls.
- Create notification records and channel work as permitted.
- Record processing and delivery outcomes.
- Avoid changing the originating module's business state.

A module must not write directly to another module's private notification or delivery tables. Shared access must use the documented capability boundary.

## 13. Identity, Organization, and Tenant Context

Notifications are associated with platform identities, but the content may concern a personal, organization, team, or tenant-owned resource.

The system must:

- Use the stable platform identity as the recipient reference.
- Resolve organization and tenant context from trusted server-side records.
- Never trust a client-supplied tenant, organization, membership, or recipient identifier as proof of access.
- Preserve the source resource's ownership and visibility rules.
- Avoid disclosing one tenant's activity to another tenant.
- Validate that an organization is permitted to initiate the notification category and target recipient.
- Recheck membership and resource access when a recipient follows a notification link.
- Apply account restrictions and membership lifecycle rules to notification actions.

An identity may participate in multiple organizations or tenants. A notification created in one context must not be exposed in another context merely because the same identity belongs to both.

Tenant context must be explicit in processing and audit context where relevant, but a tenant identifier alone must never be treated as authorization.

## 14. Authorization and Administrative Controls

All protected operations must use the Roles and Permissions system and enforce authorization on the backend.

The permission catalog should support appropriately scoped actions for capabilities such as:

- Viewing a recipient's own notifications.
- Updating one's own notification preferences.
- Marking or dismissing one's own notifications.
- Managing approved notification categories and templates.
- Operating delivery infrastructure.
- Reviewing delivery failures and operational metrics.
- Managing organization-specific notification settings where explicitly supported.

These are capability examples, not final permission keys.

Requirements:

- A user may access only their own inbox and preferences unless an explicitly authorized administrative or organizational workflow applies.
- Organization administrators must not gain access to private personal notification content merely through organization membership.
- Support and operations personnel must receive least-privilege access with auditable reasons and appropriate privacy safeguards.
- Administrative delivery retries must not change the original recipient or bypass consent, preference, or tenant checks.
- A service identity must have only the permissions required for its notification workload.
- Bulk operations must authorize each affected recipient or use a formally validated scope.
- Frontend visibility is never a substitute for server-side authorization.

## 15. Security, Privacy, and Sensitive Content

The system must apply data minimization and privacy by design.

Required controls include:

- Do not include passwords, authentication tokens, recovery secrets, API keys, or session credentials in notifications.
- Avoid sensitive information in email subjects, push previews, SMS bodies, logs, and analytics.
- Use safe, short previews that reveal no more than the recipient's channel and privacy settings permit.
- Validate and encode all user-controlled content.
- Protect provider credentials and delivery configuration using approved secret-management practices.
- Restrict access to recipient addresses, device tokens, provider responses, and delivery logs.
- Prevent insecure direct object references in inbox, action, and preference APIs.
- Apply tenant isolation to records, queries, background jobs, exports, and operational tooling.
- Prevent notification content from becoming an open redirect or executable link.
- Define safe link expiry and reauthorization behaviour where signed or one-time links are required.
- Avoid logging full message bodies or sensitive recipient details unless strictly necessary and approved.
- Protect notification records and audit events against unauthorized modification.

Security-sensitive notifications must not reveal whether a guessed email address, phone number, account, or recovery destination belongs to a user when that disclosure would create an account-enumeration risk.

## 16. Abuse Prevention and User Safety

Notification delivery can be abused for spam, harassment, phishing, social engineering, and denial-of-service. Controls must include:

- Per-identity, per-category, per-destination, and source-level rate limits where appropriate.
- Limits on recipient fan-out and bulk notification requests.
- Duplicate and repeated-event suppression.
- Abuse detection for unusual delivery volume or repeated failures.
- Block, mute, and communication-restriction integration with the owning social or messaging domain.
- Reporting and escalation paths for abusive notifications.
- Protection against unauthorized notification requests and forged source events.
- Safe handling of untrusted links and user-generated text.
- Operational controls to pause a faulty category, template, module source, or provider.
- Auditable exceptions for emergency or mandatory service communications.

A block or mute relationship must be evaluated by the domain that owns that relationship. The notification system must consume a trusted policy result or supported interface; it must not create a separate, conflicting block list.

Rate limits and thresholds must be configurable and evidence-based. Exact numeric limits remain open until traffic patterns and abuse testing are available.

## 17. Delivery Reliability, Retries, and Idempotency

The system must assume that asynchronous events and provider requests can be duplicated, delayed, reordered, or lost.

Requirements:

- Use stable event and notification identifiers for deduplication.
- Make notification creation idempotent for a defined source event, recipient, notification type, and business context.
- Persist accepted work before acknowledging it to the originating transaction where the architecture requires reliable delivery.
- Use a transactional outbox or an equivalently reliable integration pattern when notification intent must remain consistent with a committed business change.
- Process delivery attempts asynchronously when appropriate.
- Use bounded retries with backoff and jitter for transient failures.
- Do not retry permanent errors indefinitely.
- Distinguish provider throttling, temporary unavailability, invalid destinations, rejected content, and permanent failure.
- Support dead-letter or equivalent operational review for repeatedly failing work.
- Ensure replay and manual retry preserve original idempotency and authorization rules.
- Prevent duplicate sends where a provider request may have succeeded but the response was lost; use provider idempotency support where available or apply a documented reconciliation strategy.

Exactly-once delivery across external providers must not be promised. The design should provide durable intent, idempotent processing, and observable delivery outcomes while acknowledging provider-specific limits.

## 18. Real-Time Updates and Device Management

The in-app inbox may use polling, server-sent events, WebSockets, or another approved transport to update the user interface.

Real-time transport is an optimization, not the authoritative record. The inbox must remain recoverable from persisted state after reconnect, missed events, or device changes.

If WebSockets or other persistent connections are used:

- Authenticate the connection.
- Authorize each subscription and protected event.
- Revalidate relevant access after account, membership, or permission changes.
- Avoid broadcasting private events to broad tenant or organization channels.
- Prevent client-controlled channel names from determining access.
- Apply connection and message rate limits.
- Support revocation and reconnect behaviour.

Push device registrations must be associated with an authenticated identity and validated platform context. Users must be able to remove or replace registered devices. Invalid or expired device tokens must be disabled or removed according to provider feedback and approved retention policy.

## 19. Audit, Monitoring, and Operational Visibility

Record the minimum operational evidence needed to investigate notification behaviour and protect users.

Depending on category and risk, records may include:

- Source module and event identifier.
- Notification and delivery-attempt identifiers.
- Recipient identity reference.
- Tenant or organization context where relevant.
- Category, template version, and selected channel.
- Processing timestamps and outcome codes.
- Provider reference and normalized error classification.
- Preference or policy suppression reason.
- Administrative retry, cancellation, or configuration change actor.

Avoid recording complete notification bodies or unnecessary personal data in operational logs.

Operational monitoring should cover:

- Accepted notification volume.
- Processing and queue delay.
- Delivery attempts and outcome rates by channel and category.
- Retry and dead-letter volume.
- Provider availability and throttling.
- Invalid destination and device-token rates.
- Suppression and deduplication rates.
- Unexpected volume spikes and abuse signals.

Monitoring data must not be used to infer a user read a notification when no reliable read signal exists.

## 20. Data Ownership and Logical Data Requirements

The final database schema belongs in Database Architecture. The logical design must support the required concepts without prescribing a premature physical schema:

- Registered notification categories and source ownership.
- Notification type and template version.
- Recipient-specific notification record.
- In-app read, dismissal, or archival state where supported.
- User notification preferences.
- Channel destination references and verified status where applicable.
- Device registration references and lifecycle.
- Delivery work and attempt history.
- Provider outcome and normalized failure reason.
- Idempotency and source-event references.
- Audit and operational correlation metadata.

Integrity requirements:

- Stable internal identifiers.
- Explicit recipient ownership.
- Valid category and template references.
- Safe uniqueness constraints for idempotency.
- Valid lifecycle transitions.
- Tenant-safe query and indexing strategy.
- No direct foreign-key dependency on another module's private tables where module boundaries prohibit it.
- Appropriate separation between user-facing notification records and sensitive provider/delivery metadata.

Do not store provider secrets in notification records. Do not duplicate authoritative business records merely to render a notification.

## 21. Retention, Export, and Deletion

Notification content, preferences, delivery metadata, provider responses, device registrations, and audit records may have different retention requirements.

The platform must define separate retention and deletion rules for these data classes through the Privacy and Data Lifecycle specification and applicable approved policies.

Requirements:

- Do not assume all notification records have the same retention period.
- Support user rights and account lifecycle actions where applicable.
- Preserve only records that have a documented operational, security, legal, or dispute-handling basis.
- Avoid retaining full content when a minimal event reference and outcome are sufficient.
- Remove or invalidate obsolete device registrations and destinations under approved rules.
- Ensure deletion or anonymization does not break required audit integrity or erase records that must lawfully be preserved.
- Do not silently transfer one user's notification history to another identity.

Exact retention periods, export format, deletion exceptions, and jurisdiction-specific requirements remain open.

## 22. Failure Handling and Service Degradation

Failure of a non-critical notification channel must not automatically fail the originating business transaction.

The system must distinguish:

- Failure to validate or accept a notification request.
- Failure to persist required notification intent.
- Temporary queue or worker unavailability.
- Provider outage or throttling.
- Invalid or unavailable recipient destination.
- Template or localization failure.
- Authorization or policy suppression.
- Permanent delivery rejection.

Where a notification is essential to a security or business workflow, the owning domain must define the required fallback and whether the workflow may proceed. Notification delivery itself must not become an implicit authorization or transaction dependency.

When a provider is unavailable, the system should preserve eligible work within approved retry and expiry policies, prevent unbounded backlogs, and expose operational status. If a category is disabled during an incident, the system must retain enough evidence to determine what was suppressed or deferred.

## 23. Performance and Scalability

The capability must support growth in users, modules, notification categories, and delivery volume without assuming a fixed module count or a particular infrastructure product.

Design requirements:

- Paginate inbox retrieval and avoid unbounded recipient queries.
- Process high-volume fan-out asynchronously and in controlled batches.
- Apply backpressure and bounded concurrency to provider adapters.
- Isolate provider-specific failures where practical.
- Avoid synchronous fan-out to large recipient sets inside user-facing business transactions.
- Use indexes and data partitioning only when measured workload and data lifecycle justify them.
- Keep the initial implementation compatible with the modular monolith.
- Introduce dedicated workers, brokers, caches, or service extraction only when measured requirements justify their operational cost.

The platform's long-term concurrency objective does not establish a notification throughput guarantee. Capacity must be modelled and load-tested with realistic recipient fan-out, channel mix, retries, and provider limits.

## 24. Testing and Verification Requirements

Testing must include:

### Functional
- Create and retrieve recipient-specific in-app notifications.
- Read, dismiss, filter, and paginate inbox records.
- Apply global, category, and channel preferences.
- Render templates with valid and invalid variables.
- Resolve locale and fallback behaviour.
- Process supported channel outcomes and lifecycle transitions.

### Security and Privacy
- Prevent cross-user and cross-tenant inbox access.
- Prevent organization administrators from reading private personal notifications without explicit authority.
- Prevent client-supplied tenant or recipient identifiers from granting access.
- Prevent secrets and sensitive content from appearing in channels, logs, or provider payloads.
- Verify authorization for actions and destination resources.
- Validate device registration ownership and revocation.
- Test rate limits, recipient fan-out limits, and abuse controls.

### Reliability
- Handle duplicate events and repeated requests idempotently.
- Recover from worker crashes and provider timeouts.
- Apply bounded retry and backoff behaviour.
- Handle permanent failures without infinite retries.
- Reconcile ambiguous provider outcomes safely.
- Verify outbox consistency where used.
- Confirm that notification failure does not corrupt the originating business transaction.

### Integration
- Integrate account-security notifications from Authentication and Users.
- Integrate module events through validated contracts.
- Verify that Social/Message conversation content remains owned by its conversation domain.
- Verify organization and tenant context handling.
- Verify permission changes and account restrictions affect subsequent operations.
- Verify real-time updates do not bypass persisted inbox authorization.

## 25. Acceptance Criteria

The specification is ready for implementation planning when:

- [ ] Notification and conversation-message ownership are explicitly separated.
- [ ] A module can request a notification without accessing shared private tables.
- [ ] Every notification type has a registered owner, category, policy, and template contract.
- [ ] Recipient identity and tenant context are validated server-side.
- [ ] Users can access only authorized inbox records and preferences.
- [ ] Optional preferences are respected and mandatory categories are narrowly defined.
- [ ] Channel attempts and outcomes are represented without claiming unsupported delivery certainty.
- [ ] Duplicate requests and event replay do not create uncontrolled duplicate notifications.
- [ ] Provider failures do not silently corrupt originating business operations.
- [ ] Sensitive data is minimized across templates, channels, logs, and analytics.
- [ ] Administrative operations are permission-controlled and auditable.
- [ ] Retention and deletion rules are aligned with approved privacy policy.
- [ ] Tests cover authorization, tenant isolation, reliability, abuse, and module integration.
- [ ] The initial design does not require premature distributed infrastructure.

## 26. Open Decisions

The following decisions require review and must not be silently assumed:

| ID | Decision | Current status |
|---|---|---|
| MSG-01 | Which channels are required for the initial launch? | Open |
| MSG-02 | Which email, SMS, mobile push, and browser push providers, if any, will be used? | Open |
| MSG-03 | What is the initial notification category taxonomy and priority vocabulary? | Open |
| MSG-04 | Which notification categories are mandatory and which are user-configurable? | Open |
| MSG-05 | What are the default preference settings and precedence rules? | Open |
| MSG-06 | What are the inbox, delivery-attempt, device-token, and audit retention periods? | Open |
| MSG-07 | What is the approved fallback locale and localization ownership model? | Open |
| MSG-08 | Which notification types may include previews, deep links, or action buttons? | Open |
| MSG-09 | What delivery and processing objectives are required for each category and channel? | Open |
| MSG-10 | What are the initial rate limits, fan-out limits, and retry policies? | Open |
| MSG-11 | Which real-time transport, if any, is justified for the initial release? | Open |
| MSG-12 | What is the approved model for organization-managed notification settings? | Open |
| MSG-13 | What user consent and destination-verification requirements apply to each channel and launch market? | Open |
| MSG-14 | Which events require a transactional outbox and which may use best-effort delivery? | Open |
| MSG-15 | Which conversation events may create notifications, and what content may safely appear in previews? | Open |
| MSG-16 | What operational roles may inspect delivery metadata, and under what audit conditions? | Open |

## 27. Implementation Guidance

Implement this capability incrementally:

1. Define stable notification and category contracts.
2. Implement recipient authorization, in-app inbox records, and user preferences.
3. Integrate a minimal set of validated source events.
4. Add one approved delivery channel through a provider adapter.
5. Implement durable asynchronous processing, idempotency, retry, and operational visibility.
6. Add further channels only when product requirements and operating capacity justify them.
7. Validate tenant isolation, privacy, abuse controls, and failure behaviour before enabling broad delivery.

Keep the notification domain modular and independently testable inside the modular monolith. Do not create a separate microservice, message broker, or provider abstraction framework beyond what the actual initial requirements need.

## 28. Related Specifications

- [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md)
- [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md)
- [Authentication and Users](01-authentication-and-users.md)
- [Roles and Permissions](02-roles-and-permissions.md)
- [Organization and Tenancy](03-organization-and-tenancy.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)
- [Caching and Queues](../08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md)
- [Message](../04-BUSINESS-MODULES/07-message.md) — owns user-facing direct and group conversations when/where that business domain is implemented.
- [Privacy and Data Lifecycle](../07-SECURITY-AND-ADMIN/02-privacy-and-compliance.md) — pending.
- [Event Architecture](../05-DATA-AND-API/06-event-driven-architecture.md) — pending.
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md) — pending.
- [API Architecture](../05-DATA-AND-API/05-api-standards-and-contracts.md) — pending.

---

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Implementation Status:** Not Started
