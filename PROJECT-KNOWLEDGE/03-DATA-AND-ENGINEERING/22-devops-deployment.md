<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২২ | Preserved verbatim -->

২২. DevOps ও ডিপ্লয়মেন্ট
Environment: Local (Docker Compose) → Dev → Staging → Production; Infrastructure as Code (Terraform)।
CI/CD (GitHub Actions): Lint → Test → Build → Scan → Deploy; Turborepo Cache; Affected-only Build।
Deploy: Kubernetes, Blue/Green বা Canary, Auto Rollback, Horizontal Pod Autoscaler।
Monitoring: OpenTelemetry instrumentation → GCP Cloud Logging, Cloud Monitoring, Cloud Trace ও Error Reporting; alert routing/config প্রথমে managed GCP tooling-এ। Self-hosted Loki/Prometheus/Grafana/Tempo বা Sentry কেবল operational gap প্রমাণিত হলে।
শুরুর সাশ্রয়ী সেটআপ: Docker Compose + একটি VPS/Managed Postgres কেবল prototype বা ঘোষিত availability-risk-সহ early launch-এর জন্য; production target GKE Standard regional (Delhi) + private Cloud SQL regional HA (§17)।
