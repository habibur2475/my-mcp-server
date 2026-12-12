# Networking and CDN Specification

**Document ID:** INF-03  
**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Owner:** Platform / Infrastructure  
**Last Updated:** 2026-12-12

**Related Documents:** [Project Overview](../01-PROJECT-FOUNDATION/01-Project-Overview.md) · [System Architecture](../02-PROJECT-ARCHITECTURE/01-system-architecture.md) · [Technology Stack](../02-PROJECT-ARCHITECTURE/02-technology-stack.md) · [Infrastructure](../02-PROJECT-ARCHITECTURE/03-infrastructure.md) · [Server and Runtime](01-server-and-runtime.md) · [Caching and Queues](02-caching-and-queues.md) · [Media and Storage](../03-PLATFORM-CORE/06-media-and-storage.md) · [Security Architecture](../07-SECURITY-AND-ADMIN/01-security-architecture.md) · [Backup and Disaster Recovery](06-backup-and-disaster-recovery.md)

---

## 1. Purpose

This document defines the target network, DNS, edge-delivery, CDN, and origin-protection architecture for the Unified Digital Ecosystem.

It establishes how public traffic reaches the application, how static and media assets are delivered, how private origins and internal services are protected, and how network-level security and availability are managed.

This is a target specification. It does not claim that a provider, domain, network topology, configuration, or production service has been purchased, provisioned, deployed, or tested.

Detailed runtime, application security, media ownership, caching implementation, deployment, and observability requirements remain in their respective specifications.

## 2. Design Principles

1. **Secure by default:** Public exposure is limited to explicitly approved entry points.
2. **Layered protection:** DNS, edge controls, origin controls, application security, and authorization provide complementary protections.
3. **Private origins:** Application origins and internal dependencies must not be directly reachable from the public internet unless explicitly required.
4. **Correct content delivery:** Public assets may be cached; personalized, private, authenticated, and sensitive responses must not enter shared public caches.
5. **Provider-neutral design:** Keep application configuration portable where practical and isolate provider-specific edge integrations.
6. **Least privilege:** Network routes, firewall rules, service identities, and storage permissions allow only required access.
7. **Measured performance:** CDN, routing, and connection optimizations must be validated using representative traffic and regional measurements.
8. **Graceful degradation:** Edge or provider failures must have documented detection, impact, and recovery procedures.
9. **No premature topology:** Do not require multi-region networking, a service mesh, Kubernetes ingress, or multiple proxies without a documented need.
10. **Explicit ownership:** DNS zones, domains, certificates, edge policies, origin configuration, and emergency changes must have accountable owners.

## 3. Provider Position and Open Decisions

Cloudflare is the proposed edge provider for DNS, CDN, WAF, and traffic protection, subject to technical, security, legal, cost, and operational evaluation.

No DNS registrar, authoritative DNS provider, CDN plan, WAF product, load balancer, reverse proxy, hosting provider, network topology, or production domain is approved by this document.

Cloudflare R2 is the intended object-storage direction in the current project architecture. Selecting R2 does not by itself decide how application origins, public asset domains, DNS, or CDN caching will be configured.

Before production adoption, evaluate:

- DNS and CDN availability in required user regions.
- DDoS and WAF capabilities, limits, and plan dependencies.
- TLS modes, certificate lifecycle, and origin authentication options.
- Cache behaviour and purge/invalidation controls.
- WebSocket and long-lived connection support where needed.
- R2 custom-domain and private-object delivery requirements.
- Data processing, privacy, jurisdiction, and contractual requirements.
- Pricing, usage limits, support, portability, and operational ownership.

Record material provider and topology choices in an Architecture Decision Record (ADR).

## 4. Logical Network Architecture

The intended logical traffic path is:

```text
Browser / Mobile PWA / API Client
              |
              v
       Public DNS Resolution
              |
              v
    Edge Network (if approved)
    - TLS termination
    - DDoS protection
    - WAF / traffic rules
    - CDN cache for eligible content
              |
              v
       Controlled Origin Entry
       - Load balancer / proxy
       - Origin access restrictions
              |
       +------+----------------+
       |                       |
       v                       v
   Next.js Web             NestJS Core API
                               |
                     Private application network
                               |
                 +-------------+-------------+
                 |             |             |
                 v             v             v
             PostgreSQL   Workers/services  R2 adapter
             (private)     (private)       (outbound API)
```

This diagram describes logical responsibilities only. It does not require separate physical networks, a particular cloud product, or a specific number of proxies or application instances.

Requirements:

- Only approved public entry points may accept internet traffic.
- PostgreSQL, internal workers, management interfaces, and private service endpoints remain private.
- Outbound access from application workloads must be controlled according to workload requirements.
- Security groups, firewall rules, network policies, or equivalent controls must deny access by default where supported.
- Public and private traffic paths must be documented and tested.
- The application must not trust client-supplied network headers unless they are inserted by a configured trusted proxy.

## 5. DNS and Domain Management

### 5.1 Domain Ownership

- Register production domains through an approved registrar and an organization-controlled account.
- Keep domain ownership and recovery contacts under authorized organizational control.
- Enable registrar account MFA and domain transfer protection where available.
- Use role-based access and named administrators; avoid shared personal accounts.
- Maintain a verified inventory of registered domains, subdomains, DNS zones, owners, expiry dates, and renewal arrangements.
- Keep registrar access separate from routine application administration.
- Document emergency access and domain-recovery procedures.

The final production domain and registrar are open decisions.

### 5.2 DNS Configuration

- Maintain DNS records through a controlled and auditable process.
- Document the purpose and owner of each production record.
- Use the minimum required record types and targets.
- Avoid exposing internal hostnames, private addresses, or infrastructure details in public DNS.
- Set TTL values according to operational needs and expected change frequency; do not use one arbitrary TTL for every record.
- Validate DNS changes in a non-production context where practical.
- Check for stale records and remove records that are no longer required.
- Restrict who can create, modify, or delete production DNS records.

DNSSEC should be evaluated and enabled where the registrar, authoritative DNS provider, and operational process support reliable key management and rollover. Do not claim DNSSEC protection unless its chain of trust is correctly configured and externally validated.

### 5.3 DNS Change Safety

Every material production DNS change must include:

- Requested change and business reason.
- Authorized reviewer.
- Expected propagation and TTL impact.
- Validation procedure.
- Rollback or recovery procedure.
- Change record and timestamp.

Avoid deleting or replacing records until dependent services and certificate validations have been checked.

## 6. TLS and HTTPS

All public application traffic must use HTTPS.

Requirements:

- Redirect HTTP requests to HTTPS using a controlled, tested policy.
- Use valid certificates for every public hostname.
- Automate certificate issuance and renewal where supported.
- Monitor certificate expiry and renewal failures.
- Disable obsolete TLS protocol versions and weak cipher configurations according to current security guidance and provider capabilities.
- Protect certificate private keys and API credentials as secrets.
- Do not place private keys in source control, client bundles, logs, or ordinary documentation.
- Use secure cookies and appropriate security headers for browser sessions.
- Ensure internal service encryption is applied according to the sensitivity and trust boundary of the traffic.

When TLS terminates at an edge provider, the edge-to-origin connection must also be encrypted and authenticated. Do not use a mode that permits unencrypted or unauthenticated origin connections in production.

The exact TLS mode, certificate authority, minimum protocol policy, and origin-authentication mechanism remain provider-dependent decisions and must be recorded before production release.

## 7. CDN and Content Delivery

### 7.1 Eligible Content

The CDN may deliver content that is intentionally public and safe to share across users, such as:

- Versioned frontend build assets.
- Public images and thumbnails.
- Publicly published media.
- Public fonts, icons, and other static assets.
- Other explicitly approved public resources.

Use immutable, content-hashed asset names for build artifacts where practical. Apply cache headers consistent with the asset's mutability and release process.

### 7.2 Content That Must Not Be Publicly Cached

Shared public caching must be disabled for:

- Authenticated API responses.
- User-specific feeds, dashboards, profiles, or recommendations unless a formally reviewed public-cache design proves they are non-personalized.
- Private messages and notifications.
- Wallet, payment, order, employment, identity, and other sensitive records.
- Private learning resources or paid content.
- Private user uploads and signed private downloads.
- Responses containing session-specific or authorization-dependent data.
- Any response whose cache safety has not been established.

Use appropriate response directives, such as `Cache-Control: private` or `no-store`, according to the sensitivity and reuse requirements. A CDN rule must not override application privacy requirements.

### 7.3 Cache Key and Variation

For cacheable content:

- Define the cache key deliberately.
- Include only the query parameters and request attributes that affect the representation.
- Avoid varying on unnecessary cookies or headers.
- Do not ignore authorization-related variation when it affects access.
- Prevent cache-key normalization from merging distinct protected resources.
- Test query-string, cookie, language, device, and content-encoding behaviour where relevant.

Never solve cache fragmentation by removing security-relevant inputs from the cache key.

### 7.4 Purge and Invalidation

- Prefer versioned URLs for immutable assets.
- Define purge procedures for mutable public assets.
- Restrict purge privileges.
- Audit manual and automated purge operations.
- Ensure deployments do not leave users with incompatible stale frontend assets.
- Do not rely on CDN purge as a substitute for application-level authorization or data deletion.

Application data caching and invalidation rules are owned by the Caching and Queues specification. CDN caching must remain consistent with those rules.

## 8. WAF, DDoS, and Automated Traffic Protection

Use an edge WAF and DDoS protection capability where supported by the selected provider and approved service plan.

Security requirements:

- Apply managed protections and narrowly scoped custom rules based on observed application behaviour.
- Protect login, registration, password recovery, search, public submission, upload initiation, and other abuse-prone endpoints.
- Use rate limits based on endpoint risk, identity, and trusted network signals where appropriate.
- Avoid relying only on IP address limits because legitimate users may share networks and attackers may distribute traffic.
- Apply stricter controls to sensitive or expensive operations.
- Challenge or block suspicious automated traffic using proportionate rules.
- Monitor false positives and provide a controlled exception process.
- Keep emergency block rules reviewable, time-bounded where appropriate, and auditable.
- Do not expose administrative or internal endpoints merely to make them reachable through the edge.

Edge protection is not a replacement for backend authorization, application-level validation, fraud controls, or abuse monitoring.

Do not assume that a provider's free or selected plan includes every WAF, bot-management, rate-limiting, or DDoS feature. Verify the exact product capability and limits before adoption.

## 9. Origin Protection and Load Balancing

### 9.1 Origin Access

- Restrict origin ingress to approved edge or trusted network sources where technically supported.
- Prefer authenticated origin connections or equivalent origin-verification controls.
- Prevent direct-origin access from bypassing WAF, rate limits, and other required edge controls.
- Do not publish origin IP addresses or internal hostnames unnecessarily.
- Remove obsolete origin allow-list entries and temporary firewall exceptions.
- Keep database and internal service ports inaccessible from public networks.
- Ensure health and diagnostic endpoints expose no sensitive information.

If the hosting provider cannot enforce edge-only ingress, document the residual risk and apply compensating controls. Do not treat an obscured origin address as sufficient protection.

### 9.2 Reverse Proxy and Load Balancing

The selected hosting environment may provide a managed load balancer, reverse proxy, ingress layer, or equivalent service.

Requirements:

- Forward traffic only to healthy, approved application instances.
- Define connection, request, idle, and upstream timeouts appropriate to each workload.
- Apply request-body and header-size limits.
- Preserve the original scheme and client address only through explicitly trusted proxy metadata.
- Configure trusted proxy ranges or provider-specific trust settings.
- Reject malformed or conflicting forwarded-header chains.
- Avoid unbounded connection queues and uncontrolled retries.
- Ensure load-balancer health checks are lightweight and do not trigger expensive business operations.
- Define graceful draining during deployments and instance replacement.

Do not add a separate Nginx, ingress controller, or service mesh if the selected platform already provides the required functionality.

### 9.3 Client IP Handling

The application must not accept arbitrary `X-Forwarded-For`, `Forwarded`, or similar headers as authoritative client identity.

Only configured trusted proxies may supply client address metadata. The application and edge configuration must agree on the trusted proxy chain.

Client IP addresses are security signals, not user identity or proof of location. Apply privacy, retention, and access controls to network-derived data.

## 10. API, WebSocket, and Long-Lived Connections

- Route application APIs through documented public entry points.
- Apply request-size limits, timeouts, rate limits, and authentication at the appropriate layers.
- Keep internal service-to-service APIs private unless a reviewed external integration requires exposure.
- Use explicit CORS allow-lists for browser clients; never use wildcard origins with credentialed requests.
- Validate the Origin header where relevant, but do not treat it as authentication.
- Support WebSocket or other long-lived connections only when a documented product feature requires them.
- Verify edge, proxy, and hosting support for connection upgrades, idle timeouts, maximum duration, and concurrent connections.
- Authenticate connection establishment and revalidate authorization for sensitive actions.
- Define reconnect, heartbeat, backpressure, and graceful-disconnect behaviour.
- Do not assume that ordinary HTTP cache rules or request timeouts apply unchanged to WebSocket traffic.

Real-time messaging and event-delivery semantics belong to their owning platform and messaging specifications. This document covers only the network path and transport constraints.

## 11. R2 and Media Delivery

Cloudflare R2 is the intended primary object-storage direction, subject to the project's approval process.

Requirements:

- Keep private buckets and private objects non-public by default.
- Use server-side authorization before issuing upload or download permissions.
- Use short-lived, narrowly scoped signed URLs or an authenticated delivery mechanism for private objects.
- Validate object ownership, access scope, content type, size, and lifecycle before granting access.
- Keep storage credentials and signing secrets on trusted server-side workloads.
- Do not embed R2 access keys or privileged storage credentials in browser code.
- Use a dedicated public delivery hostname only for content intentionally classified as public.
- Apply CDN caching only to public objects with an explicit visibility and cache policy.
- Ensure private object URLs cannot be reused by unauthorized users beyond their intended scope and lifetime.
- Define object deletion, cache invalidation, and URL revocation behaviour.
- Avoid exposing raw storage endpoints when a controlled custom-domain or application delivery path is required.

The Media and Storage specification owns object metadata, upload workflows, media processing, ownership, and authorization. The Backup and Disaster Recovery specification owns backup and restoration requirements.

Before enabling public delivery, verify the exact R2 custom-domain configuration, access model, cache behaviour, and security implications for the selected deployment. Do not assume that a bucket is private or public based only on its URL format.

## 12. CORS and Browser-Facing Network Policy

CORS is a browser-enforced cross-origin access policy; it is not a firewall and does not replace server-side authorization.

Requirements:

- Maintain explicit allowed origins for each environment.
- Use the minimum required methods and request headers.
- Allow credentials only for explicitly trusted origins and compatible response headers.
- Do not combine credentialed requests with wildcard origins.
- Keep development origins out of production allow-lists.
- Validate preflight behaviour for required API methods and headers.
- Review CORS changes alongside frontend domain and authentication changes.
- Avoid broad origin patterns that unintentionally trust unrelated subdomains.

Configure security headers in the appropriate application or edge layer, with one documented source of truth. At minimum, evaluate HSTS, Content Security Policy, frame restrictions, MIME-sniffing protection, Referrer Policy, and Permissions Policy against actual application requirements.

Do not apply a restrictive header policy without testing required application features and integrations.

## 13. Network Segmentation and Egress

Network segmentation must reflect actual trust boundaries and provider capabilities.

- Public entry points are separated from private application and data services.
- Database access is limited to approved application and operational identities.
- Worker and internal service access is limited to required dependencies.
- Administrative access uses approved identity controls and secure management paths.
- Production and non-production environments use separate credentials and appropriate network isolation.
- Outbound connections are limited to required destinations and protocols where practical.
- External integrations use authenticated, encrypted connections.
- DNS, time synchronization, certificate validation, and required provider endpoints must remain available to dependent workloads.

Do not create many subnets, network appliances, or complex routing layers without an operational or security requirement. Document the chosen topology and its effective access rules.

## 14. Network Resilience and Failure Handling

Production network dependencies must have defined failure behaviour.

Consider failures involving:

- Authoritative DNS or registrar access.
- Edge provider or CDN availability.
- TLS certificate issuance or renewal.
- Origin connectivity and load balancer health.
- Application origin overload.
- R2 or other external storage connectivity.
- WebSocket connection interruptions.
- Network congestion or regional routing issues.

Requirements:

- Define health indicators and alert ownership for critical network paths.
- Document provider status and escalation channels.
- Avoid unsafe automatic failover to an unverified origin.
- Ensure failover does not bypass TLS, authentication, WAF, or privacy controls.
- Use bounded retries and backoff for transient network failures.
- Make application behaviour explicit when media, API, or real-time services are temporarily unavailable.
- Document DNS and edge configuration recovery steps.
- Test critical recovery procedures in a controlled environment.

Multi-provider or multi-region failover is not a first-release requirement by default. Introduce it only after a documented availability objective, threat analysis, operational design, and cost evaluation.

Detailed recovery objectives and backup procedures remain in Backup and Disaster Recovery.

## 15. Monitoring, Logging, and Audit

Network and edge operations must produce sufficient telemetry to detect service degradation and security events.

Monitor, where supported:

- DNS resolution failures and unexpected record changes.
- TLS certificate validity and renewal status.
- Edge request volume, latency, cache status, and error rates.
- WAF actions, rate-limit events, and DDoS signals.
- Origin reachability, health checks, and upstream errors.
- Load-balancer connection and response behaviour.
- WebSocket connection failures and abnormal disconnect rates.
- Public asset delivery failures.
- R2 access errors and unexpected public-access changes.

Requirements:

- Send relevant telemetry to the approved centralized observability system.
- Correlate edge request identifiers with application logs where safe and supported.
- Redact authorization headers, cookies, signed URLs, tokens, and sensitive query parameters.
- Restrict access to security logs and administrative audit trails.
- Define retention and deletion periods according to approved privacy and security policy.
- Alert on actionable conditions, not every transient event.
- Record production DNS, TLS, WAF, firewall, and origin-access changes.

Exact dashboards, SLOs, alert thresholds, and log pipelines belong to Monitoring and Observability and must be based on operational evidence.

## 16. Change Management and Operational Controls

Changes to production DNS, certificates, edge rules, cache policies, WAF, firewall rules, load balancing, and origin routing must follow controlled change management.

Every material change must have:

1. A documented reason and scope.
2. An authorized change owner and reviewer.
3. An impact and security assessment.
4. A validation plan.
5. A rollback or recovery procedure.
6. A record of the applied configuration and result.

Additional requirements:

- Prefer version-controlled configuration or Infrastructure as Code when supported and justified.
- Protect deployment and provider credentials.
- Require review for high-impact security and routing changes.
- Test edge and cache rules against representative public and private routes.
- Review emergency changes after service restoration.
- Remove temporary rules and credentials when no longer needed.
- Keep a recoverable record of critical DNS and edge configuration.

The detailed deployment pipeline and Infrastructure as Code workflow belong to Deployment and CI/CD.

## 17. Security and Acceptance Criteria

The networking and CDN design is ready for detailed implementation review when:

- Public domains and DNS ownership are documented.
- Production DNS access is restricted and auditable.
- HTTPS is enforced on all public application entry points.
- Certificate issuance, renewal, and expiry monitoring are defined.
- Edge-to-origin traffic is encrypted and authenticated.
- Origin access cannot bypass required edge protections, or residual risks are documented with compensating controls.
- PostgreSQL and internal service endpoints are not publicly exposed.
- Public and private content have distinct, tested caching policies.
- Authenticated and sensitive responses cannot be served from shared public caches.
- WAF, DDoS, and abuse controls are scoped to actual application risks and provider capabilities.
- Trusted proxy and client-IP handling are configured safely.
- CORS and browser security headers are reviewed and tested.
- R2 public/private delivery rules preserve object authorization.
- Network and edge changes are auditable and recoverable.
- Monitoring, alert ownership, and incident procedures are defined.
- Critical network failure and recovery scenarios have been tested before production acceptance.

Passing this checklist does not itself establish production readiness. Implementation evidence, security testing, operational review, and explicit approval are required.

## 18. Open Decisions

The following decisions remain open and must not be treated as selected:

| Decision | Current position | Required evaluation |
|---|---|---|
| Production domain and registrar | Not selected | Ownership, recovery, cost, and operational control |
| Authoritative DNS provider | Cloudflare proposed for evaluation | DNSSEC, availability, access control, and portability |
| CDN and edge provider | Cloudflare proposed for evaluation | Regional performance, cache controls, security features, plan limits, and cost |
| WAF and bot protection plan | Not selected | Required controls, false-positive handling, and pricing |
| TLS certificate strategy | Not selected | Automated issuance, renewal, origin authentication, and key handling |
| Application origin hosting | Not selected | Network isolation, load balancing, health checks, and provider support |
| Reverse proxy / ingress | Not selected | Managed capability versus separately operated proxy |
| Public media hostname | Not selected | R2 custom-domain model, privacy, and cache policy |
| WebSocket edge configuration | Workload-dependent | Product requirement, connection limits, timeouts, and regional behaviour |
| Network topology | Logical boundaries defined only | Hosting provider capabilities and workload/security analysis |
| Multi-region or multi-provider failover | Not required by default | Approved availability objectives, complexity, and cost |

Any final selection must be recorded through the project's decision process and reflected in the relevant infrastructure and security documents.

## 19. Related Specifications and Scope Boundaries

| Related specification | Owns |
|---|---|
| Infrastructure | Provider evaluation, environments, high-level topology, and infrastructure governance |
| Server and Runtime | Application runtime, compute, deployment boundaries, and process lifecycle |
| Caching and Queues | Application cache, queue, job, retry, and event-delivery behaviour |
| Security Architecture | Security policy, threat model, authorization, privacy, and security verification |
| Media and Storage | Object ownership, uploads, metadata, processing, and media authorization |
| Backup and Disaster Recovery | Backup, restoration, recovery objectives, and recovery exercises |
| Deployment and CI/CD | Build, deployment, configuration promotion, and rollback automation |
| Monitoring and Observability | Telemetry pipelines, dashboards, SLOs, alerts, and incident visibility |

This document does not define application authorization rules, database schemas, business workflows, detailed media-processing logic, or a specific cloud deployment topology.

---

**Document state:** Draft — pending technical review and explicit approval.  
**Implementation state:** Not assessed by this document.
