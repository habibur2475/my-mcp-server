<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৬ | Preserved verbatim -->

১৬. ডাটাবেস ডিজাইন (PostgreSQL)
১৬.১ নকশার লক্ষ্য ও বাস্তব সীমা
এই নকশা হলো প্ল্যাটফর্মের logical source-of-truth schema ও scale path; এটি একটি PostgreSQL সার্ভারেই বিলিয়ন concurrent request চলবে—এমন প্রতিশ্রুতি নয়। §২০-এর approved SLO/load target এখনো TBD; আগের draft-এর সংখ্যা অনুমান ছিল, measured capacity বা contractual guarantee নয়। Product/SRE-কে user journey, region, test profile, owner, evidence ও approval নথিভুক্ত করতে হবে। Registered/active user, peak ও average RPS, read/write mix, burst/hot-key distribution, storage growth, region, retention, RPO/RTO ও p99 target এখনো নির্দিষ্ট করতে হবে; তাই node/shard সংখ্যা বা capacity guarantee বানিয়ে বলা যাবে না।
প্রথম ধাপে HA PostgreSQL cluster-এর ভেতরে module-owned schema দিয়ে শুরু; load বাড়লে পৃথক bounded-context database, তারপর logical shard-এ ভাগ হবে। Query path ও ownership এখন থেকেই shard-ready, কিন্তু প্রমাণের আগে service/database fan-out নয়।
১৬.২ কোন ডেটা কোন স্টোরে থাকবে
PostgreSQL: identity, product, order, wallet ledger, subscription, workflow state ও অন্যান্য transactional source of truth।
Redis/Valkey: Phase 0/1-এ নয়। Read pressure, rate-limit, feed projection বা leaderboard-এর measured need এলে managed Memorystore যোগ করুন; cache হারালেও PostgreSQL থেকে rebuild হতে হবে।
GCP Pub/Sub: প্রথম decoupled async event use case এলে transactional outbox-এর সঙ্গে ব্যবহার; at-least-once delivery ধরে consumer-এ deduplication/idempotency। Phase 0-তে broker deploy বাধ্যতামূলক নয়।
Search: v1-তে PostgreSQL full-text; relevance, filtering বা volume-এর search SLO না মিললে OpenSearch-এ rebuildable projection যোগ করুন; canonical record PostgreSQL-এ থাকবে।
ClickHouse: Phase 0/1-এ নয়; high-volume impression/click/reading analytics-এর storage/queries PostgreSQL SLO-তে প্রভাব ফেললে পরে যোগ করুন। অপ্রয়োজনীয় raw event DB-তে রাখবেন না।
Google Cloud Storage: private bucket-এ encrypted media/document object, signed upload/download URL; PostgreSQL-এ metadata, object key, checksum ও access state। KYC object-এর access/retention আলাদা policy-তে নিয়ন্ত্রণ করুন।
Temporal: প্রথমে PostgreSQL state machine + outbox; payment/payout/moderation/media-এর দীর্ঘ retryable workflow জটিল ও failure-prone হলে durable workflow engine হিসেবে পরে মূল্যায়ন করুন। Ledger-এর বিকল্প নয়।
১৬.৩ সাধারণ column, ID ও type নিয়ম
নিচের table list-এ ID = UUID, TS = TIMESTAMPTZ; যেখানে common field পুনরাবৃত্তি হয়নি সেখানে mutable entity-তে created_at TS NOT NULL এবং updated_at TS NOT NULL থাকবে। Append-only table-এ occurred_at/created_at থাকবে; deleted_at শুধু পুনরুদ্ধারযোগ্য user-content-এ, ledger/audit/event-এ নয়। version INT optimistic update-এর জন্য প্রয়োজনমতো।
UUIDv7 business entity-র distributed ID হতে পারে; ID-তে PII/অর্থপূর্ণ তথ্য encode নয়। UUIDv7-কে shard key ধরে নেবেন না। Range-sharded/high-ingest table-এ high-order monotonic key hot range করতে পারে; shard/distribution key আগে, time/ID পরে রাখুন এবং benchmark করুন।
User-owned row-তে owner_user_id, organization/store-owned row-তে tenant_id/organization_id/store_id; একই query scope-এ থাকা table একই shard key দিয়ে co-locate হবে।
সময় UTC-তে TIMESTAMPTZ; money = amount_minor BIGINT + currency_code CHAR(3), floating point নয়; percentage/commission integer basis point (fee_bps); FX rate-এর জন্য NUMERIC।
Core relation column normalised; JSONB শুধু bounded/flexible metadata-তে, যেটি সাধারণত filter/join/sort করা হয় না। v1-তে full-text search PostgreSQL-এ; query/relevance/volume SLO না মিললে OpenSearch যোগ হবে।
Status TEXT + CHECK/lookup table এবং versioned migration; mutable PostgreSQL ENUM দিয়ে release আটকে রাখবেন না।
Foreign key একই module-owned schema ও একই shard-এর ভেতরে। অন্য schema/module/shard-এর row-তে FK নয়—একই PostgreSQL cluster-এ থাকলেও; public API/event/reference ID ব্যবহার। Sensitivity boundary-র জন্য private_data আলাদা schema, আলাদা role/grant-সহ।
Credential/token raw value নয়—hash/encrypted/tokenized reference। Secret, card PAN/CVV বা raw bank credential PostgreSQL-এ রাখা যাবে না।
১৬.৪ Schema ownership ও প্রধান table catalog
নিচের তালিকা বর্তমান ৮টি module এবং platform-wide identity, finance, ads, trust/support-এর baseline logical schema। প্রতিটি table-এর PK এবং মূল UNIQUE/CHECK boundary স্পষ্ট; একই schema ও shard-এর local entity reference-এ FK migration-এ যোগ হবে, তবে append-only snapshot/projection/retention-sensitive reference-এ relation contract অনুযায়ী ID-reference থাকতে পারে। Cross-schema reference কোনো FK নয়। Common timestamps উপরের নিয়মে প্রযোজ্য। প্রথম matrixটি schema-navigation quick index; critical write/read entity-গুলোর field ও constraint matrixটি এর পর, আর পূর্ণ table catalog ১৬.৫–১৬.১১-তে। API contract, privacy law ও actual query access-pattern অনুমোদনের পর migration-এ final constraint স্থির হবে।

Schema / owner
Core entities / canonical tables
Scale, partition & read-path notes
identity
users, profiles, user_emails, auth_identities, organizations, roles, permissions, preferences
User-owned key = user_id; global username/email uniqueness needs a directory or reservation mechanism once identity is sharded.
private_data
kyc_cases, kyc_documents
Separate grants/encryption and retention; store encrypted object references, not document bytes.
social
posts, comments, reactions, follow edges, friendships, stories, groups, conversations, messages
User/content reads by user_id; chat routes by conversation_id and uses time buckets; feed is an async read projection, not a giant graph join.
quiz
quizzes, versions, questions, options, attempts, answers, badges, leaderboard_projection
Transactional attempts/answers stay in PostgreSQL; leaderboard can be a rebuildable Redis/ClickHouse projection.
forum
categories, threads, replies, votes, tags, reputation_events, reports
Keyset pages by category/thread and activity time; moderation events remain auditable.
commerce
stores, products, variants, inventory balances/reservations, carts, checkout, orders, payment intents, shipments, returns, reviews
Store/order transaction scope; reserve inventory atomically; multi-store checkout fans out to per-store orders.
jobs
companies, job_listings, applications, resumes, skills, interviews, gigs, contracts, milestones
Company/applicant access paths in PostgreSQL; PostgreSQL full-text v1; geo/relevance search SLO না মিললে measured need + ADR-এর পর rebuildable OpenSearch projection।
stock_media
assets/versions/files, licenses, purchases, download grants, submissions, collections, royalty accruals
Binary files in GCS; catalog/rights in PostgreSQL; raw download/impression events are not a Phase 0/1 data store—choose retention/event sink only after volume, privacy and cost review।
blog
publications, posts/versions, series, topics, comments, reactions, bookmarks, subscriptions, newsletter issues, earning snapshots
Author/publication ownership; reading events in ClickHouse; earnings snapshot is not the financial authority.
wallet
accounts, ledger_transactions, ledger_entries, balance_projections, payouts
ACID double-entry append-only ledger; account/currency scope; reconcile projections against ledger.
billing
plans, subscriptions, invoices/lines, entitlement_grants, fee_rules, tax_profiles
Owner-scoped subscription/invoice data; retain invoice snapshots and effective-dated rules.
ads
advertisers, campaigns, ad_sets, ads, ad_reviews, budget_reservations
Campaign/budget/settlement state in PostgreSQL; impression/click/view events use the approved outbox/event pipeline, with a warehouse only after measured volume/privacy need and ADR।
growth
referral_codes, referrals, affiliate_accounts, affiliate_commissions
Enforce idempotent source/reward uniqueness; payable amounts settle through wallet ledger.
support
tickets, ticket_messages, ticket_events
Ticket-scoped chronological reads; enforce staff visibility and retention rules.
trust_safety
reports, moderation_cases, case_events, appeals
Strict least-privilege access; append-only case history and audited decisions.
platform
media_assets, notifications, audit_logs, outbox_events, inbox_dedup, idempotency_keys, feature_flags, module_registry, config_entries, shard_directory
Partition only high-volume time-series tables; media bytes in object storage; use logical-shard routing rather than host modulo.
tools module
No shared tools schema by default; each tool's persistent state belongs to its owning module or an explicitly named schema
Avoid a catch-all schema; define owner, retention, query pattern and migration contract before adding a table.


Critical entity
Primary / unique key
Key columns & invariants
Hot-path / scale handling
identity.users
PK(id)
username_key UNIQUE; display_name, status, home_region, locale, created_at, updated_at, deleted_at, version
UUIDv7 identifier; shard by user_id; globally unique username needs identity-directory coordination after sharding.
identity.user_emails
PK(id); UNIQUE(email_normalized)
user_id, verified_at, is_primary, created_at
Normalize before write; global email uniqueness must be coordinated, not app pre-check only.
social.posts
PK(id)
author_id, group_id, body_text/body_json, visibility, status, published_at, created_at, updated_at, deleted_at, version
Published author/time partial index; feed fan-out projection, with high-follower authors handled by pull/merge.
social.follow_edges
PK(follower_id,followee_id)
status, created_at; CHECK(follower_id <> followee_id)
Canonical edge for follow list; follow_edges_in is an idempotent reverse read projection.
social.messages
PK(conversation_id,bucket_start,message_id)
sender_id, kind, body_text, reply_to_message_id, status, created_at, edited_at, deleted_at
Route by conversation_id; time bucket and partition pruning for recent history; use cursor pagination.
commerce.orders
PK(id)
checkout_id, store_id, buyer_id, status, currency_code, subtotal/tax/shipping/total, placed_at, created_at, updated_at
One order per store in multi-store checkout; separate buyer/store history indexes and ACID order transitions.
commerce.inventory_balances
PK(store_id,warehouse_id,variant_id)
on_hand_qty, reserved_qty, version, updated_at; CHECK quantities >= 0
Reserve with conditional atomic update + idempotent reservation row; avoid oversell and hot-row retries.
commerce.payment_intents
PK(id); UNIQUE(provider,idempotency_key)
order_id, provider_intent_ref, amount_minor, currency_code, status, idempotency_key, created_at, updated_at
Provider calls outside DB transaction; persist retry key; no card PAN/CVV in platform database.
wallet.ledger_transactions
PK(id); UNIQUE(idempotency_scope,idempotency_key)
reference_type, reference_id, status, created_at, posted_at, reversal_of
Idempotent posting; posted transaction immutable; correct errors with a reversal, not edits.
wallet.ledger_entries
PK(entry_id)
transaction_id, account_id, side, amount_minor, currency_code, created_at, reversal_of_entry_id; amount > 0
Append-only double entry; debit=credit per transaction/currency before posting; reconcile projections.
wallet.balance_projections
PK(account_id)
available_minor, pending_minor, reserved_minor, version, updated_at
Derived cache/projection only; rebuild and reconcile from the ledger.
platform.outbox_events
PK(created_at,event_id)
aggregate_type/id/version, event_type, schema_version, payload_json, published_at, attempt_count, next_attempt_at
Commit in same transaction as aggregate; at-least-once relay + consumer inbox dedupe; time partition only when needed.
platform.notifications
PK(created_at,id)
recipient_id, type, entity_type/id, payload_json, read_at, expires_at
Recipient/time keyset reads; partial unread index; consider time partition + retention when volume justifies.
platform.audit_logs
PK(occurred_at,event_id)
tenant_id, actor_id, action, target_type/id, correlation_id, details_json
Append-only, time-partitioned retention; keep secrets and unnecessary PII out of audit payload.
platform.idempotency_keys
PK(scope,key)
request_hash, status, response_ref, created_at, expires_at
Same key + different request hash => reject; TTL/cleanup policy is explicit and auditable.
billing.subscriptions
PK(id)
owner_user_id OR owner_organization_id, plan_id, status, current_period_start/end, cancel_at, provider_subscription_ref
CHECK exactly one owner; index owner/status/period for entitlement and renewal reads.

১৬.৫ identity, access control ও private_data
identity.users: id UUID PK, username_key TEXT UNIQUE, display_name TEXT, status TEXT, home_region CHAR(2), locale TEXT, created_at TS, updated_at TS, deleted_at TS NULL, version INT।
identity.profiles: user_id UUID PK/FK, bio TEXT, avatar_media_id UUID NULL, cover_media_id UUID NULL, visibility TEXT, website_url TEXT NULL, updated_at TS।
identity.user_emails: id UUID PK, user_id UUID FK, email_normalized TEXT UNIQUE, verified_at TS NULL, is_primary BOOL, created_at TS। Email normalise করে lowercase/trim করুন; username/email global uniqueness shard করলে account directory/uniqueness service বা reservation table দরকার—application-only pre-check race-safe নয়।
identity.auth_identities: id UUID PK, user_id UUID FK, provider_code TEXT, provider_subject TEXT, email_snapshot TEXT NULL, linked_at TS, revoked_at TS NULL; UNIQUE(provider_code, provider_subject)।
Credentials/password/MFA/refresh session Google Cloud Identity Platform-এ managed; password hash, MFA secret বা refresh token app database-এ নয়। identity.auth_identities-এ শুধু internal user_id ↔ provider subject mapping রাখা হবে।
নিজস্ব refresh-token/session table নয়। Provider session revoke করতে Identity Platform controls ব্যবহার করুন; প্রয়োজন হলে token ছাড়া security/session audit event সংরক্ষণ করুন।
identity.devices: id UUID PK, user_id UUID, client_type TEXT, push_token_ciphertext BYTEA NULL, last_seen_at TS, revoked_at TS NULL।
identity.user_preferences: user_id UUID PK/FK, timezone TEXT, locale TEXT, privacy_settings JSONB, notification_settings JSONB, updated_at TS।
identity.organizations: id UUID PK, owner_user_id UUID, slug TEXT, name TEXT, status TEXT, home_region CHAR(2), created_at TS; UNIQUE(home_region, slug)।
identity.organization_members: organization_id UUID, user_id UUID, role_code TEXT, status TEXT, joined_at TS; PK(organization_id,user_id)।
identity.roles: id UUID PK, organization_id UUID NULL, scope_type TEXT, code TEXT, name TEXT, status TEXT; UNIQUE(organization_id,code) WHERE organization_id IS NOT NULL; UNIQUE(code) WHERE organization_id IS NULL।
identity.permissions: permission_code TEXT PK, module TEXT, resource TEXT, action TEXT। identity.role_permissions: PK(role_id,permission_code), permission_code TEXT FK। identity.role_assignments: id UUID PK, user_id UUID, role_id UUID, scope_type TEXT, scope_id UUID NULL, granted_by UUID, starts_at TS, expires_at TS NULL, revoked_at TS NULL।
private_data.kyc_cases: id UUID PK, user_id UUID, provider TEXT, country_code CHAR(2), status TEXT, submitted_at TS, reviewed_at TS NULL, retention_until TS। private_data.kyc_documents: id UUID PK, case_id UUID FK, document_type TEXT, encrypted_object_ref TEXT, sha256 BYTEA, uploaded_at TS, deleted_at TS NULL। Private schema-তে আলাদা DB role/field encryption; staff read access audited।
১৬.৬ social ও messaging
social.posts: id UUID PK, author_id UUID, group_id UUID NULL, body_text TEXT NULL, body_json JSONB NULL, visibility TEXT, status TEXT, comments_allowed BOOL, published_at TS NULL, created_at TS, updated_at TS, deleted_at TS NULL, version INT।
social.post_media: post_id UUID, position SMALLINT, media_id UUID, alt_text TEXT NULL; PK(post_id,position)। social.comments: id UUID PK, post_id UUID, author_id UUID, parent_comment_id UUID NULL, body_text TEXT, status TEXT, created_at TS, updated_at TS, deleted_at TS NULL।
social.follow_edges: follower_id UUID, followee_id UUID, status TEXT, created_at TS; PK(follower_id,followee_id), CHECK(follower_id <> followee_id)। social.follow_edges_in: followee_id UUID, follower_id UUID, created_at TS, source_version BIGINT; PK(followee_id,follower_id)। প্রথমটি canonical; দ্বিতীয়টি reverse/follower-list read projection, event থেকে idempotently update/rebuild।
social.friend_requests: id UUID PK, requester_id UUID, recipient_id UUID, status TEXT, created_at TS, responded_at TS NULL। social.friendships: low_user_id UUID, high_user_id UUID, status TEXT, created_at TS, accepted_at TS NULL; PK(low_user_id,high_user_id), low_user_id < high_user_id। social.blocks: blocker_id UUID, blocked_id UUID, created_at TS; PK(blocker_id,blocked_id)।
social.reactions: post_id UUID, actor_id UUID, reaction_type TEXT, created_at TS; PK(post_id,actor_id,reaction_type)। social.post_counters: post_id UUID PK, likes_count BIGINT, comments_count BIGINT, shares_count BIGINT, updated_at TS; rebuildable/approximate projection, প্রতি like-এ single hot counter row synchronously increment নয়।
social.groups: id UUID PK, owner_id UUID, name TEXT, visibility TEXT, status TEXT, created_at TS। social.group_members: group_id UUID, user_id UUID, role TEXT, status TEXT, joined_at TS; PK(group_id,user_id)। social.stories: id UUID PK, author_id UUID, media_id UUID, status TEXT, expires_at TS, created_at TS। High-volume story_view event ClickHouse/event stream-এ।
social.conversations: id UUID PK, conversation_type TEXT, created_by UUID, status TEXT, last_message_id UUID NULL, last_message_at TS NULL, created_at TS। social.conversation_members: conversation_id UUID, user_id UUID, role TEXT, joined_at TS, left_at TS NULL, last_read_message_id UUID NULL, muted_until TS NULL, last_activity_at TS; PK(conversation_id,user_id)।
social.messages: conversation_id UUID, bucket_start DATE, message_id UUID, sender_id UUID, kind TEXT, body_text TEXT NULL, reply_to_message_id UUID NULL, status TEXT, created_at TS, edited_at TS NULL, deleted_at TS NULL; PK(conversation_id,bucket_start,message_id)। Hash-partition/route by conversation_id; bucket_start recent-history query ও future wide-column migration-এ সীমা দেয়। social.message_attachments: conversation_id UUID, bucket_start DATE, message_id UUID, position SMALLINT, media_id UUID; PK(conversation_id,bucket_start,message_id,position)। Per-message read receipt কোটি user-message জুড়ে লিখবেন না; member-এর last_read_message_id watermark যথেষ্ট হলে সেটিই ব্যবহার।
১৬.৭ quiz ও forum
quiz.quizzes: id UUID PK, creator_id UUID, title TEXT, status TEXT, visibility TEXT, current_version_id UUID NULL, created_at TS, published_at TS NULL। quiz.quiz_versions: id UUID PK, quiz_id UUID, version_no INT, settings JSONB, created_at TS; UNIQUE(quiz_id,version_no)।
quiz.questions: id UUID PK, quiz_version_id UUID, position INT, question_type TEXT, prompt_json JSONB, points NUMERIC(8,2), required BOOL। quiz.question_options: id UUID PK, question_id UUID, position SMALLINT, option_json JSONB। quiz.answer_keys: question_id UUID PK, answer_json JSONB, explanation TEXT NULL, updated_at TS; client API-তে কখনো expose নয়।
quiz.attempts: id UUID PK, quiz_id UUID, quiz_version_id UUID, user_id UUID, status TEXT, started_at TS, submitted_at TS NULL, score NUMERIC(10,2) NULL, idempotency_key TEXT। quiz.attempt_answers: attempt_id UUID, question_id UUID, answer_json JSONB, awarded_points NUMERIC(8,2), answered_at TS; PK(attempt_id,question_id)। quiz.leaderboard_projection: quiz_id UUID, period_start TS, user_id UUID, score NUMERIC(12,2), rank BIGINT, updated_at TS; PK(quiz_id,period_start,user_id); high-volume ranking Redis/ClickHouse projection হতে পারে। quiz.badges: id UUID PK, code TEXT UNIQUE, name TEXT, criteria_json JSONB, status TEXT। quiz.user_badges: user_id UUID, badge_id UUID, awarded_at TS, source_attempt_id UUID NULL; PK(user_id,badge_id)।
forum.categories: id UUID PK, slug TEXT UNIQUE, parent_id UUID NULL, name TEXT, status TEXT, sort_order INT। forum.threads: id UUID PK, category_id UUID, author_id UUID, title TEXT, body_text TEXT, status TEXT, pinned_until TS NULL, last_activity_at TS, reply_count BIGINT, created_at TS, deleted_at TS NULL। forum.replies: id UUID PK, thread_id UUID, parent_reply_id UUID NULL, author_id UUID, body_text TEXT, status TEXT, created_at TS, deleted_at TS NULL।
forum.tags: id UUID PK, slug TEXT UNIQUE, name TEXT। forum.thread_tags: thread_id UUID, tag_id UUID; PK(thread_id,tag_id)। forum.thread_votes: thread_id UUID, user_id UUID, value SMALLINT, created_at TS; PK(thread_id,user_id)। forum.reply_votes: reply_id UUID, user_id UUID, value SMALLINT, created_at TS; PK(reply_id,user_id)। forum.reputation_events: id UUID PK, user_id UUID, source_type TEXT, source_id UUID, delta INT, occurred_at TS; UNIQUE(user_id,source_type,source_id)। forum.moderation_reports: id UUID PK, reporter_id UUID, target_type TEXT, target_id UUID, reason_code TEXT, status TEXT, assigned_to UUID NULL, created_at TS।
১৬.৮ commerce
commerce.stores: id UUID PK, owner_user_id UUID, organization_id UUID NULL, slug TEXT, name TEXT, status TEXT, base_currency CHAR(3), created_at TS। commerce.products: id UUID PK, store_id UUID, slug TEXT, title TEXT, description TEXT, category_id UUID NULL, status TEXT, published_at TS NULL, created_at TS, updated_at TS।
commerce.product_variants: id UUID PK, store_id UUID, product_id UUID, sku TEXT, options_json JSONB, price_minor BIGINT, currency_code CHAR(3), status TEXT, updated_at TS; UNIQUE(store_id,sku)। commerce.inventory_balances: store_id UUID, warehouse_id UUID, variant_id UUID, on_hand_qty BIGINT, reserved_qty BIGINT, version INT, updated_at TS; PK(store_id,warehouse_id,variant_id), CHECK(on_hand_qty >= 0 AND reserved_qty >= 0)।
commerce.inventory_reservations: id UUID PK, store_id UUID, order_id UUID, variant_id UUID, quantity BIGINT, state TEXT, expires_at TS, created_at TS। commerce.inventory_movements: id UUID PK, store_id UUID, warehouse_id UUID, variant_id UUID, quantity_delta BIGINT, reason TEXT, reference_type TEXT, reference_id UUID, occurred_at TS; immutable audit trail।
commerce.carts: id UUID PK, buyer_id UUID, store_id UUID, currency_code CHAR(3), status TEXT, expires_at TS, updated_at TS। commerce.cart_items: cart_id UUID, variant_id UUID, quantity INT, price_snapshot_minor BIGINT, currency_code CHAR(3), updated_at TS; PK(cart_id,variant_id)। commerce.checkout_sessions: id UUID PK, buyer_id UUID, idempotency_key TEXT, status TEXT, currency_code CHAR(3), total_minor BIGINT, expires_at TS; UNIQUE(buyer_id,idempotency_key)।
commerce.orders: id UUID PK, checkout_id UUID, store_id UUID, buyer_id UUID, status TEXT, currency_code CHAR(3), subtotal_minor BIGINT, tax_minor BIGINT, shipping_minor BIGINT, total_minor BIGINT, placed_at TS NULL, created_at TS, updated_at TS। Multi-store checkout-এ প্রতিটি store-এর আলাদা order; checkout_session parent। commerce.order_items: order_id UUID, line_no SMALLINT, product_id UUID NULL, variant_id UUID NULL, sku_snapshot TEXT, title_snapshot TEXT, quantity INT, unit_price_minor BIGINT, tax_minor BIGINT, line_total_minor BIGINT; PK(order_id,line_no)। Snapshot fields order time-এর মূল্য/নাম অক্ষত রাখে। commerce.payment_intents: id UUID PK, order_id UUID, provider TEXT, provider_intent_ref TEXT NULL, amount_minor BIGINT, currency_code CHAR(3), status TEXT, idempotency_key TEXT, created_at TS, updated_at TS; UNIQUE(provider,idempotency_key), provider_intent_ref-এ provider-scoped partial UNIQUE। commerce.payment_attempts: id UUID PK, payment_intent_id UUID, provider_reference TEXT NULL, status TEXT, failure_code TEXT NULL, attempted_at TS। commerce.refunds: id UUID PK, payment_intent_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, provider_reference TEXT NULL, idempotency_key TEXT, created_at TS; UNIQUE(payment_intent_id,idempotency_key)।
commerce.shipments: id UUID PK, order_id UUID, carrier TEXT, tracking_code TEXT, status TEXT, shipped_at TS NULL, delivered_at TS NULL। commerce.returns: id UUID PK, order_id UUID, requested_by UUID, reason_code TEXT, status TEXT, requested_at TS, resolved_at TS NULL। commerce.reviews: id UUID PK, product_id UUID, buyer_id UUID, order_item_id UUID, rating SMALLINT, body_text TEXT NULL, status TEXT, created_at TS; এক verified order item-এ সর্বোচ্চ এক review। Payment intent ও attempt commerce schema-তে; settlement-এর authoritative হিসাব wallet ledger-এ।
১৬.৯ jobs, stock_media ও blog
jobs.companies: id UUID PK, organization_id UUID, owner_user_id UUID, name TEXT, slug TEXT, status TEXT। jobs.job_listings: id UUID PK, company_id UUID, author_id UUID, title TEXT, body_text TEXT, status TEXT, employment_type TEXT, location_json JSONB, salary_min_minor BIGINT NULL, salary_max_minor BIGINT NULL, currency_code CHAR(3) NULL, pay_period TEXT NULL, published_at TS NULL, expires_at TS NULL।
jobs.resumes: id UUID PK, user_id UUID, title TEXT, media_object_id UUID, visibility TEXT, created_at TS। jobs.applications: id UUID PK, job_id UUID, applicant_id UUID, resume_id UUID NULL, status TEXT, cover_letter TEXT NULL, created_at TS, updated_at TS; UNIQUE(job_id,applicant_id) যদি পুনরায় apply না লাগে। jobs.skills: id UUID PK, slug TEXT UNIQUE, name TEXT। jobs.job_skills: job_id UUID, skill_id UUID, importance SMALLINT; PK(job_id,skill_id)। jobs.user_skills: user_id UUID, skill_id UUID, proficiency SMALLINT NULL, verified_at TS NULL; PK(user_id,skill_id)। jobs.interviews: id UUID PK, application_id UUID, scheduled_at TS, duration_min SMALLINT, mode TEXT, meeting_ref TEXT NULL, status TEXT, feedback_json JSONB NULL, created_at TS। jobs.application_events: id UUID PK, application_id UUID, actor_id UUID, event_type TEXT, payload_json JSONB, occurred_at TS।
jobs.gigs: id UUID PK, seller_id UUID, title TEXT, category_id UUID, status TEXT, price_minor BIGINT, currency_code CHAR(3), created_at TS। jobs.contracts: id UUID PK, gig_id UUID, buyer_id UUID, seller_id UUID, status TEXT, total_minor BIGINT, currency_code CHAR(3), created_at TS। jobs.milestones: id UUID PK, contract_id UUID, sequence_no SMALLINT, title TEXT, amount_minor BIGINT, status TEXT, due_at TS NULL, accepted_at TS NULL।
stock_media.contributor_profiles: user_id UUID PK, display_name TEXT, status TEXT, payout_account_id UUID NULL, tax_profile_id UUID NULL। stock_media.assets: id UUID PK, contributor_id UUID, title TEXT, description TEXT, asset_type TEXT, category_id UUID, status TEXT, current_version_id UUID NULL, published_at TS NULL।
stock_media.asset_versions: id UUID PK, asset_id UUID, version_no INT, moderation_status TEXT, metadata_json JSONB, created_at TS। stock_media.asset_files: id UUID PK, asset_version_id UUID, rendition TEXT, object_key TEXT, mime_type TEXT, size_bytes BIGINT, checksum BYTEA, width INT NULL, height INT NULL, duration_ms BIGINT NULL।
stock_media.licenses: id UUID PK, code TEXT, terms_version INT, terms_json JSONB, status TEXT। stock_media.collections: id UUID PK, owner_id UUID, title TEXT, visibility TEXT, created_at TS। stock_media.collection_assets: collection_id UUID, asset_id UUID, added_at TS; PK(collection_id,asset_id)। stock_media.asset_purchases: id UUID PK, buyer_id UUID, asset_id UUID, license_id UUID, order_id UUID, amount_minor BIGINT, currency_code CHAR(3), created_at TS। stock_media.download_grants: id UUID PK, purchase_id UUID, user_id UUID, expires_at TS, download_limit INT, remaining_downloads INT। stock_media.submissions: id UUID PK, contributor_id UUID, asset_id UUID, submitted_at TS, moderation_status TEXT, reviewer_id UUID NULL, reviewed_at TS NULL, feedback TEXT NULL। stock_media.royalty_accruals: id UUID PK, contributor_id UUID, asset_purchase_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, ledger_entry_id UUID NULL, created_at TS; UNIQUE(asset_purchase_id,contributor_id)। stock_media.royalty_statements: id UUID PK, contributor_id UUID, period_start DATE, period_end DATE, currency_code CHAR(3), payable_minor BIGINT, status TEXT, created_at TS; UNIQUE(contributor_id,period_start,period_end,currency_code)। Raw download/impression logs ClickHouse-এ; royalty accrual-এর source stock_media.royalty_accruals, final payout wallet ledger-এ; statement rebuildable reconciliation view।
blog.publications: id UUID PK, owner_user_id UUID, slug TEXT, title TEXT, status TEXT, custom_domain TEXT NULL, created_at TS। blog.publication_members: publication_id UUID, user_id UUID, role TEXT, status TEXT, joined_at TS; PK(publication_id,user_id)।
blog.posts: id UUID PK, publication_id UUID NULL, author_id UUID, slug TEXT, title TEXT, excerpt TEXT, content_json JSONB, version_no INT, status TEXT, visibility TEXT, published_at TS NULL, created_at TS, updated_at TS, deleted_at TS NULL। blog.post_versions: id UUID PK, post_id UUID, version_no INT, editor_id UUID, content_json JSONB, created_at TS; UNIQUE(post_id,version_no)।
blog.series: id UUID PK, publication_id UUID NULL, author_id UUID, slug TEXT, title TEXT, status TEXT, created_at TS; UNIQUE(author_id,slug)। blog.series_posts: series_id UUID, post_id UUID, position INT; PK(series_id,post_id), UNIQUE(series_id,position)। blog.topics: id UUID PK, slug TEXT UNIQUE, name TEXT। blog.post_topics: post_id UUID, topic_id UUID; PK(post_id,topic_id)। blog.comments: id UUID PK, post_id UUID, author_id UUID, parent_comment_id UUID NULL, body_text TEXT, status TEXT, created_at TS। blog.bookmarks: user_id UUID, post_id UUID, created_at TS; PK(user_id,post_id)। blog.reactions: post_id UUID, user_id UUID, reaction_type TEXT, created_at TS; PK(post_id,user_id,reaction_type)।
blog.author_subscriptions: id UUID PK, subscriber_id UUID, author_id UUID NULL, publication_id UUID NULL, status TEXT, created_at TS; একই subscriber-target unique; CHECK ঠিক একটি target। blog.newsletter_issues: id UUID PK, publication_id UUID, post_id UUID NULL, subject TEXT, status TEXT, scheduled_at TS NULL, sent_at TS NULL, provider_job_id TEXT NULL। blog.partner_applications: id UUID PK, user_id UUID, status TEXT, applied_at TS, reviewed_by UUID NULL, reviewed_at TS NULL। blog.earning_snapshots: author_id UUID, period_start DATE, period_end DATE, amount_minor BIGINT, currency_code CHAR(3), source_count BIGINT, status TEXT; PK(author_id,period_start); হিসাবের authority wallet ledger, snapshot নয়। Reading heartbeat/event ClickHouse-এ।
১৬.১০ wallet ও billing
wallet.accounts: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, currency_code CHAR(3), status TEXT, created_at TS; CHECK ঠিক একটি owner field non-NULL; partial UNIQUE(owner_user_id,currency_code) WHERE owner_user_id IS NOT NULL এবং partial UNIQUE(owner_organization_id,currency_code) WHERE owner_organization_id IS NOT NULL। wallet.ledger_transactions: id UUID PK, idempotency_scope TEXT, idempotency_key TEXT, reference_type TEXT, reference_id UUID, status TEXT, created_at TS, posted_at TS NULL, reversal_of UUID NULL; UNIQUE(idempotency_scope,idempotency_key)।
wallet.ledger_entries: entry_id UUID PK, transaction_id UUID, account_id UUID, side TEXT CHECK(side IN ('debit','credit')), amount_minor BIGINT CHECK(amount_minor > 0), currency_code CHAR(3), created_at TS, memo TEXT NULL, reversal_of_entry_id UUID NULL। Entry immutable; একই transaction/currency-তে debit ও credit মোট সমান না হলে post হবে না; ভুল ঠিক করতে reversal entry, পুরোনো row edit/delete নয়।
wallet.balance_projections: account_id UUID PK, available_minor BIGINT, pending_minor BIGINT, reserved_minor BIGINT, version BIGINT, updated_at TS; rebuild/reconcile ledger থেকে। Order/payment lifecycle ও provider reference commerce.payment_intents/payment_attempts-এ; wallet ledger-এ settlement ও account-to-account movement-ই authoritative।
Refund lifecycle commerce.refunds-এ। wallet.payouts: id UUID PK, account_id UUID, provider TEXT, provider_payout_ref TEXT NULL, amount_minor BIGINT, currency_code CHAR(3), status TEXT, idempotency_key TEXT, requested_at TS, settled_at TS NULL। wallet.payout_items: payout_id UUID, ledger_entry_id UUID; PK(payout_id,ledger_entry_id), amount_minor BIGINT।
billing.plans: id UUID PK, code TEXT, version INT, price_minor BIGINT, currency_code CHAR(3), interval TEXT, status TEXT, effective_at TS। billing.subscriptions: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, plan_id UUID, status TEXT, current_period_start TS, current_period_end TS, cancel_at TS NULL, provider_subscription_ref TEXT NULL; CHECK ঠিক একটি owner field non-NULL।
billing.subscription_items: id UUID PK, subscription_id UUID, entitlement_code TEXT, quantity BIGINT, source_id UUID। billing.invoices: id UUID PK, customer_user_id UUID NULL, customer_organization_id UUID NULL, status TEXT, currency_code CHAR(3), subtotal_minor BIGINT, tax_minor BIGINT, total_minor BIGINT, issued_at TS, due_at TS NULL, paid_at TS NULL। billing.invoice_lines: invoice_id UUID, line_no SMALLINT, description TEXT, quantity NUMERIC(12,3), unit_price_minor BIGINT, tax_minor BIGINT, total_minor BIGINT, period_start TS NULL, period_end TS NULL; PK(invoice_id,line_no)।
billing.entitlement_grants: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, entitlement_code TEXT, value_json JSONB, source_type TEXT, source_id UUID, starts_at TS, expires_at TS NULL, status TEXT। billing.fee_rules: id UUID PK, module TEXT, category TEXT, level TEXT, plan_id UUID NULL, country_code CHAR(2), fee_bps INT, min_fee_minor BIGINT NULL, currency_code CHAR(3), effective_at TS, expires_at TS NULL, version INT। billing.tax_profiles: id UUID PK, owner_user_id UUID NULL, owner_organization_id UUID NULL, country_code CHAR(2), tax_id_ciphertext BYTEA NULL, status TEXT, updated_at TS।
১৬.১১ ads, growth, support, trust_safety ও platform
ads.advertisers: id UUID PK, organization_id UUID, billing_account_id UUID, status TEXT। ads.campaigns: id UUID PK, advertiser_id UUID, name TEXT, objective TEXT, budget_minor BIGINT, currency_code CHAR(3), status TEXT, starts_at TS, ends_at TS NULL। ads.ad_sets: id UUID PK, campaign_id UUID, placement TEXT, targeting_json JSONB, bid_minor BIGINT, budget_minor BIGINT, currency_code CHAR(3), status TEXT।
ads.ads: id UUID PK, ad_set_id UUID, media_id UUID, click_url TEXT, status TEXT, review_status TEXT। ads.ad_reviews: id UUID PK, ad_id UUID, reviewer_id UUID NULL, decision TEXT, reason_code TEXT NULL, created_at TS, decided_at TS NULL। ads.placement_rules: id UUID PK, module TEXT, slot TEXT, cadence_json JSONB, frequency_cap INT, status TEXT, version INT। ads.budget_reservations: id UUID PK, ad_set_id UUID, idempotency_key TEXT, amount_minor BIGINT, status TEXT, created_at TS, settled_at TS NULL; UNIQUE(ad_set_id,idempotency_key)। Impression/click/view raw events ClickHouse-এ; PostgreSQL শুধু campaign, budget reservation, settlement ও reconciliation aggregate রাখে।
growth.referral_codes: id UUID PK, owner_user_id UUID, code TEXT UNIQUE, status TEXT, created_at TS। growth.referrals: id UUID PK, code_id UUID, referee_user_id UUID, status TEXT, qualified_at TS NULL, reward_minor BIGINT NULL, currency_code CHAR(3) NULL; referee uniqueness। growth.affiliate_accounts: id UUID PK, user_id UUID UNIQUE, status TEXT, payout_account_id UUID NULL। growth.affiliate_commissions: id UUID PK, affiliate_account_id UUID, source_type TEXT, source_id UUID, amount_minor BIGINT, currency_code CHAR(3), status TEXT, ledger_entry_id UUID NULL, created_at TS।
support.tickets: id UUID PK, requester_id UUID, assigned_staff_id UUID NULL, category TEXT, priority SMALLINT, status TEXT, created_at TS, updated_at TS। support.ticket_messages: id UUID PK, ticket_id UUID, author_id UUID, body_text TEXT, visibility TEXT, created_at TS। support.ticket_events: id UUID PK, ticket_id UUID, actor_id UUID, event_type TEXT, payload_json JSONB, occurred_at TS।
trust_safety.reports: id UUID PK, reporter_id UUID, target_type TEXT, target_id UUID, reason_code TEXT, evidence_ref TEXT NULL, status TEXT, created_at TS। trust_safety.moderation_cases: id UUID PK, target_type TEXT, target_id UUID, queue TEXT, severity SMALLINT, assigned_to UUID NULL, status TEXT, created_at TS, closed_at TS NULL। trust_safety.case_events: id UUID PK, case_id UUID, actor_id UUID, action TEXT, reason TEXT NULL, occurred_at TS। trust_safety.appeals: id UUID PK, case_id UUID, appellant_id UUID, status TEXT, reviewer_id UUID NULL, submitted_at TS, decided_at TS NULL।
platform.media_assets: id UUID PK, owner_id UUID, object_key TEXT UNIQUE, storage_provider TEXT, mime_type TEXT, size_bytes BIGINT, checksum BYTEA, scan_status TEXT, created_at TS, retention_until TS NULL। Metadata only; binary object Google Cloud Storage-এ। platform.notifications: created_at TS, id UUID, recipient_id UUID, type TEXT, entity_type TEXT NULL, entity_id UUID NULL, payload_json JSONB, read_at TS NULL, expires_at TS NULL; PK(created_at,id); id UUID globally generated; partitioned table-এ global uniqueness DB constraint-এ enforce হয় না। platform.notification_preferences: user_id UUID, channel TEXT, category TEXT, enabled BOOL, updated_at TS; PK(user_id,channel,category)।
platform.outbox_events: created_at TS, event_id UUID, aggregate_type TEXT, aggregate_id UUID, aggregate_version BIGINT, event_type TEXT, schema_version INT, payload_json JSONB, published_at TS NULL, attempt_count INT, next_attempt_at TS NULL; PK(created_at,event_id); event_id UUIDv7 globally generated, কিন্তু partitioned table-এ global uniqueness আলাদা DB constraint নয়। platform.inbox_dedup: consumer_name TEXT, event_id UUID, processed_at TS; PK(consumer_name,event_id)। platform.idempotency_keys: scope TEXT, key TEXT, request_hash BYTEA, status TEXT, response_ref TEXT NULL, created_at TS, expires_at TS; PK(scope,key)।
platform.audit_logs: occurred_at TS, event_id UUID, tenant_id UUID NULL, actor_id UUID NULL, action TEXT, target_type TEXT, target_id UUID NULL, correlation_id UUID NULL, details_json JSONB; PK(occurred_at,event_id), append-only। platform.feature_flags: flag_key TEXT PK, module TEXT, rule_json JSONB, status TEXT, updated_at TS। platform.module_registry: module_id TEXT PK, version TEXT, manifest_json JSONB, status TEXT, registered_at TS, updated_at TS। platform.config_entries: environment TEXT, config_key TEXT, value_json JSONB, version INT, updated_at TS; PK(environment,config_key); secret নয়। platform.shard_directory: entity_kind TEXT, logical_shard_id INT, cluster_id TEXT, region TEXT, status TEXT, routing_version INT, moved_at TS NULL; PK(entity_kind,logical_shard_id)।
১৬.১২ Index ও query performance
Index query pattern দেখে, প্রতিটি filter/sort column-এ অন্ধভাবে নয়। B-tree composite index-এ leading column equality ও তারপর range/order columns রাখুন; partial index কেবল query predicate-এর সাথে মিলে এমন active/published row-এ। Low-cardinality status একা leading index নয়। GIN/JSONB, trigram বা covering index কেবল measured query-তে; index নিজেও disk/write/vacuum cost বাড়ায়।
প্রধান query-driven index pattern নিচের matrix-এ; measured query ও data distribution দেখে final index বেছে নিন। Unique business rule DB constraint-এও দিন—শুধু application pre-check race-safe নয়।
Deep page-এ OFFSET নয়; cursor/keyset: WHERE (created_at,id) < (:cursor_time,:cursor_id) ORDER BY created_at DESC,id DESC LIMIT :n। SELECT *, N+1 query ও giant unbounded JOIN এড়ান; response-এ দরকারি কলামই পড়ুন। বাস্তব data distribution-এ EXPLAIN (ANALYZE, BUFFERS) ও pg_stat_statements দিয়ে plan/latency দেখুন; index যোগ করে একই traffic-এ before/after তুলনা করুন। Stale-tolerant PostgreSQL reads—যেমন profile/feed metadata ও reporting—read replica-তে route করা যায়; replica lag monitor করুন; read-after-write primary-তে, আর v1-তে user-facing text search PostgreSQL full-text-এ; search SLO ব্যর্থ হলে OpenSearch যোগ করুন।
Feed-এর জন্য read-এ পুরো follow graph × posts JOIN নয়। Post publish event থেকে normal author-এর feed reference asynchronous fan-out; খুব বড় follower account pull/merge path-এ, threshold মেট্রিক দিয়ে tune। Feed entry-তে post_id/author_id/time/score reference থাকবে, full post copy নয়। Counter, leaderboard ও search index rebuildable projection; hot counter-এ write sharding/periodic aggregation।

Query / access pattern
Index shape (example)
Guardrail / why
Identity lookup by normalized email
UNIQUE identity.user_emails(email_normalized)
Global uniqueness across shards needs an identity directory/uniqueness reservation; DB pre-check alone races.
Latest public posts by author
social.posts(author_id, published_at DESC, id DESC) WHERE status='published' AND deleted_at IS NULL
Partial index only helps when query predicate matches; keep index count measured.
Followers of a user
social.follow_edges_in(followee_id, follower_id)
Reverse read projection; rebuild/idempotently update from canonical follow_edges events.
Accounts followed by a user
social.follow_edges(follower_id, followee_id)
Canonical edge key supports a bounded per-user graph lookup.
Recent messages in a conversation
social.messages(conversation_id, bucket_start DESC, message_id DESC)
Use keyset cursor + conversation/time partition pruning; never page deep history with OFFSET.
Buyer order history
commerce.orders(buyer_id, created_at DESC, id DESC)
Cursor on (created_at,id); load only needed columns.
Store order history
commerce.orders(store_id, created_at DESC, id DESC)
Separate buyer and seller/store access paths; avoid one oversized mixed index.
Ledger history by account
wallet.ledger_entries(account_id, created_at DESC, entry_id)
Append-only immutable ledger; reconcile derived balance projection.
Unpublished outbox relay
platform.outbox_events(created_at, event_id) WHERE published_at IS NULL
Partial index keeps poller focused; at-least-once publish + inbox dedupe.
Unread notification inbox
platform.notifications(recipient_id, created_at DESC, id) WHERE read_at IS NULL
Cursor pagination; on time-partitioned table the PK also includes created_at.

১৬.১৩ Partitioning ও horizontal sharding আলাদা
PostgreSQL declarative partitioning একই cluster-এর বড় logical table-কে range/list/hash physical child table-এ ভাগ করে; এটি নিজে নতুন database node যোগ করে না। কেবল সত্যিই বড় append/retention table—যেমন platform.audit_logs, platform.outbox_events, platform.notifications বা short-retention event log—প্রয়োজন হলে partition করুন। বর্তমান §১৬ baseline-এ candles শুধু scaling example; অন্যত্র financial market-data feature/table, instrument, exchange, timeframe বা retention requirement সংজ্ঞায়িত নেই। Stock Media/product inventory-কে securities data ধরে candles schema বানাবেন না; product requirement নিশ্চিত হলে তখন আলাদা domain design করুন। Event/audit-এ occurred_at range এবং notifications-এ created_at range (সাধারণত মাসভিত্তিক); retention অনুমোদিত হলে DROP/DETACH partition। Partition আগেই তৈরি, pruning monitor; notifications ও outbox-এর composite PK-তে partition key বাধ্যতামূলক, external global-ID lookup আলাদা route/index লাগতে পারে। সব table partition করবেন না। Query-তে partition key না থাকলে pruning হবে না। Partitioned table-এ PRIMARY KEY/UNIQUE constraint-এ partition key অন্তর্ভুক্ত করতে হয়—তাই key ও lookup path আগে design করুন।
উদাহরণ audit table:
CREATE TABLE platform.audit_logs (
  occurred_at TIMESTAMPTZ NOT NULL,
  event_id UUID NOT NULL,
  tenant_id UUID,
  actor_id UUID,
  action TEXT NOT NULL,
  target_type TEXT NOT NULL,
  target_id UUID,
  correlation_id UUID,
  
  details_json JSONB NOT NULL DEFAULT '{}',
  PRIMARY KEY (occurred_at, event_id)
) PARTITION BY RANGE (occurred_at);

audit_logs-এর মাসিক child partition নির্দিষ্ট range-এ তৈরি হবে; (occurred_at,event_id) PK partition key অন্তর্ভুক্ত করে। Unique event_id একা database constraint হিসেবে global নয়; event ID generation এবং lookup contract সেটি মাথায় রেখে করতে হবে।
Horizontal sharding হলো rows/traffic একাধিক independent PostgreSQL cluster/node-এ পাঠানো; এটিই write/storage capacity বাড়ায়। Query access pattern অনুযায়ী key: user-owned = user_id; organization/seller data = organization_id/store_id; chat = conversation_id। একই key-র সম্পর্কিত table co-locate করুন; tenant_id/shard key WHERE ও JOIN-এ রাখুন। High-cardinality, মোটামুটি even-distributed key নিন; status/country/timestamp একা distribution key নয়।
Physical server সংখ্যা বদলালে সব row re-hash না করতে stable logical shard রাখুন; platform.shard_directory logical_shard → cluster/region map করবে। Physical host modulo সরাসরি application-এ hard-code নয়। Hot user/tenant/conversation আলাদা shard-এ isolate করা যাবে। Map move-এ backfill/checkpoint → replication catch-up → shadow read/reconcile → controlled route switch → rollback window; সফল validation ছাড়া পুরোনো copy drop নয়। Citus বিবেচনা করলে tenant_id দিয়ে colocate করা table-গুলোকে query-তে একই tenant filter দিতে হবে।
১৬.১৪ Transaction, retry ও consistency boundary
Identity uniqueness, order state, inventory reservation, wallet ledger/payment posting = primary/ACID transaction; read-after-write দরকার হলে primary-তে পড়ুন। Feed, counters, search, analytics, notification delivery ও recommendations = eventual/read projection; replica/cache lag গ্রহণযোগ্য নাকি নয় স্পষ্ট করুন।
HTTP request, GCP Pub/Sub message (when used) ও provider callback retry হবে ধরে নিন। Order/payment/payout/credit posting-এ scope+idempotency_key unique; একই key ভিন্ন request_hash-এ এলে reject। Business row এবং outbox_events একই PostgreSQL transaction-এ commit; relay at-least-once publish; consumer inbox_dedup ও idempotent handler দিয়ে duplicate সামলাবে। Network/API call খোলা DB transaction-এর ভেতরে নয়।
একটি module/shard-এর ভিতরে local transaction; multi-store checkout, payment, payout ও cross-module flow-তে প্রথমে PostgreSQL state machine + outbox, idempotency, compensation ও reconciliation ব্যবহার করুন। Long-running retryable flow জটিল হলে Temporal/Saga যোগ করুন। Distributed two-phase commit/সব module জুড়ে synchronous JOIN নয়। Wallet ledger append-only double-entry; balance projection ledger-এর সাথে দৈনিক/চলমান reconcile; orders ও inventory state workflow দিয়ে সমন্বয়।
১৬.১৫ Connection, security, backup ও operation
প্রতি user-এর জন্য DB connection নয়। Stateless app-এর bounded pool + PgBouncer/managed pool; pool budget = replica-সহ PostgreSQL max_connections-এর নিচে, জরুরি admin slot আলাদা। Transaction pooling চালালে SET, LISTEN, session-level advisory lock, temp table ও prepared statement feature-গুলো compatibility test করুন; pooling mode বদলালে application behavior test বাধ্যতামূলক।
Module/app/worker/operator অনুযায়ী least-privilege DB role; API, migration, worker ও analytics আলাদা credential। In-transit TLS 1.3, at-rest/backup AES-256 বা provider-equivalent encryption, private network, secret manager, PII schema-তে tighter grants, tenant scope সব query-তে। RLS defense-in-depth হতে পারে, কিন্তু connection pooling-এর transaction-scoped context দিয়ে integration test ছাড়া একমাত্র security boundary নয়। Consent, data export/delete, retention ও legal hold-এর workflow আলাদা; deletion request-এ legal/financial retention মানুন, immutable ledger/audit row edit নয়—প্রযোজ্য হলে PII redact/anonymise করুন। Data residency home_region/organization policy দিয়ে স্থির করুন; sensitive audit payload-এ secret/PII নয়।
Backup: encrypted base backup + WAL/PITR, cross-region copy যেখানে আইনসম্মত, নির্ধারিত RPO/RTO, নিয়মিত restore drill। Schema change শুধু versioned Prisma Migrate দিয়ে; generated SQL review, staging rehearsal ও production approval বাধ্যতামূলক; TypeORM/Atlas আলাদা migration path নয়। Migration: expand → backfill → dual-read/validate → cutover → contract; বড় backfill batch/checkpoint/rate-limit-এ, lock দীর্ঘ নয়। Index online করতে CREATE INDEX CONCURRENTLY (transaction block-এর বাইরে); maintenance window ও rollback plan। Autovacuum, bloat, WAL/checkpoint, replica lag, lock wait, connection pool wait, dead tuple, disk growth, per-shard skew ও outbox lag monitor।
১৬.১৬ Build sequence, বড় প্রতিষ্ঠানের pattern ও source
Phase 0/1: একটি HA PostgreSQL primary + standby/read replica, schema/module ownership, PgBouncer, backup/PITR, constraints, query dashboards, migrations ও outbox চালু করুন। Production-like load test-এ peak read/write QPS, p95/p99, hot-key/celebrity tenant, failover, replica lag, storage/index growth মেপে capacity budget নির্ধারণ করুন।
Phase 2: যে bounded context-এর QPS/retention/availability আলাদা, সেটির DB/replica pool আলাদা করুন; API/event contract, data owner, migration ও reconciliation আগে। Phase 3: প্রমাণিত write/storage bottleneck-এ logical shards এবং routing directory; shard placement, hot-shard isolation, online movement drill। Phase 4: শুধু matching workload-এর জন্য Scylla/Cassandra বা distributed SQL/graph/warehouse বিবেচনা; PostgreSQL transactional core ও অন্য module অকারণে migrate নয়। Physical sizing, shard count ও SLO-র সংখ্যা traffic forecast/load test ছাড়া স্থির নয়।
বড় ব্যবস্থার থেকে নেওয়া প্রযোজ্য pattern (copy-paste নয়): Instagram Engineering-এর PostgreSQL sharding write-up-এ logical shard-কে physical server থেকে আলাদা করে map করার পদ্ধতি; Meta TAO-তে read-heavy social graph-এর জন্য typed object/association API, distributed caching ও shard placement; Discord-এর message store-এ channel + time bucket দিয়ে বড় partition সীমিত করা এবং data service/request coalescing দিয়ে hot partition-এর চাপ কমানো; Citus-এ tenant distribution key ও co-location; Google Spanner guidance-এ range-sharded store-এ monotonically increasing leading key থেকে hotspot সতর্কতা। এই নকশায় তাই relational source-of-truth দিয়ে শুরু, hot query-র read projection আলাদা, workload প্রমাণ হলে shard/store extraction।
রেফারেন্স (নীতি যাচাই ও implementation detail):
PostgreSQL 18 (Cloud SQL baseline), Table Partitioning: https://www.postgresql.org/docs/18/ddl-partitioning.html
PostgreSQL 18 (Cloud SQL baseline), Multicolumn Indexes ও Partial Indexes: https://www.postgresql.org/docs/18/indexes-multicolumn.html ; https://www.postgresql.org/docs/18/indexes-partial.html
PgBouncer, Pooling modes & feature compatibility: https://www.pgbouncer.org/features.html
Google Cloud Spanner, Schema design best practices (hotspot/key distribution): https://cloud.google.com/spanner/docs/schema-design
Citus, Choosing Distribution Column / co-location: https://docs.citusdata.com/en/stable/sharding/data_modeling.html
Instagram Engineering, Sharding & IDs at Instagram: https://instagram-engineering.com/sharding-ids-at-instagram-1cf5a71e5a5c
Meta Engineering, TAO: The power of the graph: https://engineering.fb.com/2013/06/25/core-infra/tao-the-power-of-the-graph/
Discord Engineering, How Discord Stores Trillions of Messages: https://discord.com/blog/how-discord-stores-trillions-of-messages
Stripe API, Idempotent requests: https://docs.stripe.com/api/idempotent_requests
