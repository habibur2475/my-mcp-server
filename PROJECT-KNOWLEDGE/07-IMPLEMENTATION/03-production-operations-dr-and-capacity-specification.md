# Production Operations, Disaster Recovery and Capacity Specification

**Status:** Operational requirements documented; all numeric SLO/RPO/RTO/capacity/budget targets remain OPEN pending business-impact analysis, measurement and approval.  
**Sources:** uploaded Documentation v4.0 (1).pdf Sections 17, 20–22, 37.12–37.15 and 37.21.  
**Architecture baseline:** GCP-first; regional GKE Standard target, private Cloud SQL regional HA, GCS, Cloudflare edge, Terraform, GitHub Actions, Artifact Registry, OpenTelemetry and GCP managed observability. Verify current provider capability, regional availability, quotas, pricing and terms before provisioning.

## 1. Operational principles

- Production readiness is proven by tests, restore drills, capacity evidence, security review and named approval—not by architecture diagrams.
- No application SLO, peak RPS, concurrency, active-user target, node count, Cloud SQL tier, monthly budget, unit cost, RPO or RTO is approved in the source.
- Do not convert earlier aspirational user/concurrency goals into capacity guarantees.
- Add Redis, OpenSearch, ClickHouse, Temporal, Pub/Sub, separate Go/Python services, extra worker pools or self-hosted observability only after measured need, cost/security/privacy comparison and ADR.
- Cloud budget alerts are warning controls, not guaranteed spend caps.
- No cross-region replication or backup copy until counsel-approved residency and data-transfer analysis passes.

## 2. Environment and deployment model

Environments: Local (Docker Compose) → Dev → Staging → Production.

Infrastructure and delivery:
- Terraform is the infrastructure-as-code source.
- GitHub Actions pipeline: lint → test → build → scan → deploy.
- Turborepo cache and affected-only builds where applicable.
- Artifact Registry stores deployable artifacts; record immutable image digest and provenance.
- GKE deployment uses readiness, graceful shutdown, topology spread and approved health checks.
- Blue/Green or Canary rollout and Horizontal Pod Autoscaler are available strategies; actual thresholds/caps require load and budget evidence.
- Cloudflare is the selected edge/CDN/WAF layer; GKE Gateway API and Google Cloud load-balancer behavior must be validated against the deployed controller and current provider docs.
- OpenTelemetry feeds GCP Cloud Logging, Monitoring, Trace and Error Reporting. Self-hosted Loki/Prometheus/Grafana/Tempo or Sentry are later options only when a demonstrated operational gap exists.

### Deployment acceptance sequence

1. Domain owner reviews PR and contracts.
2. CI gates pass.
3. Deploy to Dev and run smoke/integration checks.
4. Deploy to Staging.
5. Run expand migration, backfill and validation with production-like anonymized data.
6. Keep feature flag OFF.
7. Obtain release approvals.
8. Canary/controlled rollout.
9. Watch service-specific dashboards, alerts and error budget.
10. Owner sign-off, then enable feature flag.
11. Keep kill switch and rollback path ready.

No production money feature before Finance + Security + Legal/provider approval. Rejections/waivers require owner, reason, expiry/review date and evidence.

## 3. Observability contract

Every service/module operation must define:
- Service/module name and owner.
- Request/trace/correlation propagation.
- Structured logs with severity and safe context.
- Metrics for request volume, latency distribution, errors, saturation and business outcomes.
- Distributed traces across API, database and approved provider boundaries.
- Dashboard and alert owner, runbook link and escalation path.
- Data classification/redaction policy for logs, traces and metrics.
- Retention and access controls.

Never log tokens, passwords, MFA secrets, payment credentials, raw identity documents, full webhook bodies or unnecessary PII. Avoid high-cardinality metric labels containing user/resource IDs.

### Minimum operational signals

| Area | Signals to define | Owner |
|---|---|---|
| API | Request rate, latency percentiles, status/error rate, saturation, route-level dependency failures | API/Platform |
| PostgreSQL | CPU, memory, I/O, connection/pool wait, slow queries, locks, replication/HA health, storage growth | DB/SRE |
| GKE | Pod readiness/restarts, node pressure, scheduling, autoscaler events, rollout health | Platform/SRE |
| Outbox/events | Oldest unpublished age, publish failures, consumer lag, dedupe conflicts, poison events | Domain + SRE |
| Media | Upload failures, scan queue age, processing errors, storage/egress and CDN errors | Media/Storage |
| Identity | Sign-in failures, MFA/recovery failures, provider latency/outage, revocation propagation | Security |
| Payments/Wallet | Pending/unknown provider outcomes, ledger invariant failures, reconciliation breaks, payout/refund states | Finance/Wallet |
| Notifications | Queued/delivered/failed counts, provider errors, bounce/suppression, backlog age | Comms/Ops |
| Ads | Fill, spend, billing mismatch, hide/report, invalid traffic; only after approval | Ads/Finance |
| Product journeys | Success/failure and latency for sign-in, publish, checkout, apply, download, payout (if enabled) | Product + domain owner |

Thresholds, windows, alert routing and paging policies must be approved from measured baselines and business impact; no numeric thresholds are invented here.

## 4. SLO and error-budget specification

For each critical user journey/service, define:
- User-visible service indicator (availability, latency, correctness or freshness).
- Numerator/denominator and eligible request definition.
- Percentile/window and measurement location/region.
- Dependency exclusions and maintenance treatment.
- Error budget and release policy when budget is exhausted.
- Owner, approval date and dashboard.
- Representative load/failure test evidence.

SLOs must be derived from user needs, launch region, Dhaka RTT, provider dependencies and measured tests. Provider SLA is not an application SLO. No SLO target is approved until Product + SRE sign.

## 5. Capacity and load model

Before setting HPA/node/DB caps, collect:
- Launch cohort and growth scenarios.
- Burst and peak windows.
- Per-route reads/writes and request mix.
- Concurrent sessions and hot-key distribution.
- Payload/media sizes; upload/download mix.
- Data growth, retention/deletion and backup volume.
- Region and measured Dhaka RTT.
- Third-party quotas and rate limits.
- Failover headroom and degraded-mode requirements.
- Expected admin/background workload.

Evidence:
- k6 workload profile.
- Production-like data distribution, safely anonymized.
- Quota/zone availability checks.
- CPU, memory, DB connection wait, I/O, latency, errors and queue backlog observations.
- Saturation and recovery behavior under failure.
- Cost measured for the tested profile.

Do not extrapolate capacity from a single synthetic test or a marketing concurrency figure.

## 6. FinOps and unit economics

Cost model must include:
- Regional GKE management, node VMs, disks and network.
- Cloud SQL compute, storage, backup, HA and network.
- GCS stored bytes, operations, retrieval and egress.
- External load balancer and Cloudflare plan/egress.
- Identity Platform MAU/phone authentication.
- Email/SMS/push providers.
- Pub/Sub only if enabled.
- Logs/traces/metrics retention.
- Support and third-party service fees.

Ownership:
- Finance sets approved monthly ceiling and alert thresholds.
- Platform/SRE owns service estimates, labels, allocation and forecast.
- Product approves unit economics (cost per active user/order/download/notification).
- Re-price with the official provider calculator at procurement and major architecture changes.

No monthly budget, price, user unit cost or spend cap is approved in this document.

## 7. Per-service disaster-recovery register

Every service must complete the following fields: service/data class, owner, dependencies, backup/replication method, restore point, target RPO/RTO, region/residency constraint, failover steps, validation query, communication plan, rollback path, drill date/result and approver.

| Service/data | Required recovery approach from source | Current state / evidence needed |
|---|---|---|
| Cloud SQL source of truth | PITR, encrypted backups, regional HA, restore/consistency drill | OPEN — owner sets RPO/RTO from business impact; prove restore and consistency |
| GCS media/documents | Object version/delete recovery, checksum and retention; cross-region only after legal/cost review | OPEN — prove object recovery and retention behavior |
| Identity Platform + identity mapping | Provider config export/recovery, admin access and account-mapping restore | OPEN — test provider recovery and mapping restore |
| GKE/Terraform/Artifact Registry | IaC rebuild, signed image/digest and secret restore | OPEN — prove clean-environment rebuild and secret access |
| Outbox/Pub/Sub if enabled | Replay from durable outbox, dedupe and DLQ runbook | CONDITIONAL — only if Pub/Sub is enabled; prove replay and duplicate safety |
| Payments/Wallet/provider callbacks | Ledger continuity, provider statement reconciliation, webhook replay/duplicate safety | OPEN/BLOCKED for real money — Finance approval and reconciliation drill |
| Search/analytics/feed projections | Rebuild from PostgreSQL/outbox; no source-of-truth loss | OPEN — prove full rebuild and freshness recovery |
| Notification provider | Queued/delivered/failed reconciliation and provider outage fallback | OPEN — prove fallback and duplicate-safe delivery |

A service is not DR-ready until restore/failover test evidence and a named approver are attached. No RPO/RTO target is invented.

## 8. Backup, restore and data integrity

- Backup encryption and access are least-privilege.
- Backup retention is set by data classification, business impact and counsel-approved residency/retention policy.
- PITR and encrypted snapshots must be tested, not merely configured.
- Restore validation checks referential integrity, ledger balance invariants, outbox/inbox consistency, object checksums and application-level invariants.
- Restore drills record start/end, recovery point, observed data loss, validation result, defects and approver.
- Cross-region copy is blocked until residency and transfer review.
- Backups are not a substitute for deletion/legal-hold orchestration; the policy must define how deleted data expires from backup cycles where applicable.

## 9. Incident response

Incident workflow:
1. Declare incident owner/lead and classify impact.
2. Contain without exposing secrets: revoke credentials/sessions, disable affected feature/provider/flag, isolate workload where needed.
3. Preserve sanitized evidence and timeline.
4. Determine affected users, data, systems and financial entries.
5. Restore/verify source of truth.
6. Legal/Privacy decides any regulator/user/provider notice and applicable deadline from current evidence.
7. Communicate through approved channel.
8. Reconcile financial impact and customer state.
9. Conduct post-incident review with corrective owner, due date and regression test.

Before production, approve:
- Severity definitions and escalation matrix.
- On-call and contact tree.
- Incident lead and decision authority.
- Provider escalation contacts.
- Evidence handling and access.
- Customer communication templates.
- Security/legal notification decision process.
- Tabletop schedule and follow-up process.

No response-time or notification deadline is invented.

## 10. Rollback and forward-fix

A release rollback plan must explicitly cover:
- Application/image rollback by immutable artifact digest.
- Feature flag/global kill switch.
- Consumer pause, durable queue/outbox replay and deduplication.
- Database backward compatibility during mixed-version rollout.
- Backfill checkpoint and data repair.
- Provider operation uncertainty and reconciliation.
- User communication and support handling.
- Financial compensating entries where needed.

Database recovery uses forward-compatible migration/fix and compensating entries, never destructive deletion of posted ledger/history. Never assume app rollback can reverse an external provider action.

## 11. Security operations baseline

- Data classes: public, internal, confidential and restricted.
- Map every field to purpose, access role, encryption, retention, export/delete and audit need.
- Secrets via Secret Manager and Workload Identity; GitHub OIDC federation; no long-lived cloud keys.
- Least-privilege IAM, MFA for staff and short-lived privileged access.
- Dependency, secret, SAST/DAST and container scans.
- Input/output validation, upload quarantine and safe logging.
- Threat model covers account takeover, cross-tenant IDOR, privilege delegation, webhook replay, double spend, fraudulent payout, malicious upload, spam/scam, data exfiltration and admin compromise.
- Penetration testing and bug bounty are later controls only after scope and ownership are approved.

## 12. Production-readiness checklist

- [ ] Named service/product/security/operations owners.
- [ ] Approved scope, route/page contracts and permissions.
- [ ] Data classification, privacy/legal/provider gates.
- [ ] Reviewed schema and migration; staging rehearsal and recovery plan.
- [ ] CI quality/security/contract tests pass.
- [ ] Authorization, IDOR, idempotency, retry and failure tests pass.
- [ ] Dashboards, alerts, trace/log redaction and runbooks exist.
- [ ] SLO and load profile signed; load evidence attached.
- [ ] Backup/restore and service DR drill pass.
- [ ] Incident/tabletop and escalation path approved.
- [ ] Cost model and budget owner approval.
- [ ] Feature flags/kill switch and rollback tested.
- [ ] Product, domain Engineering, Security, SRE, Finance and Legal/Privacy sign-offs recorded as applicable.

## 13. Open decisions

| ID | Decision | Owner | Evidence required |
|---|---|---|---|
| OPS-001 | Application SLOs and error budgets | Product + SRE | User-journey definition, representative measurements and signed targets |
| OPS-002 | Per-service RPO/RTO | Service owner + SRE + Legal/Privacy | Business-impact analysis, residency, restore/failover drills |
| OPS-003 | Launch load profile and capacity | Product + Platform/SRE | k6 workload, data distribution, quota/zone and saturation evidence |
| OPS-004 | Monthly budget and unit economics | Finance + Product + Platform | Current provider pricing, cost model and unit-cost approval |
| OPS-005 | Incident severity/on-call/notification | Security + Legal + SRE | Contact tree, policy, counsel-reviewed deadlines and tabletop |
| OPS-006 | GKE/Cloud SQL topology and regional availability | Platform/SRE | Current provider documentation, quotas, pricing, RTT and failover evidence |
| OPS-007 | Optional infrastructure activation | Engineering + SRE | Measured need, cost/security/privacy review and ADR |
| OPS-008 | Backup retention and cross-region copy | Privacy/Legal + Data/SRE | Data classification, residency and deletion/legal-hold review |

**Current conclusion:** The operational model, capacity evidence requirements, FinOps categories, per-service DR register, incident flow, rollback and production gate are documented. Numeric targets, current provider pricing/quotas, actual test results, contact details and approvals remain OPEN. This document does not claim production readiness.
