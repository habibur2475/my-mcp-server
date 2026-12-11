<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৮ | Preserved verbatim -->

১৮. API ডিজাইন
স্টাইল: REST (OpenAPI 3.1) /api/v1/<module>/<resource>; Realtime = WebSocket/SSE; Cursor-based Pagination; Consistent Error Format { code, message, details, traceId }।
Versioning: /v1, /v2 — ব্রেকিং চেঞ্জ শুধু নতুন ভার্সনে।
Validation: Shared Schema (zod) — Frontend ও Backend একই নিয়ম।
Idempotency-Key হেডার (Payment, Order, Apply); Rate Limit ইউজার/IP/Endpoint ভিত্তিক।
Internal কমিউনিকেশন: Go/Python service extraction কেবল পরে; synchronous contract হলে HTTP/gRPC, asynchronous domain event হলে GCP Pub/Sub; Frontend → শুধু API Gateway।
Caching Headers: ETag, Cache-Control; Next.js Server Component Cache + TanStack Query Stale-while-revalidate।
