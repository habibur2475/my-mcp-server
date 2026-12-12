# Messaging System Specification

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Version:** 2.0  
**Document Type:** Shared Platform Capability Specification  
**Owner:** To Be Assigned  
**Last Updated:** 2026-12-12

**File Path:** `PROJECT-KNOWLEDGE/03-PLATFORM-CORE/09-messaging-system.md`

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) · [Authentication and Users](01-authentication-and-users.md) · [Roles and Permissions](02-roles-and-permissions.md) · [Organization and Tenancy](03-organization-and-tenancy.md) · [Notification System](04-notification-system.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)

---

## 1. Purpose

The Messaging System is an independent, reusable shared platform capability that provides conversation and message infrastructure to any registered business module.

Modules such as Social, Jobs, Forum, E-commerce/Buy-Sell, Freelance Marketplace, Learning, and future modules may use the same Messaging System to exchange private messages. The module that starts a conversation determines its business context and eligible participants. Messaging provides the common conversation and message lifecycle without taking ownership of the originating module's business workflow.

The central requirement is **context isolation**: the same two people must not automatically share one conversation history across unrelated modules or business resources. A Social conversation and a Jobs conversation between the same people are separate conversations with separate message histories.

This document defines product and domain requirements. It does not claim that the capability has been implemented, tested, or deployed.

## 2. Architectural Classification and Ownership

### 2.1 Shared Platform Capability

Messaging is not a Social-only feature and is not a fixed business module. It is a shared platform capability available through registered contracts to any enabled module.

The capability must:
- Have independent logical ownership, data boundaries, APIs/application interfaces, events, permissions, tests, and operational controls.
- Be reusable by current and future modules without copying messaging logic into each module.
- Remain independently testable inside the modular monolith initially.
- Be eligible for service extraction later only when measured workload, ownership, or operational requirements justify it.
- Avoid depending on a hardcoded list of business modules.

The file is classified under Platform Core because its infrastructure and core rules are shared. It must not be interpreted as part of the Application Shell or as business logic owned by Social.

### 2.2 Ownership Split

| Responsibility | Owner |
|---|---|
| Conversation records, participants, membership, messages, message order, delivery/read state | Messaging System |
| Context resource, business purpose, eligibility to start a conversation, context lifecycle | Originating business module |
| Context-specific participant eligibility and access policy | Originating business module, enforced through a trusted contract |
| Identity and authentication | Authentication and Users |
| Permission definitions and authorization framework | Roles and Permissions |
| Tenant and organization context | Organization and Tenancy |
| Notification inbox, preferences, channels, and delivery attempts | Notification System |
| Binary uploads, scanning, transformations, and object storage | Media and Storage |
| Platform-wide moderation governance and appeals | Security and Admin, integrated with the owning module |
| Payments, ledger, refunds, and payouts | Finance and Economy |

No module may directly read or modify Messaging's private tables. Messaging must not directly read or modify another module's private business tables.

### 2.3 Relationship to Social

Social may use Messaging for profile-based or friendship-context conversations. It does not own the shared messaging infrastructure.

A message started from a Social profile, friendship, or other Social interaction must carry a Social-owned context reference. That conversation must remain separate from conversations started from Jobs, Forum, E-commerce, or another module, even when the participants are identical.

### 2.4 Relationship to Notification System

Messaging and Notification System are separate shared capabilities.

- Messaging owns conversations, messages, participant membership, and conversation read state.
- Notification System owns notification inbox records, preferences, channel selection, and delivery attempts.
- Messaging may publish a new-message event that Notification System evaluates under recipient preferences and privacy policy.
- Reading or dismissing a notification must not automatically mark a conversation message as read.
- Message persistence must not depend on email, SMS, push-provider, or notification delivery availability.
- Notification previews must not disclose message content unless the recipient remains authorized and the approved preview policy permits it.

## 3. Goals

1. Provide one reusable messaging capability for all registered modules.
2. Keep conversations separated by module and business context.
3. Prevent a conversation from being reused merely because the same two users appear in another module.
4. Support direct and group conversations where the originating module's policy permits them.
5. Provide durable message history, ordering, delivery state, and read state.
6. Allow modules to define who may contact whom and for what business purpose.
7. Provide consistent security, privacy, abuse controls, and auditability.
8. Integrate with Notification System through explicit contracts.
9. Support future modules without changing the core messaging model for every new module.
10. Avoid premature microservices or infrastructure complexity.

## 4. Non-Goals

This specification does not define:
- Social posts, comments, reactions, public group discussions, or forum threads.
- Job applications, recruitment decisions, product listings, orders, freelance contracts, or other originating business workflows.
- Marketing campaigns, bulk promotional messaging, email newsletters, or SMS campaigns.
- Voice/video calling, live streaming, or screen sharing.
- A specific database schema, real-time transport, message broker, or provider.
- A universal end-to-end encryption guarantee before its threat model and operational trade-offs are approved.
- Notification inboxes, notification preferences, or external notification delivery.
- A global rule that every module must enable messaging. Each module decides whether and where to integrate it.

Public discussions remain owned by their modules. For example, a public Forum topic and its replies are Forum content; a private conversation opened from that topic is a separate Messaging conversation with a Forum context reference.

## 5. Core Concept: Context-Bound Conversations

Every conversation must belong to an explicit, registered **conversation context**. A context identifies both the originating module and the specific business interaction or resource that justifies the conversation.

A context must include, at minimum:
- Registered module identifier.
- Registered context type or purpose.
- Stable context instance/resource reference issued by the owning module.
- Conversation purpose/slot where the owning module supports more than one distinct conversation for the same resource.
- Trusted tenant or organization context where applicable.
- A versioned context policy or contract reference.

Examples:

| Origin | Context type | Context instance | Result |
|---|---|---|---|
| Social | Profile/friend conversation | Social relationship or approved Social conversation reference | Social conversation |
| Jobs | Job application discussion | A specific application reference | Separate Jobs conversation |
| Jobs | Employer-candidate discussion for a vacancy | A specific vacancy or recruitment workflow reference | Separate Jobs conversation |
| Forum | Private contact from a topic | A specific topic or topic-contact reference | Separate Forum-context conversation |
| Buy/Sell Marketplace | Buyer-seller product inquiry | A specific product/listing reference | Separate Marketplace conversation |
| Buy/Sell Marketplace | Order discussion | A specific order reference | Separate order conversation |
| Freelance Marketplace | Client-freelancer project discussion | A specific project/contract reference | Separate Freelance conversation |

These are illustrative context types. The platform must not hardcode this list as the permanent set of supported modules or contexts.

### 5.1 Context Isolation Rule

The same participants in different contexts must receive different conversation records and separate histories.

For example:
- User A and User B message each other in Social.
- User A later opens a conversation with User B from a particular Job Application.
- The Jobs flow must create or retrieve only the conversation belonging to that Job Application context. It must never open or append to the Social conversation.
- If the same pair later communicates about a different product listing or a different job application, that is another context and another conversation.

Participant-pair equality alone must never be used as the global conversation identity or uniqueness key.

### 5.2 Same Context Behaviour

Within the same context instance and conversation purpose, the default behaviour should be to resume the existing authorized conversation, if one exists and the owning module's policy allows it.

If the business workflow requires multiple independent conversations within one resource, the owning module must issue distinct approved conversation-purpose/slot references. The client must not invent arbitrary context keys to bypass uniqueness or isolation rules.

### 5.3 No Context Leakage

A user opening a conversation from one module must see the conversation associated with that module and context. The system must not silently display messages, participants, previews, attachments, or unread state from another context.

A global inbox, if provided, may aggregate conversation entries for convenience, but it must preserve each conversation's module/context identity, access policy, and separate history. It must never merge conversations because their participants match.

## 6. Context Registration and Module Integration

### 6.1 Dynamic Registration

Any enabled module may register supported messaging context types through a documented module manifest or registration contract.

Registration metadata may define:
- Context type and version.
- Allowed conversation forms (direct/group).
- Who may initiate a conversation.
- How eligible participants are resolved.
- The context resource reference format.
- The policy interface used to authorize access and actions.
- Whether the context may be listed in a module inbox or global inbox.
- Which events may request notifications.
- Retention, closure, and access-revocation signals.
- Approved display labels and safe context metadata.

Registration does not grant permission to message arbitrary users. The platform must validate the module identity, enabled state, registered context type, and permission to invoke the capability.

### 6.2 Context Validation

The context resource reference must be issued or validated by the owning module. Client-supplied participant IDs, tenant IDs, context IDs, resource ownership, or role claims are untrusted input.

Before creating or retrieving a conversation, Messaging must validate through the trusted module contract that:
- The context exists and is eligible for messaging.
- The initiating user may start or access a conversation in that context.
- Every proposed participant is eligible for that context.
- The context belongs to the expected tenant/organization, if applicable.
- The context is not closed, deleted, suspended, or otherwise restricted.
- The requested conversation purpose is registered and permitted.

The module remains authoritative for business eligibility. Messaging remains authoritative for conversation and message records.

### 6.3 Integration Flow

A typical module integration follows this sequence:

1. A user selects a message/contact action inside a business resource.
2. The owning module resolves the resource and determines the permitted participants and conversation purpose.
3. The module calls the Messaging interface with its authenticated module identity and a trusted context reference.
4. Messaging validates the registered context and authorization policy.
5. Messaging creates or retrieves the conversation using the full context identity—not just the participant pair.
6. The user is routed to that conversation within the originating module context.
7. Messages are persisted by Messaging and relevant events are published after commit.
8. Notification System independently processes eligible notification requests.

The exact endpoint, event names, and payload schemas belong in API and Event Architecture specifications and remain unapproved.

## 7. Conversation Identity and Uniqueness

The logical identity of a conversation must include a context boundary. The uniqueness decision must be based on a trusted combination of:
- Module identifier.
- Context type and version.
- Context instance/resource reference.
- Conversation purpose/slot.
- Approved participant/membership policy.
- Tenant boundary where applicable.

The platform must define whether a context supports one canonical conversation or multiple conversation slots. For a canonical direct conversation, uniqueness is enforced within that context only.

The following design is prohibited:
- A single global direct-message conversation keyed only by the sorted pair of user IDs.
- Looking up any existing conversation between two users and reusing it regardless of module.
- Using a client-controlled module name or context identifier as proof of access.
- Merging histories, unread counts, or attachments across contexts.

Stable internal conversation IDs must not expose private business-resource identifiers or allow users to guess access to other conversations.

## 8. Conversation Types and Lifecycle

### 8.1 Types

The initial capability may support:
- **Direct conversation:** private conversation between two eligible participants in one context.
- **Group conversation:** private conversation with multiple eligible participants in one context, where the owning module's policy permits it.

Additional types such as channels, broadcast rooms, or support conversations require separately approved context and access policies.

### 8.2 Lifecycle

A conversation may be active, closed by the owning module, restricted, or archived/muted for an individual participant.

User-specific archive and mute state must not change the state for other participants. The owning module may signal that a context is closed or no longer eligible for new messages. Messaging must enforce the corresponding policy while preserving history according to approved retention rules.

A context closure must not silently move its messages into another context or create a new conversation with the same participants.

## 9. Participants and Membership

Messaging stores conversation participants and membership state. The originating module determines eligibility and may request authorized membership changes through the registered contract.

The system must distinguish:
- Authenticated platform identity.
- Conversation membership.
- Context eligibility.
- Conversation-level role.
- Organization/tenant membership.
- Module-specific business role (for example, applicant, recruiter, buyer, seller, client, or freelancer).

A business role in one context does not automatically grant messaging access in another context. A seller role for one listing does not authorize access to another seller's conversations. An employer role for one vacancy does not grant access to every candidate conversation.

Membership changes must be authorized, validated, and auditable. Removing a participant revokes access according to the context and retention policy; it does not guarantee recall of previously delivered copies.

## 10. Message Content and Types

The initial implementation should prioritize text messages. Additional content types may be enabled only when validation, moderation, storage, rendering, and retention requirements are defined.

Potential types include text, approved attachment references, image/video references, and trusted system-generated conversation events.

The backend must validate message type, size, encoding, structured payload, and referenced resources. Clients must not be trusted to declare content safe, scanned, owned, or authorized.

System events must be distinguishable from user-authored content. A client must not impersonate a system event or another participant.

## 11. Message Lifecycle, Ordering, and Idempotency

Message submission must:
1. Authenticate the sender.
2. Resolve the conversation and its registered context.
3. Verify current membership and context policy.
4. Validate content, attachments, limits, and idempotency.
5. Persist the authoritative message.
6. Publish downstream events only after the message is durably committed.

A duplicate request with the same valid idempotency key and sender/context scope must not create duplicate messages.

The system must define deterministic ordering within each conversation. Client timestamps are untrusted and must not determine authoritative order. Concurrent sends, retries, reconnects, and multiple devices must not silently reorder persisted history.

The message lifecycle must distinguish server acceptance, device/session delivery, and read acknowledgement. A message must not be marked delivered or read merely because an API accepted it or a background job was queued.

Exactly-once delivery across devices or external transports must not be promised. Durable records, deduplicated processing, and observable outcomes are required.

## 12. Delivery State and Read Receipts

The system may support:
- Server-accepted state.
- Per-device or per-session delivery acknowledgement where reliable.
- Per-participant read state.
- Last-read position/cursor.
- Unread count derived from authoritative conversation and read-state records.

A notification read action must not modify Messaging read state. One participant's read state must not overwrite another participant's state.

Read-receipt availability and defaults remain product decisions. The interface must not claim that a message was read when no reliable read signal exists.

## 13. Editing, Deletion, and Retention

The product must define which messages may be edited; whether edit history is retained; whether deletion hides content for one participant or all participants; who may remove content; how reports and legal preservation affect deletion; and how account closure and export interact with conversation history.

Deleting a message for oneself must not silently delete it for every participant. Global deletion requires a documented policy and authorized action.

Conversation and message retention must preserve context ownership and applicable privacy requirements. Retention periods, export formats, deletion exceptions, and legal holds remain open and must align with the Privacy and Data Lifecycle specification and applicable launch-market review.

## 14. Attachments and Media

Messaging references media managed by the shared Media and Storage capability rather than creating a second binary storage system.

Requirements:
- Validate that the sender may attach the referenced object in the current conversation context.
- Use authorized upload and download flows.
- Enforce approved file types and size limits.
- Apply malware and unsafe-content scanning where appropriate.
- Avoid public permanent URLs for private attachments.
- Re-authorize downloads against current conversation membership and context policy.
- Apply retention and deletion consistently between message references and stored objects.
- Prevent metadata leakage across contexts.

Exact media limits, scanning providers, preview generation, and retention remain open.

## 15. Blocking, Muting, Reporting, and Safety

Users must have controls against unwanted contact. The product must define how platform-level blocks interact with context-specific restrictions, shared group contexts, and existing conversations.

- **Blocking** changes permitted interaction according to the authoritative block policy.
- **Muting** changes the requesting user's attention/notification settings and does not grant or revoke membership.
- **Reporting** may target a message, participant, or conversation and must preserve only the evidence required under controlled access.

The module that owns a relationship or business context remains authoritative for its domain-specific restrictions. Messaging must enforce trusted restrictions at send and membership-change time. It must not create conflicting copies of module-owned block or eligibility rules.

Moderation access must be least-privilege, purpose-limited, and audited.

## 16. Search, Inbox, and Context Presentation

Conversation search must be limited to conversations the requesting user may currently access.

Search results, snippets, counts, autocomplete, filters, and unread indicators must preserve module and context boundaries. A query in a module-specific messaging view must search only that module/context scope unless the user explicitly uses an authorized global inbox search.

A global inbox may aggregate conversation cards, but each card must visibly identify its originating module and safe context label. Selecting a card must reopen that exact conversation context. The UI must not collapse two conversations because the participants are the same.

Private message content must not enter a general platform search index by default. Any future indexing requires explicit approval, privacy assessment, access checks at query and retrieval time, and reliable deletion/reconciliation.

## 17. Real-Time Updates and Multi-Device Behaviour

The interface may use polling, server-sent events, WebSockets, or another approved transport. Persisted Messaging state remains authoritative.

If persistent connections are used:
- Authenticate each connection.
- Authorize every conversation subscription.
- Bind each subscription to the exact conversation and context.
- Do not accept client-chosen channel names as authorization.
- Revalidate membership and context eligibility after access changes.
- Support reconnect and missed-event recovery.
- Apply connection, subscription, and message rate limits.

Multiple devices must synchronize message and read state without exposing other users' private device/session data or another context's conversation.

## 18. Notification Integration

Messaging may publish events for new messages, group invitations, membership changes, and other approved conversation events.

Notification requests must include the minimum information needed to create a safe notification, including a stable conversation reference and approved context metadata where needed. Message body previews should be omitted by default unless current authorization, recipient preferences, channel capability, and privacy policy permit them.

Notification System must preserve the originating module/context reference in safe deep links. Opening a notification must re-authorize access and return the user to the exact context-bound conversation. It must not route to another conversation between the same participants.

Message persistence must not depend on notification provider availability. Notification delivery failure must not roll back a persisted message.

## 19. Permissions and Administrative Access

Permission definitions must use the platform Roles and Permissions model. Illustrative capabilities include requesting a conversation in an approved context, sending a message, editing/deleting one's own message, managing participants where authorized, viewing conversation history, and performing an authorized moderation action.

These are capability descriptions, not final permission keys. Final permission keys and scopes must be registered through the platform permission catalog and enforced server-side.

A module's service identity must be scoped to its registered context types and permitted operations. One module must not use its integration credentials to create conversations in another module's context.

Platform ownership, organization administration, or a module role must not imply unrestricted access to private conversation content. Support/moderation access must be exceptional, purpose-limited, time-bounded where appropriate, and audited.

## 20. Data Ownership and Logical Data Requirements

The final physical schema belongs in Database Architecture and Database Schema. The logical model must support:
- Conversation identity and lifecycle.
- Originating module, context type/version, context instance reference, and conversation purpose/slot.
- Trusted tenant/organization context where applicable.
- Participants, membership state, and conversation-level roles.
- Message identity, sender, type, content/reference, and authoritative ordering.
- Per-participant delivery/read state.
- Edit/delete/tombstone metadata.
- Attachment references and access policy.
- Idempotency and outbox/event references.
- Context policy version and revocation/closure metadata.
- Audit and moderation correlation metadata.

Integrity requirements:
- Every conversation belongs to exactly one valid registered context.
- Every message belongs to exactly one conversation.
- Every user-authored message has an authenticated sender with permission at submission time.
- Every participant operation is checked against current membership and context eligibility.
- Context and tenant boundaries are explicit and validated server-side.
- Stable uniqueness constraints include the context identity; participant pair alone is insufficient.
- No cross-module private table access is required.

Do not store authentication credentials, provider secrets, unrelated business records, or financial ledger records in Messaging data.

## 21. Events and Integration Contracts

The domain may publish versioned events such as ConversationCreated, ConversationContextClosed, ConversationParticipantAdded, ConversationParticipantRemoved, MessageAccepted, MessageEdited, MessageDeleted, MessageReadStateChanged, and ConversationClosed.

These names are illustrative, not approved contract identifiers.

Events must carry stable event and aggregate identifiers, schema/contract version, originating module/context reference, and trusted tenant context where relevant. They must avoid unnecessary message body or sensitive personal data, publish only after authoritative state commits, support idempotent consumers and replay-safe processing, and never grant access merely by possession of an event payload.

The exact contract definitions belong in API and Event Architecture specifications.

## 22. Failure Handling and Operational Visibility

The system must distinguish invalid or unauthorized context, disabled/unregistered module, ineligible participant, closed context, non-member access, duplicate retry, persistence failure, event publication delay, recipient offline, attachment rejection, moderation restriction, transport failure, and notification failure.

A failed real-time delivery must not lose a persisted message. Reconnect and authorized history retrieval must recover missed updates.

Operational monitoring may include message acceptance volume, processing delay, delivery outcomes, duplicate suppression, context validation failures, attachment failures, abuse signals, report volume, and event backlog. Logs must not contain full message bodies or unnecessary personal data.

## 23. Performance and Scalability

The design must support growth in modules, contexts, users, conversations, messages, and connected devices without assuming a fixed module list or prescribing premature infrastructure.

Requirements:
- Paginate conversation lists and message history.
- Index conversation lookups by context identity and authorized participant membership.
- Avoid global participant-pair scans.
- Avoid unbounded group fan-out and recipient queries.
- Apply backpressure and bounded concurrency to asynchronous delivery.
- Keep read-state and unread-count calculations bounded.
- Separate high-volume delivery work from latency-sensitive persistence where justified.
- Introduce brokers, caches, partitioning, dedicated workers, or service extraction only when measured workload justifies their cost.
- Keep the initial implementation compatible with the modular monolith.

The platform's long-term concurrency objective is not a Messaging throughput guarantee. Capacity must be workload-modelled and load-tested using realistic context counts, message rates, group sizes, retention, device counts, and reconnect patterns.

## 24. Testing and Acceptance Criteria

### Functional
- A registered module can request a conversation through the documented interface.
- Social, Jobs, Forum, Buy/Sell, Freelance Marketplace, and a future test module can use the same shared capability without separate messaging implementations.
- Two users messaging in Social and later in a Job Application receive separate conversation IDs and separate histories.
- The same two users communicating about two different job applications receive separate conversations.
- Buyer/seller conversations for different listings or orders remain separate.
- Re-entering the same authorized context resumes only that context's existing conversation where the canonical-thread policy applies.
- Multiple conversation slots within one resource remain distinct when explicitly registered.
- A global inbox preserves context identity and never merges histories.
- Message ordering, idempotency, read state, and delivery state behave as specified.
- Context closure and participant changes enforce the approved access policy.

### Security and Privacy
- Non-members cannot read or send messages.
- A module cannot invoke unregistered context types or another module's context.
- Forged module IDs, context IDs, participant lists, roles, or tenant IDs are rejected.
- A user cannot retrieve another context's messages by changing a conversation or resource identifier.
- Access is revalidated after participant removal, context closure, block, or permission change.
- Private content is not leaked through search, previews, logs, analytics, events, or attachments.
- Administrative access to message content is restricted and audited.

### Reliability and Integration
- Duplicate submissions and event replay do not create duplicate messages.
- Worker/transport failure does not lose persisted messages.
- Notification failure does not roll back message persistence.
- Notification read state does not mutate conversation read state.
- Modules use documented interfaces rather than direct Messaging table access.
- Context indexes and caches are reconciled after context or membership changes.

Acceptance requires demonstrated tests before implementation is declared complete.

## 25. Open Decisions

| ID | Decision | Current status |
|---|---|---|
| MSG-01 | Which modules enable Messaging in the first release? | Open |
| MSG-02 | Which context types and context-resource references are required for each initial module? | Open |
| MSG-03 | Does each context type permit one canonical conversation or multiple purpose/slot conversations? | Open |
| MSG-04 | Which direct and group conversation types are available initially? | Open |
| MSG-05 | What are group size limits and group-role capabilities? | Open |
| MSG-06 | What are the message types, attachment limits, and scanning requirements? | Open |
| MSG-07 | Are read receipts enabled, optional, or disabled by default? | Open |
| MSG-08 | What are message edit/delete rules and retention periods? | Open |
| MSG-09 | Is end-to-end encryption required, and what are its implications for moderation, search, recovery, and multi-device support? | Open |
| MSG-10 | Which real-time transport, if any, is justified for the initial release? | Open |
| MSG-11 | What are initial rate limits, abuse thresholds, and group fan-out limits? | Open |
| MSG-12 | How do platform-level blocks interact with module-specific communication restrictions? | Open |
| MSG-13 | What support/moderation access procedures apply to private conversation content? | Open |
| MSG-14 | Which message events may generate notifications, and what preview content is permitted? | Open |
| MSG-15 | What are delivery and read-state semantics across multiple devices? | Open |
| MSG-16 | What are context closure, deletion, export, and retention rules for each context category? | Open |
| MSG-17 | Will a global inbox be available at launch, and what context labels may it display? | Open |

## 26. Implementation Guidance

Implement incrementally:

1. Establish Messaging as a shared Platform Core capability with independent logical ownership.
2. Define the context registration and authorization contract.
3. Implement context-bound direct text conversations with durable history and idempotency.
4. Add module-specific integrations, beginning with a small number of approved contexts.
5. Add group conversations and read state after membership and policy rules are approved.
6. Integrate Notification System through versioned events or application interfaces.
7. Add attachments, real-time transport, and advanced content types only after security and operational requirements are defined.
8. Test cross-context isolation explicitly before enabling more modules.

Do not create a separate microservice, message broker, or complex real-time infrastructure solely because Messaging is shared. Keep it independently testable within the modular monolith until measured evidence supports extraction.

## 27. Related Specifications

- [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md)
- [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md)
- [Authentication and Users](01-authentication-and-users.md)
- [Roles and Permissions](02-roles-and-permissions.md)
- [Organization and Tenancy](03-organization-and-tenancy.md)
- [Notification System](04-notification-system.md)
- [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md)
- [Media and Storage](06-media-and-storage.md) — pending.
- [Privacy and Data Lifecycle](../07-SECURITY-AND-ADMIN/02-privacy-and-compliance.md) — pending.
- [Event Architecture](../05-DATA-AND-API/06-event-driven-architecture.md) — pending.
- [Database Architecture](../05-DATA-AND-API/01-database-architecture.md) — pending.
- [API Standards and Contracts](../05-DATA-AND-API/05-api-standards-and-contracts.md) — pending.
- [Moderation and Trust](../07-SECURITY-AND-ADMIN/04-moderation-and-governance.md) — pending.

---

**Document Status:** Draft  
**Approval Status:** Not Approved  
**Implementation Status:** Not Started
