<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২৪ | Preserved verbatim -->

২৪. Ports & Adapters — যেকোনো টুল বা সার্ভার সহজে বদলানো
মূল ধারণা: Business Logic সরাসরি storage, search, queue বা payment provider SDK-এ বাঁধা থাকবে না; ব্যবহৃত integration-ই Port/Adapter-এর পেছনে রাখুন। MVP-তে অকার্যকর provider adapter বা multi-cloud abstraction বানাবেন না; provider বদলাতে হলে Config/ADR দিয়ে adapter পাল্টান।
packages/ports/        # SearchPort, StoragePort, QueuePort, PaymentPort, EmailPort ...
packages/adapters/
   search-postgres/  # OpenSearch adapter later only if search SLO fails
   storage-gcs/  # selected GCP object-store adapter
   payment-provider/  # one launch-market-verified provider only
   queue-pubsub/  # add only when async events are used
# selection:  SEARCH_PROVIDER=postgres_fts  STORAGE_PROVIDER=gcs  QUEUE_PROVIDER=pubsub (শুধু ব্যবহৃত হলে)
নিয়মসমূহ:
প্রতিটি Port-এর একটি Contract Test Suite; নতুন Adapter সব টেস্ট পাস না করলে মার্জ হবে না।
Domain Model-এ ভেন্ডরের টাইপ/ID লিক করবে না; নিজস্ব externalId ফিল্ড।
Data Source of Truth = PostgreSQL। Search/Cache/Analytics সব Rebuildable Projection — যেকোনো সময় Outbox/Events থেকে নতুন করে বানানো যায়।
Managed cloud service (Cloud SQL, GCS, Pub/Sub, Identity Platform) ব্যবহার করা যাবে—এগুলো নির্বাচিত GCP deployment-এর অংশ; security, cost, backup ও exit/adapter plan নথিভুক্ত থাকবে।
ক্ষমতা
ডিফল্ট
বিকল্প
সুইচ করার পদ্ধতি
Search
PostgreSQL full-text v1
OpenSearch/Elasticsearch/Meilisearch only if PostgreSQL search SLO fails
নতুন Index তৈরি → Outbox Replay → Shadow Query তুলনা → Alias Flip
Object Storage
Google Cloud Storage
S3/R2/MinIO only if portability requirement justifies a change
Sync (rclone) + Dual-read → Write Flip → Old Bucket Retire
Cloud/Server
GKE Standard regional (Delhi/asia-south2) — initial target
AWS EKS, Azure AKS, self-managed Kubernetes
Portable images + IaC; Gateway/LB controller migrate, then staged DNS cutover
Database
GCP Cloud SQL PostgreSQL (managed, asia-south2 production target)
অন্য Provider/Self-host
Logical Replication → Read-only Cutover → Promote
Queue
GCP Pub/Sub on need
NATS/Kafka/SQS only if Pub/Sub or portability requirement fails
Dual-publish → Consumer Migrate → Old Retire
Payment
PaymentPort provider TBD
Market-eligible global/local providers after legal and payout checks
Routing Table (Country/Currency অনুযায়ী) — কোড নয়, Config
Email/SMS
One email/SMS provider per channel after delivery tests
Postmark, Vonage ইত্যাদি
Fallback only when delivery SLO and second-provider economics justify it
Flags/Auth/Analytics
Identity Platform (Auth); simple DB/config flags; analytics deferred
OIDC-compatible IdP; OpenFeature/analytics provider later if justified
SDK Standard (OpenFeature, OIDC)
