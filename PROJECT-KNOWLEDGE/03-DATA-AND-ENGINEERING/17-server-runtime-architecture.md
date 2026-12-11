<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৭ | Preserved verbatim -->

১৭. সার্ভার ও রানটাইম আর্কিটেকচার
১৭.১ নির্বাচিত Production Baseline (Phase 0/1)
একটিই বাস্তবায়নযোগ্য baseline: pnpm workspace + Turborepo monorepo; TypeScript strict; Next.js web/PWA; NestJS + Fastify modular monolith; Prisma + Prisma Migrate; PostgreSQL major 18 (GCP Cloud SQL); Cloudflare edge; GKE Standard regional Delhi (asia-south2) target; private Google Cloud Storage; managed Identity Platform; Terraform + GitHub Actions + Artifact Registry; OpenTelemetry → GCP managed Logging/Monitoring/Trace। যাচাইকৃত version pin ও upgrade rule §৩৭.১-এ।
Redis/Memorystore, Go/Python service, pgvector, OpenSearch, Temporal, ClickHouse, Kafka/NATS, self-hosted analytics/observability, Argo CD, React Native ও media vendor Phase 0/1 dependency নয়। কোনোটি চালুর আগে use case, owner, measurable evidence, acceptance test, budget/security impact ও ADR অনুমোদিত হবে; শুধু Port নাম থাকা মানে adapter/service deploy নয়।
Production-এর আগে Delhi region/zone/quota availability, Cloud SQL version/tier, Cloudflare/GCP edge path, Dhaka RTT, data-transfer/cost এবং failover/restore load-test evidence দিয়ে যাচাই করুন; এগুলো design choice বা service SLA থেকে app capacity guarantee হয় না।
১৭.২ Edge, Gateway ও Fallback
Production path: Cloudflare DNS/CDN/WAF → GKE Gateway API (GKE controller) → Google Cloud external Application Load Balancer → stateless Next.js/NestJS workloads। এই path-এ আলাদা Nginx/Envoy gateway deploy নয়। Nginx কেবল আলাদা single-VM prototype/fallback-এর জন্য; এটি নির্বাচিত production ingress নয়। GKE-managed node image ব্যবহার হবে; Ubuntu VM baseline নয়।
১৭.৩ কোন কাজ কোথায় চলবে?

Workload
Runtime / where it runs
Decision
Web / SSR
Node.js LTS container; Kubernetes Deployment
Next.js; stateless; CDN for public/static assets.
Core API
Node.js LTS container; separate Kubernetes Deployment
NestJS + Fastify modular monolith; horizontal pods; bounded DB pool.
Async jobs
Optional worker Deployment/pool only when a distinct background workload exists
NestJS worker when needed; PostgreSQL outbox first, GCP Pub/Sub when decoupling is needed; Temporal/Go/Python only after measured complexity or performance need.
State / data
Private GCP data services, separate from app nodes
Cloud SQL for PostgreSQL (asia-south2, private IP, regional HA) + private Cloud Storage; Pub/Sub managed only when used. Memorystore, OpenSearch, pgvector, Temporal and ClickHouse are deferred until their workload/metrics justify them.


১৭.৪ Autoscale কীভাবে হবে?

Target
Starting rule
How it scales / guardrail
Web + API pods
HPA policy only after load-test; replica bounds, CPU target and any custom metric are TBD, evidence-based release configuration—not approved values in this document
Use only load-tested metrics; configure topology spread across eligible approved zones; SRE/Finance approve capacity cap before production.
Worker pods
No worker deployment until a distinct workload exists; then derive replica bounds, concurrency and scaling metric from a load test, worker SLO and approved budget; no KEDA dependency.
Use CPU only if it predicts the worker bottleneck; add Pub/Sub backlog/oldest-message-age only when the approved worker SLO requires it; set retry/concurrency caps and alert thresholds from evidence.
Kubernetes nodes
Node count, pool types and autoscaler bounds remain TBD until zone/quota checks, representative load tests and budget approval; add a separate workload pool only when that workload is deployed.
GKE Cluster Autoscaler adds nodes for unschedulable Pods; safe drain before scale-in; cap max by CPU quota/budget.
PostgreSQL
Cloud SQL regional HA; no HPA
Cloud SQL resize/read replica only on measured CPU, I/O, pool wait and replica lag; cap connections.


১৭.৫ Production guardrail
Workloads-এ readiness, graceful shutdown ও topology spread থাকবে। GKE regional control-plane SLA হলো provider-এর service-specific শর্ত—deployment sign-off-এ বর্তমান scope/terms যাচাই করুন; এটি application uptime guarantee নয়। Cloud SQL regional HA, zone/quota support, all-in GKE/VM/Cloud SQL/LB/egress/observability price, Dhaka RTT, load test, failover ও restore drill production-পূর্ব evidence gate; কোনো fixed total cost, app-capacity বা app-SLO figure এখানে অনুমান করা হয়নি।
১৭.৬ Official references
GKE Gateway API / Load Balancer: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/gateway-api
Autoscaling (HPA, GKE Cluster Autoscaler): https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/ ; https://docs.cloud.google.com/kubernetes-engine/docs/how-to/cluster-autoscaler
GCP service references: Pub/Sub https://docs.cloud.google.com/pubsub/docs/overview ; Identity Platform https://docs.cloud.google.com/identity-platform/docs ; Cloud Monitoring https://docs.cloud.google.com/monitoring/docs/collect-metrics-overview
Regional GKE / C4 machine family / Delhi zones: https://docs.cloud.google.com/kubernetes-engine/docs/concepts/regional-clusters ; https://docs.cloud.google.com/compute/docs/general-purpose-machines ; https://docs.cloud.google.com/compute/docs/regions-zones
Cloud SQL HA: https://docs.cloud.google.com/sql/docs/postgres/high-availability ; GKE pricing/SLA: https://cloud.google.com/kubernetes-engine/pricing ; Ingress-NGINX retirement: https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/
