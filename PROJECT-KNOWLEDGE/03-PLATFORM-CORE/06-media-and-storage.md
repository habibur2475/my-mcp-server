# Media and Storage System Specification

**Document ID:** PC-06  
**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Implementation Status:** Not Started  
**Document Type:** Shared Platform Core Capability Specification  
**Owner:** Platform / Media  
**Last Updated:** 2026-12-12

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md) · [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md) · [Cross-Module Capabilities](../02-PROJECT-ARCHITECTURE/10-cross-module-capabilities.md) · [Authentication and Users](01-authentication-and-users.md) · [Roles and Permissions](02-roles-and-permissions.md) · [Organization and Tenancy](03-organization-and-tenancy.md) · [Notification System](04-notification-system.md) · [Search and Discovery](05-search-and-discovery.md) · [Messaging System](09-messaging-system.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md) · [Caching and Queues](../08-INFRASTRUCTURE-AND-DEVOPS/02-caching-and-queues.md) · [Networking and CDN](../08-INFRASTRUCTURE-AND-DEVOPS/03-networking-and-cdn.md) · [Backup and Disaster Recovery](../08-INFRASTRUCTURE-AND-DEVOPS/06-backup-and-disaster-recovery.md)

---

## 1. Purpose

This specification defines Media and Storage as an independent, reusable Shared Platform Core capability. It provides controlled upload, binary-object storage, media processing, asset metadata, access resolution, delivery, lifecycle management, and operational governance for the unified platform.

The capability must serve the Application Shell, platform services, and any registered business module through versioned contracts. It must not depend on a fixed or hardcoded list of modules, media types, processing pipelines, storage providers, or delivery policies.

The design must support growth in file volume, media diversity, traffic, and processing demand without assuming that a particular provider, deployment topology, or scale has already been selected or validated.

This is a target specification. It is not evidence of implementation, provider procurement, security certification, production readiness, or capacity validation.

## 2. Core Architectural Decisions

### 2.1 Independent Shared Platform Core Capability

Media and Storage is an independent Shared Platform Core capability, separate from the Application Shell and business modules.

It owns:
- Upload intent and upload-session lifecycle.
- Binary-object storage abstraction and object references.
- Media/file metadata required for platform storage operations.
- Validation and quarantine state.
- Processing job orchestration and derivative/variant registration.
- Access-resolution and delivery policy integration.
- Storage lifecycle, retention execution, and deletion coordination.
- Storage-provider and processing-adapter registration.
- Media operational telemetry and administrative controls.

The source business module remains authoritative for the business resource that uses a file, including its purpose, ownership relationship, publication state, visibility, business permissions, and lifecycle.

The initial implementation should be a logically isolated capability inside the modular monolith. A separate deployable service is not required merely because the capability is shared.

### 2.2 Metadata and Binary Separation

PostgreSQL stores authoritative metadata, ownership references, lifecycle state, policy references, and relationships. Object storage holds binary payloads and derived binary objects.

Binary objects must not be stored in PostgreSQL by default. Database records must not be treated as proof that an object exists, is safe, is public, or is accessible.

Object keys and provider-specific identifiers are internal implementation details. Public APIs and module contracts should use stable opaque media references.

### 2.3 Source Modules Retain Business Ownership

Media and Storage does not become the owner of posts, profile pictures as profile attributes, course resources, product listings, job attachments, message conversations, or digital-asset marketplace listings.

The originating module defines why a media object is attached to a resource and whether that resource may be viewed, downloaded, shared, or removed. Media and Storage enforces storage-level policy and resolves access using an authoritative decision from the resource-owning domain.

### 2.4 Private by Default

New uploads and object references are private or restricted by default. Public delivery requires an explicit, reviewed publication/access policy. A guessed object key, unlisted URL, CDN cache entry, or successful upload must never grant access.

### 2.5 Provider Portability

The application uses a provider-neutral storage contract and adapters. Cloudflare R2 is the proposed primary object-storage option in the Infrastructure specification, not an approved provider selection. The design must preserve the ability to evaluate or replace a compatible provider without rewriting business modules.

---

## 3. Goals

The system must:
1. Provide one reusable upload and media-management capability across registered modules.
2. Support configurable file policies by module, purpose, tenant, user class, and deployment environment.
3. Support images, video, audio, documents, archives, and future approved binary types through registered policies and processors.
4. Validate content independently of client-provided names, extensions, and MIME types.
5. Support secure direct-to-object-storage uploads where appropriate, without exposing permanent storage credentials.
6. Support resumable or multipart upload for eligible large objects when the selected provider and client justify it.
7. Process media asynchronously and register generated variants as controlled derivatives.
8. Enforce resource-level authorization for upload, preview, download, sharing, and deletion.
9. Deliver eligible media efficiently through controlled CDN and cache policies.
10. Preserve source-module context, tenant boundaries, ownership, and lifecycle.
11. Support deletion, retention, legal hold, recovery, and reconciliation.
12. Provide auditable, observable, cost-aware operations.
13. Start with a maintainable modular-monolith design and evolve based on measured workloads.

## 4. Non-Goals and Ownership Exclusions

This specification does not define:
- Business content records or publication workflows owned by Social, Learning, Jobs, E-commerce, Blog, Forum, Freelance, Stock Media, or another module.
- A full digital asset management or stock-media marketplace business domain.
- Business-level moderation decisions, copyright adjudication, licensing terms, or user appeals.
- A replacement for Search and Discovery indexing or ranking.
- A replacement for Messaging conversations or Notification inboxes.
- A general-purpose public file-hosting service.
- A guarantee that every file type, codec, browser, or device will be supported.
- A mandatory cloud provider, CDN vendor, media-transcoding vendor, antivirus vendor, or image-processing library.
- Final database schemas, API route names, storage bucket names, quotas, pricing, retention durations, or provider-specific configuration.
- A claim of unlimited storage, unlimited upload size, zero-cost delivery, or guaranteed processing time.

Business-specific media policies must be registered by the owning module and reviewed against platform security, privacy, and operational controls.

## 5. Ownership and Responsibility Boundaries

| Concern | Primary owner | Boundary |
|---|---|---|
| Upload sessions, storage references, binary lifecycle | Media and Storage | Owns platform storage operations, not business resources |
| Business resource and attachment purpose | Originating module | Defines why a file is attached and the resource's lifecycle |
| Resource visibility and user eligibility | Originating module with Roles and Permissions | Media delivery must revalidate authoritative access |
| User identity and account lifecycle | Authentication and Users | Supplies trusted identity and account state |
| Tenant and organization context | Organization and Tenancy | Supplies validated context; an identifier alone grants no access |
| Permission definitions and evaluation | Roles and Permissions plus resource owner | Storage checks do not replace domain authorization |
| Conversations and message attachments context | Messaging System and originating module | Media stores binaries; Messaging owns message and conversation state |
| Notification previews and attachments | Notification System and originating module | Notifications may reference approved media; they do not own the binary or source resource |
| Search metadata and discoverability | Search and Discovery plus source module | Search projections are derived; indexing never grants file access |
| Content moderation and publication decisions | Relevant business module and Security/Admin policy | Storage may enforce quarantine or safety gates but does not decide business publication |
| Financial records for paid assets or storage plans | Finance and Economy and relevant business module | Media usage telemetry is not a ledger or payable balance |
| Provider transport and object durability | Storage provider adapter | Provider is a transport/storage dependency, not business authority |
| Audit and security governance | Security and Admin with owning domains | Access is purpose-limited and auditable |

No business module may directly read or write Media and Storage private tables or provider credentials. Media and Storage must not directly read or write another module's private business tables. Integrations use documented application interfaces or validated events.

## 6. Core Concepts and Terminology

| Term | Meaning |
|---|---|
| Media asset | Platform-managed logical file record with stable opaque identity |
| Binary object | Actual bytes stored by an object-storage provider |
| Upload intent | Server-authorized request describing an expected upload and its policy |
| Upload session | Time-bounded state for transferring one or more object parts |
| Storage object reference | Internal provider-neutral reference to a stored binary object |
| Quarantine | Restricted state before validation and required inspection complete |
| Validation result | Server-derived evidence about file content, size, type, and policy compliance |
| Derivative | A generated output such as a resized image, preview, thumbnail, or transcoded rendition |
| Variant | A named, policy-defined representation of an asset for a supported use case |
| Attachment | A relationship between a source business resource and a media asset |
| Delivery grant | A short-lived, scoped authorization mechanism for accessing a protected object |
| Processing profile | Versioned configuration defining an approved processing pipeline |
| Storage adapter | Provider-specific implementation behind the platform storage contract |
| Media provider | Registered adapter or processor capable of handling an approved operation |
| Retention policy | Versioned rule governing retention, expiry, legal hold, and deletion |
| Tombstone | Durable lifecycle marker used to prevent deleted objects from being restored or re-indexed unintentionally |

A media asset, binary object, derivative, and business attachment are related but distinct records/concepts. They must not be collapsed into one identifier or lifecycle.

## 7. Dynamic Module and Policy Integration

### 7.1 No Fixed Module or Media-Type List

Any registered and enabled module may request media capabilities by declaring supported use cases through a validated, versioned manifest or registration contract.

The platform must not embed a permanent list of module identifiers, attachment types, or business purposes in Media and Storage logic.

A module registration may declare:
- Stable module identifier and contract version.
- Supported media purposes and attachment contexts.
- Allowed media policy references.
- Required processing profiles.
- Whether the use case permits public, private, or context-restricted delivery.
- Maximum requested upload characteristics, subject to platform ceilings.
- Retention class reference.
- Supported derivative/variant requirements.
- Required source authorization callback or application-service contract.
- Lifecycle callbacks/events for detachment, deletion, or resource retirement.

Registration is not permission to bypass platform security, upload restrictions, or tenant boundaries.

### 7.2 Policy Registry

Upload and delivery policies must be data-driven within a strictly validated configuration model.

A policy may define:
- Allowed detected media categories and content formats.
- Maximum byte size and, where relevant, dimensions, duration, page count, or item count.
- Required validation and inspection steps.
- Permitted processing profiles and output formats.
- Whether original bytes may be retained.
- Access class and delivery method.
- Retention class and deletion behaviour.
- Applicable account, tenant, organization, or module constraints.
- Upload rate, concurrency, and storage quota references.
- Policy version and effective state.

Configuration must be schema-validated, permission-controlled, versioned, auditable, and safely rolled out. Invalid or unavailable policy evaluation must fail closed for new uploads and protected delivery.

Do not execute arbitrary scripts, SQL, shell commands, templates, or user-supplied code from policy data. Policies select allowlisted capabilities and parameters only.

### 7.3 Module Lifecycle

Module integration must respect Module Registry lifecycle states and compatibility rules. Disabled, restricted, deprecated, or retired modules must not create new upload intents unless explicitly allowed by a reviewed migration or recovery policy.

Disabling a module must not silently delete its existing media. Existing assets remain subject to their source-module lifecycle, retention, legal obligations, and administrative controls.

### 7.4 Registration and Compatibility

Registration must validate manifest schema, policy references, permission declarations, processing profile compatibility, and supported contract versions. Breaking contract changes require explicit versioning and migration support.

---

## 8. Supported Media Categories

The platform should support a configurable set of media categories, subject to policy, provider capability, processing availability, and security review.

| Category | Examples of use | Processing considerations |
|---|---|---|
| Images | Avatars, posts, product images, diagrams, thumbnails | Decode validation, dimensions, orientation, metadata removal where required, responsive variants |
| Video | Posts, lessons, product demonstrations, approved clips | Container/codec validation, duration and resolution limits, asynchronous transcoding, thumbnails |
| Audio | Voice notes, lessons, podcasts, approved audio content | Codec validation, duration limits, waveform or preview generation where useful |
| Documents | PDFs and approved office/document formats | Signature and parser validation, preview generation where safe, active-content restrictions |
| Archives | Approved package or resource downloads | Entry-count, expanded-size, path traversal, nesting, and decompression-bomb controls |
| Other binary assets | Future registered use cases | Explicit allowlist, no automatic public delivery or execution |

The table is a category model, not a promise that every listed format or feature is supported at launch. The initial allowlist and processing support remain open decisions.

Executable files, scripts, installers, browser-active content, and formats with elevated risk must be blocked by default unless a separately reviewed use case establishes strict isolation and controls.

## 9. Upload Lifecycle

### 9.1 Upload Intent

A client must first request an upload intent. The server validates:
- Authenticated identity or explicitly permitted guest context.
- Account state and relevant verification requirements.
- Module registration and lifecycle state.
- Trusted tenant/organization context where applicable.
- Permission to attach media to the target business resource.
- Requested purpose and policy eligibility.
- Quota, rate, concurrency, and abuse controls.
- Declared size and media category against policy ceilings.

The server issues an opaque upload reference and a short-lived, narrowly scoped transfer authorization. The client must not choose an arbitrary object key, bucket, tenant prefix, or provider credential.

The upload intent must be bound to the intended actor, module, purpose, policy version, tenant context, expected constraints, and expiry.

### 9.2 Transfer

Where supported and justified, clients may upload bytes directly to private object storage using a short-lived, object-specific signed request. The application must not expose permanent provider credentials or broad bucket permissions.

The transfer authorization must constrain the object, operation, expiry, and relevant content/size conditions supported by the provider. The server must not assume that a successful transfer proves content validity.

For large eligible files, resumable or multipart transfer may be used with bounded part count, part size, expiry, and cleanup of abandoned sessions. Provider-specific transfer details remain inside the adapter.

### 9.3 Completion and Verification

After transfer, the client signals completion. The server independently verifies:
- The expected object exists in the intended private storage location.
- The actual byte size is within policy.
- The object is bound to the correct upload intent.
- The object has not already been completed or consumed by another intent.
- The detected content signature and parsed structure meet policy.
- Required inspection and malware scanning have completed successfully.
- The asset has not expired, been revoked, or been marked for deletion.

Client-provided MIME type, filename, checksum, dimensions, duration, and completion status are hints only. Server-side validation is authoritative.

### 9.4 Lifecycle States

The logical lifecycle must support states equivalent to:

1. Requested
2. Upload Authorized
3. Uploading
4. Uploaded / Awaiting Verification
5. Quarantined
6. Validating
7. Processing
8. Ready
9. Rejected
10. Expired
11. Deletion Pending
12. Deleted
13. Recovery / Reconciliation Required

Exact state names and transitions are implementation decisions. Transitions must be explicit, validated, idempotent, auditable, and protected against invalid state changes.

An asset must not become downloadable or attachable to normal user-facing resources before the required validation and processing gates pass.

### 9.5 Abandoned and Duplicate Uploads

Expired intents and incomplete multipart uploads must be cleaned up safely. Repeated completion requests must be idempotent. A retry must not create duplicate logical assets or bypass validation.

Content-based deduplication may be considered later, but must not reveal whether another user or tenant already uploaded a particular private file. Cross-tenant deduplication must not create existence, timing, or access side channels.

---

## 10. Validation, Quarantine, and Safety Controls

All uploaded content is untrusted, regardless of source or user role.

Required controls include:
- Enforce server-side size and policy limits before accepting the transfer where possible, and verify again after transfer.
- Inspect file signatures and parse content using maintained, supported libraries.
- Do not trust file extensions or client-supplied Content-Type headers.
- Generate storage object keys and safe download filenames on the server.
- Keep unverified objects in private quarantine locations or equivalent restricted state.
- Scan for malware or suspicious content where required by risk and available tooling.
- Apply parser isolation, resource limits, timeouts, and memory/CPU ceilings.
- Protect against archive traversal, decompression bombs, excessive nesting, malformed media, parser exploits, and oversized metadata.
- Strip or control EXIF and other embedded metadata when required by privacy policy.
- Prevent active content from executing in the application origin.
- Set safe response Content-Type, Content-Disposition, and anti-sniffing headers.
- Do not allow arbitrary remote URL fetching without SSRF controls.
- Record validation outcomes without storing unnecessary sensitive content in logs.

A scanner or processor error is not a clean result. If a required safety check is unavailable, times out, or returns an indeterminate result, the asset remains restricted and may be retried or rejected according to policy.

Security scanning is not a guarantee that a file is harmless. High-risk processing must use isolation and defense in depth.

## 11. Media Processing and Derivatives

### 11.1 Asynchronous Processing

Potentially expensive processing must run asynchronously through the platform's approved job/queue capability. User-facing requests should not wait for long-running video transcoding, document preview generation, or other heavy work.

The system should support:
- Image resizing, orientation correction, and approved format conversion.
- Thumbnail and preview generation.
- Responsive image variants.
- Video probing, thumbnail extraction, and transcoding to supported delivery renditions.
- Audio normalization or preview generation where justified.
- Safe document preview generation for approved formats.
- Metadata extraction needed for platform behaviour.
- Future registered processors that satisfy the same security and contract requirements.

A processor must declare supported input/output formats, resource requirements, version, compatibility, and failure behaviour.

### 11.2 Processing Profiles

Processing profiles are versioned, allowlisted configurations. They may define output dimensions, quality bands, codecs, formats, metadata handling, and applicable use cases.

Profiles must not accept arbitrary executable commands or unbounded parameters from clients or module configuration.

### 11.3 Derivative Integrity

Each derivative must be linked to its source asset and processing profile/version. The system must track processing status, checksum or integrity evidence where appropriate, dimensions/duration where applicable, and storage reference.

A failed derivative must not corrupt or replace a valid original. Reprocessing must be idempotent and must not silently change a published asset's output without an auditable version transition.

### 11.4 Original and Derived Retention

Whether to retain originals, derivatives, intermediate files, and failed outputs is policy-driven. Retention must account for recovery, legal obligations, privacy, storage cost, and the source module's needs.

---

## 12. Asset Metadata and Relationships

The logical metadata model should support the following concepts without prescribing final table names or schema:

| Concept | Required information |
|---|---|
| Media asset | Opaque ID, owner identity, tenant context where applicable, category, lifecycle state, policy version, timestamps |
| Upload intent/session | Actor, module, purpose, target context, expiry, constraints, transfer state, idempotency reference |
| Binary object | Provider adapter, opaque object reference, byte size, detected format, integrity metadata, storage state |
| Derivative | Source asset, profile/version, output properties, processing state, object reference |
| Attachment relationship | Source module, resource reference, purpose/slot, relationship state, creation context |
| Access policy | Policy reference/version, visibility class, delivery constraints |
| Retention record | Retention class, expiry, hold state, deletion status, audit reference |
| Processing job | Job type, asset reference, processor/profile version, attempts, status, correlation ID |

Do not expose internal bucket names, object keys, provider credentials, or raw storage paths in public API responses.

A media asset may be attached to multiple resources only when the source module explicitly permits it and the access model remains unambiguous. Sharing one asset reference must not automatically broaden access to all resources or tenants that reference it.

Attachment creation and detachment must be authorized by the source module. Media and Storage validates the registered contract and maintains only the storage-side relationship needed for lifecycle and access enforcement.

## 13. Authorization and Delivery

### 13.1 Authorization Before Delivery

Every protected preview, download, stream, thumbnail, and derivative request must be authorized against the current resource state and access policy.

A valid media ID, signed URL, cached response, or previous successful access does not prove that access remains authorized.

The resource-owning module remains authoritative for business visibility and eligibility. Media and Storage applies storage policy and obtains or evaluates a trusted authorization decision through the defined contract.

### 13.2 Delivery Methods

The platform may use:
- Application-mediated delivery for cases requiring strict per-request control.
- Short-lived signed object URLs for eligible private objects.
- CDN-backed delivery for public or explicitly cacheable assets.
- Tokenized or signed CDN access for eligible restricted media.
- Range requests and streaming for supported media and providers.

The selected method must match the resource's access class, revocation requirements, privacy risk, and provider capabilities.

### 13.3 Signed URL Requirements

Signed URLs must be:
- Short-lived and narrowly scoped.
- Bound to the intended object and operation.
- Issued only after authorization.
- Protected from leakage through logs, analytics, referrer headers, and unnecessary third-party exposure.
- Regenerable after expiry.
- Treated as bearer capabilities until expiry.

A signed URL cannot provide immediate revocation after issuance unless the provider or delivery architecture supports a revocation mechanism. This limitation must be included in the access policy decision. Highly sensitive resources may require application-mediated delivery or another revocable mechanism.

### 13.4 CDN and Cache Rules

Cache behaviour must be determined by explicit media visibility and delivery policy, not inferred from file type or URL shape.

- Public immutable derivatives may use long-lived cache policies when their URLs are versioned and publication is approved.
- Private or tenant-restricted content must not be placed in a shared public cache.
- Authenticated or signed delivery must prevent cache-key confusion and cross-user leakage.
- Changes to visibility, ownership, publication, or deletion must trigger appropriate cache invalidation or version changes.
- CDN cache hits must not be treated as proof of current authorization.
- Sensitive query tokens must not be logged or exposed unnecessarily.

Detailed edge configuration belongs in Networking and CDN.

### 13.5 Download Names and Headers

Use safe generated filenames or sanitized display names. Prevent header injection, path disclosure, MIME confusion, and inline rendering of active content. The response policy must explicitly decide whether a supported file is previewed inline or downloaded as an attachment.

---

## 14. Privacy, Ownership, and Tenant Isolation

- Store only metadata required for operation, security, ownership, delivery, and documented product use.
- Keep personal and organizational files private unless the owning module explicitly publishes them.
- Bind upload intents and media relationships to trusted actor and tenant context.
- Never trust a tenant ID supplied by a client without server-side validation.
- Enforce tenant isolation across metadata queries, object references, signed URL issuance, processing jobs, caches, logs, exports, and administrative tools.
- Prevent cross-tenant object-key guessing and existence disclosure.
- Restrict staff and administrator access to private files by purpose, permission, and audit.
- Do not use private media for unrelated analytics, model training, or recommendations without an approved lawful purpose and required user controls.
- Treat filenames, embedded metadata, document contents, and image/video metadata as potentially sensitive.
- Support data export and deletion workflows through the relevant source domain and privacy policy.
- Preserve only records that must remain for documented legal, security, financial, or operational reasons, with access restrictions and retention review.

Media deletion must not erase an authoritative financial record or override a lawful retention requirement. Finance and relevant domain specifications govern such exceptions.

## 15. Deletion, Retention, and Legal Hold

Deletion is a coordinated lifecycle, not a single object-store request.

The system must distinguish:
- Removing an attachment from a business resource.
- Removing a media asset from active user access.
- Deleting original binary objects.
- Deleting generated derivatives and previews.
- Invalidating CDN or signed-delivery references where supported.
- Retaining restricted records or evidence under an approved legal/security hold.
- Expiring incomplete upload sessions and temporary processing outputs.

Deletion workflow requirements:
1. Validate requester authority and source-module lifecycle decision.
2. Mark the asset or relationship as deletion-pending and block new delivery as required.
3. Publish an idempotent deletion task/event.
4. Remove or invalidate derivatives and binary objects according to retention policy.
5. Reconcile provider results and retry transient failures.
6. Record completion, partial failure, or exception state.
7. Retain minimal tombstone/audit metadata needed to prevent accidental resurrection and prove lifecycle handling.

A successful database deletion must not be reported as complete if object deletion remains pending. Conversely, provider deletion must not be used to erase required audit or financial records.

Retention durations, user-visible grace periods, legal holds, and jurisdiction-specific obligations remain open and must be set by the appropriate owners.

## 16. Events and Cross-Module Integration

Media and Storage may publish versioned events or application notifications for meaningful lifecycle transitions, such as:
- Upload intent created, expired, or rejected.
- Object transfer completed and awaiting verification.
- Asset validation passed or failed.
- Processing started, completed, or failed.
- Asset became ready for approved use.
- Asset delivery policy or lifecycle changed.
- Deletion requested, completed, or requires reconciliation.

Events must contain stable identifiers and safe metadata only. Do not publish raw binary payloads, signed URLs, credentials, private filenames, or unnecessary personal data.

Requirements:
- Use an outbox or equivalent reliable publication pattern where required by the event architecture.
- Consumers must be idempotent and tolerate duplicate, delayed, and out-of-order delivery.
- Include event/schema version, event ID, occurrence time, source module, correlation/causation identifiers, and tenant context where appropriate.
- Do not use an event as a substitute for rechecking current authoritative state.
- Failed processing and deletion events must support bounded retries, dead-letter/reconciliation handling, and operational visibility.
- Never allow a stale event to restore deleted content or widen access.

Source modules must not assume that an upload event means an attachment was successfully authorized or published. The module must complete its own business workflow.

## 17. Search, Messaging, and Notification Integration

### 17.1 Search and Discovery

Search and Discovery may index approved descriptive metadata or authorized previews only when the source module registers the relevant provider contract. Search indexes remain derived and must not store private binary content unnecessarily.

Search result authorization must be revalidated by the source module. A search result, thumbnail, facet, count, or suggestion must not disclose a restricted media asset.

### 17.2 Messaging System

Messaging owns conversations, messages, participants, delivery/read state, and context-bound attachment eligibility. Media and Storage owns binary transfer, validation, derivatives, and delivery controls.

A media attachment in a message must be bound to the exact message/conversation context. Reusing the same participant pair in another module or resource does not grant access to the previous context's media.

Message deletion, conversation retention, and media deletion must follow coordinated ownership contracts; neither system may silently mutate the other's authoritative records.

### 17.3 Notification System

Notification System may reference approved media for notification presentation where required. It must not store authoritative copies of private binaries or use a media reference to bypass the source module's access decision.

Notification previews must avoid exposing private content through email, push, or browser notification channels unless the relevant privacy and delivery policy explicitly permits it.

## 18. Provider and Processor Adapter Architecture

### 18.1 Storage Adapter Contract

Provider-specific behaviour must be isolated behind a stable internal contract supporting the operations actually required by the platform, such as:
- Create or authorize a constrained upload.
- Inspect object existence and metadata.
- Read or stream an object.
- Create a short-lived scoped delivery grant.
- Delete an object.
- List/reconcile objects within a controlled prefix or namespace where supported.
- Initiate, complete, abort, and clean up multipart transfers where supported.

The contract must express provider capabilities and limitations rather than pretending every provider behaves identically.

### 18.2 Dynamic Provider Registration

Storage providers and processing adapters must be registered through validated manifests/configuration. Registration may declare supported operations, regions, size limits, multipart support, range delivery, signing capabilities, consistency behaviour, and adapter version.

Provider selection may be based on an approved routing policy such as environment, data class, region, media category, cost class, or availability. It must not be controlled by untrusted client input.

No provider is automatically trusted merely because it is registered. Credentials, scopes, encryption, residency, availability, cost, portability, and failure behaviour require review.

### 18.3 Failover and Migration

Provider failover, replication, and migration must be explicit workflows. A fallback provider must not silently receive data if it violates residency, privacy, security, or contractual requirements.

Migration must preserve stable media references, integrity checks, access policies, lifecycle state, and audit history. Verify destination objects before switching authoritative storage references. Keep rollback and reconciliation procedures.

Do not introduce multi-provider replication or automatic failover until recovery objectives, consistency behaviour, cost, and operational ownership are defined.

### 18.4 Provider Independence

Business modules must not import provider SDKs, construct bucket paths, or store provider-specific URLs as their canonical media references. Provider SDKs belong in the adapter boundary.

---

## 19. Reliability, Scalability, and Performance

The architecture must scale by separating transfer, metadata operations, asynchronous processing, and delivery workloads.

Design requirements:
- Use direct upload for eligible large transfers to avoid routing all binary bytes through application servers.
- Keep application API requests short and bounded.
- Process expensive media transformations asynchronously.
- Apply per-user, per-tenant, per-module, and global concurrency/resource controls where appropriate.
- Use bounded queues, backpressure, retry policies, and dead-letter/reconciliation handling.
- Make processing and deletion idempotent.
- Use provider-neutral object references and avoid synchronous cross-module database access.
- Paginate asset listings and bound metadata queries.
- Avoid loading binary payloads into application memory when streaming is available.
- Use CDN delivery for eligible content under explicit access/cache rules.
- Monitor provider throttling, request limits, storage growth, processing backlog, and delivery errors.
- Partition or shard metadata only when measured workload and database architecture justify it.

The long-term platform concurrency objective is not a media throughput guarantee. Media capacity must be modelled separately using expected upload volume, file-size distribution, concurrent transfers, processing CPU/GPU demand, derivative growth, download/stream traffic, geographic distribution, and retention.

No numeric throughput, latency, availability, or cost target is established by this document. Those targets require workload assumptions, provider evaluation, budgets, and representative load tests.

## 20. Quotas, Abuse Prevention, and Cost Governance

The platform must support configurable quotas and limits without hardcoding one permanent value for every user or module.

Policy may consider:
- Account state and verification.
- Subscription or entitlement where applicable.
- Tenant or organization policy.
- Module and upload purpose.
- Media category and actual byte size.
- Concurrent upload sessions and processing jobs.
- Daily or rolling transfer volume.
- Storage consumption and retained derivatives.
- Delivery bandwidth or request consumption where measurable.
- Abuse, fraud, or security risk signals.

Quota decisions must be transparent to the relevant user/admin experience and enforced server-side. A quota counter or analytics projection is not authoritative financial data.

Prevent abuse through rate limits, upload-intent expiry, concurrency caps, content validation, automated cleanup, suspicious activity detection, and administrative review.

Storage charges, egress, transcoding, scanning, and CDN delivery must be observable and attributable at an appropriate level. Cost allocation is operational reporting unless Finance explicitly defines a billable product or ledger workflow. Never create payable earnings or financial balances from raw storage telemetry.

No final quota, price, free tier, overage charge, or paid storage entitlement is defined here.

## 21. Administration and Governance

Authorized administrators may need controlled capabilities to:
- Review provider and processor health.
- Inspect upload and processing states.
- Retry or cancel eligible jobs.
- Review quarantined or rejected assets under a defined security/moderation workflow.
- Inspect storage usage and cost metrics.
- Manage policy and processing-profile versions.
- Initiate reconciliation or approved migration.
- Review deletion failures and retention exceptions.
- Suspend abusive upload activity or a compromised integration.

Administrative actions must be permission-controlled, scoped, audited, and protected against accidental bulk changes. Bulk operations require bounded execution, preview/dry-run where practical, and clear impact reporting.

Administrators must not gain unrestricted access to private user files merely because they have a general admin role. Sensitive file access requires a documented purpose and the appropriate elevated authorization.

## 22. Observability and Audit

Operational telemetry should include:
- Upload-intent creation, completion, expiry, and rejection rates.
- Transfer failures and provider response classes.
- Validation and scanning outcomes.
- Processing queue depth, wait time, duration, retries, and failures.
- Derivative generation and storage growth.
- Download/stream delivery latency and error rates.
- Signed grant issuance and policy-denial outcomes.
- Deletion backlog and reconciliation discrepancies.
- Provider availability, throttling, and request usage.
- Per-module/tenant usage aggregates where lawful and useful.

Audit records for sensitive operations should identify actor/service, action, asset reference, source context, outcome, timestamp, correlation ID, and relevant tenant context.

Never log raw file bytes, secrets, signed URLs, access tokens, private content, or unnecessary personal data. Logs and metrics must not become a side channel revealing private file names or existence.

SLOs, alert thresholds, log retention, and dashboards belong in Monitoring and Observability and must be based on agreed operational objectives.

## 23. Backup, Recovery, and Reconciliation

Object-store durability, versioning, replication, or provider availability is not a complete backup strategy.

Recovery design must cover:
- PostgreSQL metadata and attachment relationships.
- Original binary objects and required derivatives.
- Storage configuration and encryption/key dependencies.
- Provider account and credential recovery.
- Object-to-metadata consistency.
- Deletion tombstones and legal holds.
- Processing profile and adapter versions needed to reproduce derivatives.

The backup specification must decide which object classes are backed up, copied, versioned, or reproducible, and define recovery objectives. A second provider is not mandatory unless justified by risk, recovery objectives, and budget.

Reconciliation jobs should detect:
- Metadata references with missing objects.
- Orphaned objects without valid metadata or active upload intent.
- Incomplete multipart uploads.
- Derivatives with missing source or output objects.
- Objects whose lifecycle state conflicts with database state.
- Failed or delayed deletions.
- Stale processing jobs and duplicate event handling.

Reconciliation must be bounded, observable, idempotent, and incapable of making private content public. Restore tests must verify both metadata and binary-object access under the intended authorization model.

## 24. API and Contract Requirements

Exact endpoint names and final schemas are intentionally deferred to API Standards and Contracts.

The capability should expose versioned application contracts for:
- Requesting an upload intent.
- Inspecting upload-session state.
- Completing or aborting an upload.
- Retrieving asset metadata permitted to the caller.
- Creating or removing an authorized attachment relationship.
- Requesting a protected delivery grant or stream.
- Requesting deletion under source-module authority.
- Registering module policies and processing profiles.
- Receiving lifecycle status and operational outcomes.

Every operation must validate request schemas, identity, permission, resource scope, tenant context, policy version, and lifecycle state.

Contracts must use opaque identifiers, bounded pagination, idempotency keys where needed, consistent error semantics, and correlation identifiers. They must not expose provider credentials, raw object keys, or internal stack details.

Internal provider callbacks and webhooks must be authenticated, replay-resistant where applicable, validated, and safe to retry.

## 25. Data Integrity and Concurrency

- Use stable opaque identifiers for assets and upload sessions.
- Enforce unique intent completion and idempotency at the authoritative data boundary.
- Use optimistic concurrency or equivalent state-transition guards where concurrent updates are possible.
- Keep metadata changes transactional in PostgreSQL where appropriate.
- Use an outbox or equivalent for reliable lifecycle event publication.
- Treat object-store operations as external side effects requiring reconciliation, not as part of a PostgreSQL transaction.
- Never mark an asset Ready before all required validation and derivative gates complete.
- Never restore an asset solely from a delayed upload or processing event after deletion.
- Keep provider object references immutable or versioned; do not silently repoint a published asset to different bytes.
- Preserve integrity evidence for source objects and derivatives where required by policy.

## 26. Testing and Verification

Required test categories include:
- Unit tests for policy evaluation and lifecycle transitions.
- Contract tests for module registration and provider/processor adapters.
- Integration tests for upload intent, transfer completion, object inspection, and deletion.
- Authorization tests for private, public, tenant-scoped, and context-bound media.
- Cross-tenant isolation tests across APIs, jobs, caches, object references, and delivery.
- Validation tests for spoofed MIME types, malformed files, oversized files, archive abuse, and parser failures.
- Signed URL expiry, scope, leakage, and cache-isolation tests.
- Idempotency and duplicate/out-of-order event tests.
- Processing retry, timeout, resource-limit, and derivative-integrity tests.
- Deletion, retention, legal-hold, tombstone, and reconciliation tests.
- Provider outage, throttling, partial failure, and recovery tests.
- Load tests for concurrent uploads, large transfers, processing backlogs, and media delivery.
- Cost and quota enforcement tests.
- Accessibility and responsive client-flow tests for upload progress and failure recovery.

At minimum, verify that:
1. A user cannot upload to a resource they do not control.
2. A client cannot choose another user's or tenant's object key.
3. An uploaded object is not available before required validation succeeds.
4. Changing a filename or MIME header cannot bypass content detection.
5. A private media reference cannot be accessed by guessing its identifier.
6. A signed URL cannot access a different object or operation.
7. Revoked or expired access is rejected according to the documented delivery mechanism and its known revocation limits.
8. A search index, notification preview, or message reference cannot bypass source authorization.
9. Duplicate completion and processing events do not create inconsistent assets.
10. A deletion failure remains visible and is not reported as complete.
11. Module disablement does not silently erase stored data.
12. A provider outage does not expose private data or create false Ready states.
13. Cross-tenant access is denied across all relevant storage and delivery paths.
14. No secrets or private content appear in logs, analytics, or public responses.

A checklist item must not be marked complete without retained test or operational evidence.

## 27. Rollout and Migration Strategy

Implementation should proceed incrementally:
1. Define the provider-neutral metadata and adapter contracts.
2. Implement a minimal private upload lifecycle for one approved use case.
3. Add server-side validation, quarantine, and controlled delivery.
4. Add module registration and policy-driven use cases.
5. Add asynchronous processing and derivatives where required.
6. Add lifecycle events, deletion, retention, and reconciliation.
7. Add CDN delivery only for approved access classes.
8. Add additional media categories, providers, and processors only after contract and security validation.
9. Validate performance, recovery, cost, and operational ownership before broad rollout.

Migration from a legacy or module-specific file store must inventory source ownership, visibility, metadata, references, retention, and access behaviour. Preserve stable references where possible, verify copied objects, and use a controlled cutover with rollback. Do not bulk-copy private files into a public bucket or weaken authorization to simplify migration.

## 28. Acceptance Criteria

The capability is not production-ready until applicable criteria are verified:

- [ ] Media and Storage is logically independent from business modules and the Application Shell.
- [ ] Module and provider integration uses validated, versioned contracts.
- [ ] No permanent hardcoded module or media-purpose list is required.
- [ ] Upload intents are authenticated, authorized, scoped, constrained, and time-limited.
- [ ] Binary storage is private by default and separate from authoritative metadata.
- [ ] File content is validated server-side and untrusted uploads are quarantined.
- [ ] Required scanning and processing gates fail closed.
- [ ] Resource-level authorization is checked before protected delivery.
- [ ] Signed URL and CDN cache limitations are documented and tested.
- [ ] Tenant isolation is verified across metadata, objects, jobs, caches, and delivery.
- [ ] Processing and lifecycle events are idempotent and observable.
- [ ] Deletion, retention, legal hold, and reconciliation workflows are tested.
- [ ] Provider credentials are isolated in server-side adapters and secrets management.
- [ ] Backup and restore cover the required metadata and binary objects.
- [ ] Administrative actions are scoped and audited.
- [ ] Performance, cost, security, and recovery tests use representative workloads.
- [ ] No unsupported scale, security, compliance, or availability claim is made.

## 29. Open Decisions

The following decisions remain open and must be resolved in this specification or a linked Architecture Decision Record:

1. Initial object-storage provider and region strategy; Cloudflare R2 remains a proposal from Infrastructure.
2. Provider adapter contract details and required capability matrix.
3. Initial allowed media formats and categories for launch.
4. Initial upload size, duration, dimensions, page, and archive limits.
5. Initial module use cases and attachment contract registration process.
6. Upload-intent and signed transfer mechanism for each selected provider.
7. Resumable/multipart upload requirements and thresholds.
8. Malware scanning, content inspection, and parser-isolation implementation.
9. Initial image/video/audio/document processing profiles and supported output formats.
10. Processor execution environment and resource isolation.
11. CDN provider, private-media delivery model, cache policy, and revocation requirements.
12. Retention periods, deletion grace periods, legal holds, and user deletion semantics.
13. Backup coverage, object recovery objectives, and whether a second provider is justified.
14. User, tenant, module, and plan quota values and enforcement windows.
15. Media metadata classification, EXIF handling, and privacy requirements.
16. Whether any content-based deduplication is needed and how privacy side channels are prevented.
17. Operational SLOs, alert thresholds, cost allocation, and usage reporting.
18. Initial event contracts, outbox implementation, and reconciliation schedule.
19. Administrative review and exceptional-access workflow for quarantined/private files.
20. Jurisdiction-specific data residency, copyright, privacy, and retention requirements.

No numeric quota, fee, retention duration, provider commitment, or service-level target is approved by this draft.

## 30. References

These references inform design review; they do not establish provider approval or compliance.

1. [OWASP File Upload Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/File_Upload_Cheat_Sheet.html) — upload validation, storage isolation, and safe handling.
2. [OWASP Server-Side Request Forgery Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Server_Side_Request_Forgery_Prevention_Cheat_Sheet.html) — controls for features that retrieve remote resources.
3. [Amazon S3 User Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html) — object-storage concepts and API behaviour; provider-neutral architecture must not assume every S3-compatible implementation is identical.
4. [Cloudflare R2 Documentation](https://developers.cloudflare.com/r2/) — proposed provider reference; capabilities and terms must be revalidated before selection.
5. [OWASP Application Security Verification Standard](https://owasp.org/www-project-application-security-verification-standard/) — application-security verification reference.

---

**End of Specification**
