<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২০ | Preserved verbatim -->

২০. পারফরম্যান্স ও রিলায়েবিলিটি
Frontend: Server Components, Streaming, Route-level Code Splitting, Image Optimization, Font Subsetting (বাংলা), Virtualized List, Prefetch, Service Worker Cache।
Backend: PostgreSQL query/pool ঠিক রাখা, Batch/Bulk Query, N+1 প্রতিরোধ, Circuit Breaker, Retry with Backoff, Graceful Degradation। Redis cache/job queue কেবল profiling বা async use case প্রমাণিত হলে; GCP Pub/Sub managed event bus প্রয়োজনে।
Approved application SLO/load targets: TBD. Values in earlier drafts were hypotheses, not guarantees; Product + SRE must define each user-journey target, region, percentile/window, error budget and load profile from user needs, Dhaka RTT and representative tests, then record owner, evidence and approval before production।
Backup/DR: PITR + encrypted snapshots/retention per approved service-specific RPO/RTO; restore/failover drills before production and on a cadence approved by the service owner; no RPO/RTO value is assumed here।
