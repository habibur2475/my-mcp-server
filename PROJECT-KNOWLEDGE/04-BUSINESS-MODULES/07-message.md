# Messaging System Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 1.0  
**Document Type:** Business Module Specification  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**File Path:** `PROJECT-KNOWLEDGE/04-BUSINESS-MODULES/07-message.md`

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Module Boundaries](../02-PROJECT-ARCHITECTURE/08-module-boundaries.md) · [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) · [Authentication and Users](../03-PLATFORM-CORE/01-authentication-and-users.md) · [Roles and Permissions](../03-PLATFORM-CORE/02-roles-and-permissions.md) · [Organization and Tenancy](../03-PLATFORM-CORE/03-organization-and-tenancy.md) · [Notification System](../03-PLATFORM-CORE/04-notification-system.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)

---

## 1. Purpose and Scope

This specification defines the user-facing messaging domain: direct and group conversations, participant membership, message creation and history, delivery state, read state, attachments, conversation controls, blocking, reporting, and moderation integration.

Messaging connects users across the unified ecosystem. It may initially be implemented as a bounded domain within the Social module. It must retain clear ownership and internal interfaces so it can be extracted into an independently deployed module or service later if measured product, workload, or operational needs justify that change.

This specification defines product and domain requirements. It does not prove that messaging has been implemented, tested, or deployed.

## 2. Architectural Ownership and Boundaries

### 2.1 Domain Ownership

The Messaging domain owns:
- Conversation creation and lifecycle.
- Participant membership and conversation-level roles.
- Message content and message history.
- Message ordering and message lifecycle.
- Conversation-level delivery and read state.
- Conversation settings, mute state, and user-specific inbox state.
- Messaging-specific abuse controls and moderation workflows.
- Messaging APIs, events, permissions, migrations, and tests.

The domain must be owned by one bounded context even if its initial code is located inside Social. Physical folder or service placement must not blur logical data ownership.

### 2.2 Relationship to Social

The Project Overview permits Messaging to begin within the Social domain. The initial implementation may therefore share the Social module's deployment unit, provided:
- Messaging has explicit internal boundaries and owned data.
- Social feed, posts, reactions, and connections do not directly manipulate private messaging records.
- Messaging exposes documented application interfaces and events.
- The initial deployment choice does not create a dependency on extracting a microservice immediately.

Whether Messaging should be a separately registered business module at launch remains an open product and architecture decision.

### 2.3 Relationship to Notification System

Messaging and Notification System are separate domains.

- Messaging is authoritative for conversations, messages, participants, and message read state.
- Notification System is authoritative for notification inbox records, preferences, channel selection, and delivery attempts.
- Messaging may publish an approved event requesting a new-message notification.
- Notification System may create an alert that a new message exists, subject to recipient preferences and privacy rules.
- A notification preview must not expose message content unless the recipient is still authorized to view that conversation and the preview policy permits it.
- Marking a notification read must not automatically mark a conversation message read.
- Disabling or failing a notification channel must not prevent an otherwise valid message from being persisted.

Neither domain may write directly to the other's private tables.

### 2.4 Other Domain Boundaries

- Authentication and Users owns identity, credentials, account recovery, and account lifecycle.
- Roles and Permissions owns permission definitions and authorization evaluation.
- Organization and Tenancy owns organization membership and trusted tenant context.
- Media and Storage owns binary object storage, scanning, transformations, and media delivery contracts.
- Moderation and Trust owns platform-wide moderation policy and appeal governance; Messaging supplies conversation-specific context and enforcement hooks.
- Finance owns payments, ledger entries, refunds, and payouts. Messaging does not create financial balances or earnings.

## 3. Goals

The system must:
1. Support private one-to-one and group conversations.
2. Persist messages reliably and provide authorized conversation history.
3. Preserve clear participant, membership, and resource-visibility rules.
4. Support text-first messaging with optional approved attachments.
5. Provide understandable sent, delivered, and read states without overstating transport guarantees.
6. Support blocking, reporting, muting, leaving, and other user controls.
7. Integrate with Notification System without coupling message persistence to external delivery providers.
8. Protect private content across users, organizations, tenants, devices, logs, and administrative tools.
9. Work within the modular monolith before any justified service extraction.
10. Provide auditable, testable contracts and safe failure behaviour.

## 4. Non-Goals

This specification does not define:
- Public social posts, comments, feed ranking, or group/community discussion threads.
- Forum threads, job applications, freelance project workspaces, or customer-support ticketing.
- Marketing campaigns, bulk promotional messaging, email newsletters, or SMS campaigns.
- Voice/video calling, live streaming, or screen sharing.
- A specific real-time transport, database schema, queue, vendor, or hosting provider.
- A universal end-to-end encryption guarantee before the required threat model and product trade-offs are approved.
- Authentication OTP delivery or account-verification messages.
- Notification System inboxes, channel preferences, or provider delivery lifecycle.

These capabilities may integrate with Messaging through separately approved contracts, but they do not become Messaging responsibilities by default.

## 5. Actors and Access

Potential actors include:
- Conversation participant.
- Group creator or owner.
- Group administrator or moderator.
- Platform support or safety operator acting under a narrowly authorized, audited workflow.
- System process operating under a scoped service identity.

Access must be evaluated server-side for every conversation and message operation. A conversation identifier, message identifier, client-supplied participant list, deep link, or cached UI state is not proof of access.

The system must distinguish authenticated identity, conversation membership, conversation-level role, resource ownership, platform or organization administration authority, and temporary support or moderation access.

Organization administrators must not automatically receive access to private employee or member conversations. Tenant context must be established from trusted server-side state, not accepted as authoritative from a client request.

## 6. Conversation Types and Lifecycle

### 6.1 Supported Initial Types

The initial domain may support:
- **Direct conversation:** a private conversation between two participants.
- **Group conversation:** a private conversation with multiple participants and explicit membership.

Additional types such as organization channels, public rooms, broadcast channels, or support conversations require separate product decisions and must not be inferred from direct/group support.

### 6.2 Conversation Lifecycle

A conversation may have states such as Active, archived for an individual participant, muted for an individual participant, closed or restricted by an authorized policy, and deleted or tombstoned according to approved lifecycle rules.

User-specific archive and mute states must not change the state for other participants. A participant leaving a group must not silently erase the conversation history for remaining participants.

### 6.3 Direct Conversation Uniqueness

If the product chooses one canonical direct conversation per participant pair, the backend must enforce that rule safely and consistently. If multiple direct conversations are allowed, the user experience and duplicate-handling policy must be explicit. This remains an open decision.

## 7. Group Membership and Roles

Group membership must be explicit and auditable.

The domain should support, where required, group owner, group administrator, member, and invited or pending member states.

The group policy must define who can invite or remove participants; approve join requests, if supported; change group name, image, or description; change membership or message permissions; promote or demote administrators; and leave, close, or transfer ownership of a group.

A participant must not grant another person broader access than the participant is authorized to grant. Membership changes must be validated server-side and recorded with actor, target, timestamp, and outcome where audit is required.

Removing a participant revokes future access according to the approved history-visibility policy. It must not be treated as proof that previously delivered copies, screenshots, exports, or device caches can be recalled.

## 8. Message Content and Types

The initial implementation should prioritize text messages. Additional content types may be enabled only when their validation, moderation, storage, rendering, and retention requirements are defined.

Potential message types include text, attachment reference, image or video reference, and system-generated conversation events such as a participant joining or leaving.

The backend must validate message type, size, encoding, structured payload, and referenced resources. Clients must not be trusted to declare a message safe, owned, scanned, or authorized.

System-generated events must be distinguishable from user-authored content and must identify the trusted source category. A client must not impersonate a system event or another participant.

## 9. Message Lifecycle and Ordering

A message lifecycle may include:
1. Submitted by an authenticated participant.
2. Validated against membership, policy, content limits, and idempotency.
3. Persisted as the authoritative message record.
4. Accepted for recipient delivery.
5. Delivered to an authorized recipient device or active session where delivery acknowledgement is supported.
6. Read or viewed where the product provides a reliable user-level signal.
7. Edited, deleted, or tombstoned under the applicable policy.

The exact status vocabulary must distinguish server acceptance, device/session delivery, and read acknowledgement. A message must not be marked delivered or read merely because it was accepted by an API or queued for processing.

The domain must define deterministic ordering within a conversation. Client timestamps are untrusted and must not determine authoritative ordering. Concurrent sends, retries, reconnects, and multi-device activity must not silently reorder persisted history.

## 10. Sending, Idempotency, and Delivery

Message submission must authenticate the sender, resolve current conversation membership and restrictions, validate the payload and attachment references, enforce rate/size/abuse limits, apply idempotency for safe client retries, persist the message before acknowledging successful acceptance, and publish downstream events only after the message is durably committed.

A duplicate request using the same valid idempotency key and sender context must not create duplicate messages. Idempotency keys must be scoped and retained according to an approved policy.

Delivery to recipient devices may be asynchronous. Offline recipients must be able to retrieve authorized persisted history after reconnect, subject to retention and account policy.

The system must not promise exactly-once delivery across devices or external transports. It should provide durable message records, deduplicated processing, explicit delivery semantics, and observable outcomes.

## 11. Read State and Receipts

The system may support:
- Per-participant conversation unread state.
- Per-message read receipts.
- Last-read position or cursor.
- Unread counts derived from authoritative message and read-state records.

The product must define whether read receipts are enabled by default, configurable per user, or disabled for selected conversation types. Read-state changes must be authorized and attributable to the participant whose state is changing.

A participant's read state must not overwrite another participant's read state. Unread counters are derived presentation data and must be recoverable from authoritative records.

## 12. Editing, Deletion, and Retention

Editing and deletion rules must be explicit, including which message types may be edited; whether edits are allowed after delivery or read; whether edit history is retained and who can see it; whether deletion removes content, tombstones it, or hides it only for the requesting user; whether group administrators can remove content and under what authority; how reports, legal preservation, and safety investigations affect deletion; and how account closure and data export interact with conversation history.

A user deleting a message for themselves must not silently delete it for all participants. Global deletion or removal requires a documented policy and authorized action.

Exact retention periods, legal holds, export formats, and deletion exceptions remain open and must align with the Privacy and Data Lifecycle specification and launch-market review.

## 13. Attachments and Media

Messaging must reference media managed by the Media and Storage capability rather than inventing a separate binary storage system.

Requirements:
- Validate that the sender is allowed to attach the referenced object.
- Use authorized upload and download flows.
- Enforce approved file types and size limits.
- Apply malware and unsafe-content scanning where appropriate before making an attachment available to recipients.
- Avoid exposing permanent storage URLs or public object keys for private attachments.
- Re-authorize downloads against current conversation membership and attachment policy.
- Apply retention and deletion consistently between message references and stored objects.
- Prevent attachment metadata from leaking private information to unauthorized users.

Exact media limits, scanning providers, preview generation, and storage retention are open decisions.

## 14. Blocking, Muting, Reporting, and Safety

Users must have meaningful controls over unwanted contact.

The product must define whether blocking prevents new direct conversations, group invitations, or both; how existing shared group conversations behave when participants block one another; whether muted conversations suppress notifications without changing message access; whether users can report a message, participant, or conversation; how reports preserve relevant evidence under controlled access; and how moderation actions, restrictions, appeals, and reversals are integrated.

Blocking and muting are distinct:
- **Blocking** changes permitted interaction according to the approved block policy.
- **Muting** changes the requesting user's notification or attention settings and does not grant or revoke conversation membership by itself.

The Messaging domain must enforce applicable restrictions at message submission and participant-management time. Moderation outcomes must be auditable and must not expose reports or reporter identity to unauthorized participants.

## 15. Search, Discovery, and Privacy

Conversation search must be limited to conversations and messages the requesting user is currently authorized to access.

Search results, snippets, counts, autocomplete, and filters must not reveal conversations the user does not belong to, messages hidden by current access restrictions, private group names or membership details outside the user's scope, or content removed or restricted under an applicable policy.

Private message content must not be added to a global search index by default. Any future indexing requires explicit product approval, a privacy assessment, access-control enforcement at query and retrieval time, and a reliable deletion/reconciliation strategy.

## 16. Real-Time Updates and Multi-Device Behaviour

The user interface may use polling, server-sent events, WebSockets, or another approved transport. The transport is not the source of truth; persisted conversation and message state remains authoritative.

If persistent connections are used, authenticate each connection, authorize every conversation subscription, do not accept client-chosen channel names as authorization, revalidate membership and restrictions after relevant access changes, support disconnect/reconnect and missed-event recovery, and apply connection, subscription, and message rate limits.

Multiple devices may observe the same conversation. The system must define how sent, delivered, read, edited, and deleted states synchronize across devices without exposing another user's private device or session data.

## 17. Notification Integration

Messaging may publish events for the Notification System, such as a new message eligible for notification, a group invitation, a participant or membership change that requires attention, or a safety/account restriction notice owned by the relevant domain.

Notification requests must contain only the minimum data needed to create a safe notification. Message body previews should be omitted by default unless user preference, privacy policy, channel capability, and current authorization all permit them.

The originating message transaction must not depend on email, SMS, push-provider, or notification-inbox availability. Notification delivery failures must not roll back a persisted message.

## 18. Permissions and Administrative Access

Permission definitions must use the platform's Roles and Permissions model. Illustrative capabilities include creating a direct conversation, creating a group conversation, sending a message, editing or deleting one's own message, managing group membership, managing group settings, reporting a message or conversation, and performing an authorized moderation action.

These are capability descriptions, not approved permission keys or API names. Final permission keys and scopes must be registered through the platform permission catalog and enforced server-side.

Support, moderation, and administrative access to private message content must be exceptional, purpose-limited, least-privilege, time-bounded where appropriate, and audited. Platform ownership or organization administration alone must not imply unrestricted access to private conversations.

## 19. Data Ownership and Logical Data Requirements

The final physical schema belongs in Database Architecture and Database Schema. The logical design must support conversation identity and type; conversation lifecycle and policy references; participant membership, role, and history where required; message identity, sender, type, content reference, and authoritative ordering; per-participant read state and unread cursor; edit/delete/tombstone metadata; attachment references and access policy; idempotency and event/outbox references; block, mute, and report references where owned by this domain; and audit/moderation correlation metadata.

Integrity requirements:
- Every message belongs to one valid conversation.
- Every user-authored message has an authenticated sender with permission at submission time.
- Every participant operation is validated against current membership and policy.
- Tenant and organization context is explicit where applicable.
- Cross-module private tables are not modified directly.
- User-specific state is not confused with shared conversation state.
- Stable identifiers and safe uniqueness constraints prevent accidental duplicate writes.

Do not store authentication credentials, provider secrets, or unrelated financial records in Messaging data.

## 20. Events and Integration Contracts

The domain may publish versioned events such as ConversationCreated, ConversationParticipantAdded, ConversationParticipantRemoved, MessageAccepted, MessageEdited, MessageDeleted, MessageReadStateChanged, and ConversationClosed.

These names are illustrative, not approved contract identifiers.

Events must carry stable event and aggregate identifiers, schema/contract version, and trusted tenant context where relevant; avoid unnecessary message body or sensitive personal data; be published only after the authoritative state change commits; support idempotent consumers and replay-safe processing; and avoid exposing private conversation content to unrelated modules.

Consumers must obtain additional protected data through authorized Messaging interfaces rather than assuming event payloads grant access.

## 21. Failure Handling and Operational Visibility

The system must distinguish invalid or unauthorized submission, membership changes during submission, duplicate retries, persistence failure, event publication delay/failure, recipient offline/disconnected, attachment unavailable/rejected, moderation restriction, temporary transport failure, and permanent policy rejection.

A failed real-time delivery must not lose a persisted message. Reconnect and history retrieval must recover missed updates.

Operational monitoring may include message acceptance volume, processing delay, delivery outcomes, duplicate suppression, attachment failures, abuse signals, report volume, and queue/outbox backlog. Logs must avoid storing full message bodies or unnecessary personal data.

## 22. Performance and Scalability

The design must support growth in users, conversations, groups, message volume, and connected devices without prescribing premature infrastructure.

Requirements:
- Paginate conversation lists and message history.
- Avoid unbounded group fan-out and recipient queries.
- Apply backpressure and bounded concurrency to asynchronous delivery.
- Use cursor-based history retrieval where appropriate.
- Keep read-state and unread-count calculations bounded.
- Separate high-volume delivery work from latency-sensitive message persistence where justified.
- Introduce dedicated workers, brokers, caches, partitioning, or service extraction only when measured workload justifies their operational cost.
- Keep the initial implementation compatible with the modular monolith.

The platform's long-term concurrency objective is not a messaging throughput guarantee. Capacity must be workload-modelled and load-tested using realistic message rates, group sizes, retention, device counts, and reconnect patterns.

## 23. Testing and Acceptance Criteria

Testing must include:

### Functional
- Create direct and group conversations under the approved uniqueness policy.
- Add, remove, and leave participants with correct permissions.
- Send, retrieve, paginate, edit, and delete supported message types.
- Enforce deterministic ordering and idempotent retries.
- Synchronize read state and supported delivery receipts.
- Apply mute, block, archive, and report behaviour.
- Validate attachment access and lifecycle.
- Recover conversation history after reconnect.

### Security and Privacy
- Prevent non-members from reading or sending to private conversations.
- Prevent cross-user and cross-tenant data access.
- Reject forged sender, participant, tenant, and role values.
- Revalidate membership after removal, blocking, or permission changes.
- Prevent private content leakage through search, previews, logs, analytics, and events.
- Restrict and audit privileged access to conversation content.
- Ensure attachment download authorization is checked at access time.

### Reliability and Integration
- Handle duplicate submissions and event replay.
- Recover from worker and transport failure without losing persisted messages.
- Ensure notification-provider failure does not roll back message persistence.
- Verify event contracts and outbox consistency where used.
- Verify Notification System read state does not mutate conversation read state.
- Verify Social or other modules use defined interfaces rather than direct table access.

Acceptance requires these behaviours to be demonstrated by tests before implementation is declared complete.

## 24. Open Decisions

| ID | Decision | Current status |
|---|---|---|
| MSG-01 | Is Messaging a bounded subdomain inside Social for the initial release, or a separately registered business module? | Open |
| MSG-02 | Is one canonical direct conversation allowed per participant pair, or can multiple conversations exist? | Open |
| MSG-03 | Which message types are included in the first release? | Open |
| MSG-04 | Are read receipts enabled, optional, or disabled by default? | Open |
| MSG-05 | What are the group size limits and group role capabilities? | Open |
| MSG-06 | What are the message edit and delete rules, including global deletion? | Open |
| MSG-07 | What are the conversation and message retention, export, and deletion periods? | Open |
| MSG-08 | Is end-to-end encryption required, and what are its implications for moderation, search, recovery, and multi-device support? | Open |
| MSG-09 | Which real-time transport, if any, is justified for the initial release? | Open |
| MSG-10 | Which attachment types, size limits, and scanning requirements apply? | Open |
| MSG-11 | What are the initial rate limits, abuse thresholds, and group fan-out limits? | Open |
| MSG-12 | What is the approved block policy for shared group conversations? | Open |
| MSG-13 | What are the authorized support and moderation access procedures for private content? | Open |
| MSG-14 | Which message events may generate notifications, and what preview content is permitted? | Open |
| MSG-15 | What are the initial delivery and read-state semantics across multiple devices? | Open |

## 25. Implementation Guidance

Implement incrementally:
1. Confirm whether Messaging is initially a bounded subdomain within Social or a separately registered module.
2. Define conversation membership, authorization, and data ownership.
3. Implement text-only direct conversations and persisted message history.
4. Add group conversations only after membership and administration rules are approved.
5. Add read state, idempotent retries, and reliable event publication.
6. Integrate Notification System through versioned events or application interfaces.
7. Add attachments, real-time transport, and advanced message types only when their security and operational requirements are defined.
8. Validate privacy, abuse, moderation, retention, and multi-device behaviour before broad release.

Do not create a separate microservice, message broker, or complex real-time infrastructure solely because the domain is named Messaging. Keep the domain independently testable within the modular monolith until measured evidence supports extraction.

## 26. Related Specifications

- [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md)
- [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Module Boundaries](../02-PROJECT-ARCHITECTURE/08-module-boundaries.md)
- [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md)
- [Authentication and Users](../03-PLATFORM-CORE/01-authentication-and-users.md)
- [Roles and Permissions](../03-PLATFORM-CORE/02-roles-and-permissions.md)
- [Organization and Tenancy](../03-PLATFORM-CORE/03-organization-and-tenancy.md)
- [Notification System](../03-PLATFORM-CORE/04-notification-system.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)
- [Media and Storage](../03-PLATFORM-CORE/06-media-and-storage.md) — pending.
- [Privacy and Data Lifecycle](../07-SECURITY-AND-ADMIN/02-privacy-and-compliance.md) — pending.
- [Event Architecture](../05-DATA-AND-API/06-event-driven-architecture.md) — pending.
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md) — pending.
- [API Standards and Contracts](../05-DATA-AND-API/05-api-standards-and-contracts.md) — pending.
- [Moderation and Trust](../07-SECURITY-AND-ADMIN/04-moderation-and-governance.md) — pending.

---

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Implementation Status:** Not Started
