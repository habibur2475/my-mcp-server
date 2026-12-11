# Canonical PostgreSQL Table Catalog

> **Source parity:** Transcribed and organized from Documentation v4.0, Section 16.5–16.11. This is a logical table/field catalog, not migration-ready DDL. `TS` means `TIMESTAMPTZ`. `PK`, `FK`, `UNIQUE`, `CHECK`, and `NULL` retain the source meaning. Do not infer omitted constraints or add fields without an approved change.
>
> **Implementation gate:** Section 37.2 requires each migration-ready table to define PostgreSQL types, nullability, defaults, PK/FK, UNIQUE/CHECK, indexes, owner, retention/data class, and query pattern. The source catalog does not supply every one of those details for every table; unresolved items remain open until reviewed.

## Identity and private data

| Table | Fields and source-defined constraints |
|---|---|
| `identity.users` | `id UUID PK`; `username_key TEXT UNIQUE`; `display_name TEXT`; `status TEXT`; `home_region CHAR(2)`; `locale TEXT`; `created_at TS`; `updated_at TS`; `deleted_at TS NULL`; `version INT`. |
| `identity.profiles` | `user_id UUID PK/FK`; `bio TEXT`; `avatar_media_id UUID NULL`; `cover_media_id UUID NULL`; `visibility TEXT`; `website_url TEXT NULL`; `updated_at TS`. |
| `identity.user_emails` | `id UUID PK`; `user_id UUID FK`; `email_normalized TEXT UNIQUE`; `verified_at TS NULL`; `is_primary BOOL`; `created_at TS`. Normalize email by lowercase/trim. Global uniqueness after sharding requires directory/uniqueness coordination; app pre-check alone is not race-safe. |
| `identity.auth_identities` | `id UUID PK`; `user_id UUID FK`; `provider_code TEXT`; `provider_subject TEXT`; `email_snapshot TEXT NULL`; `linked_at TS`; `revoked_at TS NULL`; `UNIQUE(provider_code, provider_subject)`. |
| `identity.devices` | `id UUID PK`; `user_id UUID`; `client_type TEXT`; `push_token_ciphertext BYTEA NULL`; `last_seen_at TS`; `revoked_at TS NULL`. |
| `identity.user_preferences` | `user_id UUID PK/FK`; `timezone TEXT`; `locale TEXT`; `privacy_settings JSONB`; `notification_settings JSONB`; `updated_at TS`. |
| `identity.organizations` | `id UUID PK`; `owner_user_id UUID`; `slug TEXT`; `name TEXT`; `status TEXT`; `home_region CHAR(2)`; `created_at TS`; `UNIQUE(home_region, slug)`. |
| `identity.organization_members` | `organization_id UUID`; `user_id UUID`; `role_code TEXT`; `status TEXT`; `joined_at TS`; `PK(organization_id, user_id)`. |
| `identity.roles` | `id UUID PK`; `organization_id UUID NULL`; `scope_type TEXT`; `code TEXT`; `name TEXT`; `status TEXT`; partial unique `(organization_id, code)` where organization_id is not null; unique `(code)` where organization_id is null. |
| `identity.permissions` | `permission_code TEXT PK`; `module TEXT`; `resource TEXT`; `action TEXT`. |
| `identity.role_permissions` | `PK(role_id, permission_code)`; `permission_code TEXT FK`. |
| `identity.role_assignments` | `id UUID PK`; `user_id UUID`; `role_id UUID`; `scope_type TEXT`; `scope_id UUID NULL`; `granted_by UUID`; `starts_at TS`; `expires_at TS NULL`; `revoked_at TS NULL`. |
| `private_data.kyc_cases` | `id UUID PK`; `user_id UUID`; `provider TEXT`; `country_code CHAR(2)`; `status TEXT`; `submitted_at TS`; `reviewed_at TS NULL`; `retention_until TS`. |
| `private_data.kyc_documents` | `id UUID PK`; `case_id UUID FK`; `document_type TEXT`; `encrypted_object_ref TEXT`; `sha256 BYTEA`; `uploaded_at TS`; `deleted_at TS NULL`. Separate DB role/field encryption; staff reads are audited. Store encrypted object references, not document bytes. |

**Identity provider boundary:** Google Cloud Identity Platform manages credentials/password/MFA/refresh sessions. Do not store password hashes, MFA secrets, or refresh tokens in the application database; do not create a separate refresh-token/session table. `auth_identities` stores the internal user-to-provider-subject mapping. Provider session revocation uses Identity Platform controls.

## Social and messaging

| Table | Fields and source-defined constraints |
|---|---|
| `social.posts` | `id UUID PK`; `author_id UUID`; `group_id UUID NULL`; `body_text TEXT NULL`; `body_json JSONB NULL`; `visibility TEXT`; `status TEXT`; `comments_allowed BOOL`; `published_at TS NULL`; `created_at TS`; `updated_at TS`; `deleted_at TS NULL`; `version INT`. |
| `social.post_media` | `post_id UUID`; `position SMALLINT`; `media_id UUID`; `alt_text TEXT NULL`; `PK(post_id, position)`. |
| `social.comments` | `id UUID PK`; `post_id UUID`; `author_id UUID`; `parent_comment_id UUID NULL`; `body_text TEXT`; `status TEXT`; `created_at TS`; `updated_at TS`; `deleted_at TS NULL`. |
| `social.follow_edges` | `follower_id UUID`; `followee_id UUID`; `status TEXT`; `created_at TS`; `PK(follower_id, followee_id)`; `CHECK(follower_id <> followee_id)`. Canonical edge. |
| `social.follow_edges_in` | `followee_id UUID`; `follower_id UUID`; `created_at TS`; `source_version BIGINT`; `PK(followee_id, follower_id)`. Reverse follower-list read projection, updated/rebuilt idempotently from events. |
| `social.friend_requests` | `id UUID PK`; `requester_id UUID`; `recipient_id UUID`; `status TEXT`; `created_at TS`; `responded_at TS NULL`. |
| `social.friendships` | `low_user_id UUID`; `high_user_id UUID`; `status TEXT`; `created_at TS`; `accepted_at TS NULL`; `PK(low_user_id, high_user_id)`; `CHECK(low_user_id < high_user_id)`. |
| `social.blocks` | `blocker_id UUID`; `blocked_id UUID`; `created_at TS`; `PK(blocker_id, blocked_id)`. |
| `social.reactions` | `post_id UUID`; `actor_id UUID`; `reaction_type TEXT`; `created_at TS`; `PK(post_id, actor_id, reaction_type)`. |
| `social.post_counters` | `post_id UUID PK`; `likes_count BIGINT`; `comments_count BIGINT`; `shares_count BIGINT`; `updated_at TS`. Rebuildable/approximate projection; avoid synchronously incrementing one hot row for every like. |
| `social.groups` | `id UUID PK`; `owner_id UUID`; `name TEXT`; `visibility TEXT`; `status TEXT`; `created_at TS`. |
| `social.group_members` | `group_id UUID`; `user_id UUID`; `role TEXT`; `status TEXT`; `joined_at TS`; `PK(group_id, user_id)`. |
| `social.stories` | `id UUID PK`; `author_id UUID`; `media_id UUID`; `status TEXT`; `expires_at TS`; `created_at TS`. High-volume story-view events belong in an event stream/analytics store, not this transactional table. |
| `social.conversations` | `id UUID PK`; `conversation_type TEXT`; `created_by UUID`; `status TEXT`; `last_message_id UUID NULL`; `last_message_at TS NULL`; `created_at TS`. |
| `social.conversation_members` | `conversation_id UUID`; `user_id UUID`; `role TEXT`; `joined_at TS`; `left_at TS NULL`; `last_read_message_id UUID NULL`; `muted_until TS NULL`; `last_activity_at TS`; `PK(conversation_id, user_id)`. |
| `social.messages` | `conversation_id UUID`; `bucket_start DATE`; `message_id UUID`; `sender_id UUID`; `kind TEXT`; `body_text TEXT NULL`; `reply_to_message_id UUID NULL`; `status TEXT`; `created_at TS`; `edited_at TS NULL`; `deleted_at TS NULL`; `PK(conversation_id, bucket_start, message_id)`. Route/hash by conversation_id; bucket_start supports recent-history query and future storage migration. |
| `social.message_attachments` | `conversation_id UUID`; `bucket_start DATE`; `message_id UUID`; `position SMALLINT`; `media_id UUID`; `PK(conversation_id, bucket_start, message_id, position)`. |

For message read state, use a member's `last_read_message_id` watermark where sufficient; do not write per-message receipts across enormous user-message combinations.

## Quiz and forum

| Table | Fields and source-defined constraints |
|---|---|
| `quiz.quizzes` | `id UUID PK`; `creator_id UUID`; `title TEXT`; `status TEXT`; `visibility TEXT`; `current_version_id UUID NULL`; `created_at TS`; `published_at TS NULL`. |
| `quiz.quiz_versions` | `id UUID PK`; `quiz_id UUID`; `version_no INT`; `settings JSONB`; `created_at TS`; `UNIQUE(quiz_id, version_no)`. |
| `quiz.questions` | `id UUID PK`; `quiz_version_id UUID`; `position INT`; `question_type TEXT`; `prompt_json JSONB`; `points NUMERIC(8,2)`; `required BOOL`. |
| `quiz.question_options` | `id UUID PK`; `question_id UUID`; `position SMALLINT`; `option_json JSONB`. |
| `quiz.answer_keys` | `question_id UUID PK`; `answer_json JSONB`; `explanation TEXT NULL`; `updated_at TS`. Never expose through client APIs. |
| `quiz.attempts` | `id UUID PK`; `quiz_id UUID`; `quiz_version_id UUID`; `user_id UUID`; `status TEXT`; `started_at TS`; `submitted_at TS NULL`; `score NUMERIC(10,2) NULL`; `idempotency_key TEXT`. |
| `quiz.attempt_answers` | `attempt_id UUID`; `question_id UUID`; `answer_json JSONB`; `awarded_points NUMERIC(8,2)`; `answered_at TS`; `PK(attempt_id, question_id)`. |
| `quiz.leaderboard_projection` | `quiz_id UUID`; `period_start TS`; `user_id UUID`; `score NUMERIC(12,2)`; `rank BIGINT`; `updated_at TS`; `PK(quiz_id, period_start, user_id)`. High-volume ranking may be a rebuildable projection. |
| `quiz.badges` | `id UUID PK`; `code TEXT UNIQUE`; `name TEXT`; `criteria_json JSONB`; `status TEXT`. |
| `quiz.user_badges` | `user_id UUID`; `badge_id UUID`; `awarded_at TS`; `source_attempt_id UUID NULL`; `PK(user_id, badge_id)`. |
| `forum.categories` | `id UUID PK`; `slug TEXT UNIQUE`; `parent_id UUID NULL`; `name TEXT`; `status TEXT`; `sort_order INT`. |
| `forum.threads` | `id UUID PK`; `category_id UUID`; `author_id UUID`; `title TEXT`; `body_text TEXT`; `status TEXT`; `pinned_until TS NULL`; `last_activity_at TS`; `reply_count BIGINT`; `created_at TS`; `deleted_at TS NULL`. |
| `forum.replies` | `id UUID PK`; `thread_id UUID`; `parent_reply_id UUID NULL`; `author_id UUID`; `body_text TEXT`; `status TEXT`; `created_at TS`; `deleted_at TS NULL`. |
| `forum.tags` | `id UUID PK`; `slug TEXT UNIQUE`; `name TEXT`. |
| `forum.thread_tags` | `thread_id UUID`; `tag_id UUID`; `PK(thread_id, tag_id)`. |
| `forum.thread_votes` | `thread_id UUID`; `user_id UUID`; `value SMALLINT`; `created_at TS`; `PK(thread_id, user_id)`. |
| `forum.reply_votes` | `reply_id UUID`; `user_id UUID`; `value SMALLINT`; `created_at TS`; `PK(reply_id, user_id)`. |
| `forum.reputation_events` | `id UUID PK`; `user_id UUID`; `source_type TEXT`; `source_id UUID`; `delta INT`; `occurred_at TS`; `UNIQUE(user_id, source_type, source_id)`. |
| `forum.moderation_reports` | `id UUID PK`; `reporter_id UUID`; `target_type TEXT`; `target_id UUID`; `reason_code TEXT`; `status TEXT`; `assigned_to UUID NULL`; `created_at TS`. |

## Commerce

| Table | Fields and source-defined constraints |
|---|---|
| `commerce.stores` | `id UUID PK`; `owner_user_id UUID`; `organization_id UUID NULL`; `slug TEXT`; `name TEXT`; `status TEXT`; `base_currency CHAR(3)`; `created_at TS`. |
| `commerce.products` | `id UUID PK`; `store_id UUID`; `slug TEXT`; `title TEXT`; `description TEXT`; `category_id UUID NULL`; `status TEXT`; `published_at TS NULL`; `created_at TS`; `updated_at TS`. |
| `commerce.product_variants` | `id UUID PK`; `store_id UUID`; `product_id UUID`; `sku TEXT`; `options_json JSONB`; `price_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `updated_at TS`; `UNIQUE(store_id, sku)`. |
| `commerce.inventory_balances` | `store_id UUID`; `warehouse_id UUID`; `variant_id UUID`; `on_hand_qty BIGINT`; `reserved_qty BIGINT`; `version INT`; `updated_at TS`; `PK(store_id, warehouse_id, variant_id)`; `CHECK(on_hand_qty >= 0 AND reserved_qty >= 0)`. |
| `commerce.inventory_reservations` | `id UUID PK`; `store_id UUID`; `order_id UUID`; `variant_id UUID`; `quantity BIGINT`; `state TEXT`; `expires_at TS`; `created_at TS`. |
| `commerce.inventory_movements` | `id UUID PK`; `store_id UUID`; `warehouse_id UUID`; `variant_id UUID`; `quantity_delta BIGINT`; `reason TEXT`; `reference_type TEXT`; `reference_id UUID`; `occurred_at TS`. Immutable audit trail. |
| `commerce.carts` | `id UUID PK`; `buyer_id UUID`; `store_id UUID`; `currency_code CHAR(3)`; `status TEXT`; `expires_at TS`; `updated_at TS`. |
| `commerce.cart_items` | `cart_id UUID`; `variant_id UUID`; `quantity INT`; `price_snapshot_minor BIGINT`; `currency_code CHAR(3)`; `updated_at TS`; `PK(cart_id, variant_id)`. |
| `commerce.checkout_sessions` | `id UUID PK`; `buyer_id UUID`; `idempotency_key TEXT`; `status TEXT`; `currency_code CHAR(3)`; `total_minor BIGINT`; `expires_at TS`; `UNIQUE(buyer_id, idempotency_key)`. |
| `commerce.orders` | `id UUID PK`; `checkout_id UUID`; `store_id UUID`; `buyer_id UUID`; `status TEXT`; `currency_code CHAR(3)`; `subtotal_minor BIGINT`; `tax_minor BIGINT`; `shipping_minor BIGINT`; `total_minor BIGINT`; `placed_at TS NULL`; `created_at TS`; `updated_at TS`. One order per store in a multi-store checkout. |
| `commerce.order_items` | `order_id UUID`; `line_no SMALLINT`; `product_id UUID NULL`; `variant_id UUID NULL`; `sku_snapshot TEXT`; `title_snapshot TEXT`; `quantity INT`; `unit_price_minor BIGINT`; `tax_minor BIGINT`; `line_total_minor BIGINT`; `PK(order_id, line_no)`. Snapshot preserves order-time name/price. |
| `commerce.payment_intents` | `id UUID PK`; `order_id UUID`; `provider TEXT`; `provider_intent_ref TEXT NULL`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `idempotency_key TEXT`; `created_at TS`; `updated_at TS`; `UNIQUE(provider, idempotency_key)`; provider-scoped partial UNIQUE for provider_intent_ref. |
| `commerce.payment_attempts` | `id UUID PK`; `payment_intent_id UUID`; `provider_reference TEXT NULL`; `status TEXT`; `failure_code TEXT NULL`; `attempted_at TS`. |
| `commerce.refunds` | `id UUID PK`; `payment_intent_id UUID`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `provider_reference TEXT NULL`; `idempotency_key TEXT`; `created_at TS`; `UNIQUE(payment_intent_id, idempotency_key)`. |
| `commerce.shipments` | `id UUID PK`; `order_id UUID`; `carrier TEXT`; `tracking_code TEXT`; `status TEXT`; `shipped_at TS NULL`; `delivered_at TS NULL`. |
| `commerce.returns` | `id UUID PK`; `order_id UUID`; `requested_by UUID`; `reason_code TEXT`; `status TEXT`; `requested_at TS`; `resolved_at TS NULL`. |
| `commerce.reviews` | `id UUID PK`; `product_id UUID`; `buyer_id UUID`; `order_item_id UUID`; `rating SMALLINT`; `body_text TEXT NULL`; `status TEXT`; `created_at TS`. At most one review per verified order item. |

Provider calls must occur outside DB transactions. Do not store card PAN/CVV. Payment intent/attempt lifecycle belongs to commerce; settlement authority belongs to the wallet ledger.

## Jobs, stock media, and blog

| Table | Fields and source-defined constraints |
|---|---|
| `jobs.companies` | `id UUID PK`; `organization_id UUID`; `owner_user_id UUID`; `name TEXT`; `slug TEXT`; `status TEXT`. |
| `jobs.job_listings` | `id UUID PK`; `company_id UUID`; `author_id UUID`; `title TEXT`; `body_text TEXT`; `status TEXT`; `employment_type TEXT`; `location_json JSONB`; `salary_min_minor BIGINT NULL`; `salary_max_minor BIGINT NULL`; `currency_code CHAR(3) NULL`; `pay_period TEXT NULL`; `published_at TS NULL`; `expires_at TS NULL`. |
| `jobs.resumes` | `id UUID PK`; `user_id UUID`; `title TEXT`; `media_object_id UUID`; `visibility TEXT`; `created_at TS`. |
| `jobs.applications` | `id UUID PK`; `job_id UUID`; `applicant_id UUID`; `resume_id UUID NULL`; `status TEXT`; `cover_letter TEXT NULL`; `created_at TS`; `updated_at TS`; source notes `UNIQUE(job_id, applicant_id)` if repeat applications are not allowed. |
| `jobs.skills` | `id UUID PK`; `slug TEXT UNIQUE`; `name TEXT`. |
| `jobs.job_skills` | `job_id UUID`; `skill_id UUID`; `importance SMALLINT`; `PK(job_id, skill_id)`. |
| `jobs.user_skills` | `user_id UUID`; `skill_id UUID`; `proficiency SMALLINT NULL`; `verified_at TS NULL`; `PK(user_id, skill_id)`. |
| `jobs.interviews` | `id UUID PK`; `application_id UUID`; `scheduled_at TS`; `duration_min SMALLINT`; `mode TEXT`; `meeting_ref TEXT NULL`; `status TEXT`; `feedback_json JSONB NULL`; `created_at TS`. |
| `jobs.application_events` | `id UUID PK`; `application_id UUID`; `actor_id UUID`; `event_type TEXT`; `payload_json JSONB`; `occurred_at TS`. |
| `jobs.gigs` | `id UUID PK`; `seller_id UUID`; `title TEXT`; `category_id UUID`; `status TEXT`; `price_minor BIGINT`; `currency_code CHAR(3)`; `created_at TS`. |
| `jobs.contracts` | `id UUID PK`; `gig_id UUID`; `buyer_id UUID`; `seller_id UUID`; `status TEXT`; `total_minor BIGINT`; `currency_code CHAR(3)`; `created_at TS`. |
| `jobs.milestones` | `id UUID PK`; `contract_id UUID`; `sequence_no SMALLINT`; `title TEXT`; `amount_minor BIGINT`; `status TEXT`; `due_at TS NULL`; `accepted_at TS NULL`. |
| `stock_media.contributor_profiles` | `user_id UUID PK`; `display_name TEXT`; `status TEXT`; `payout_account_id UUID NULL`; `tax_profile_id UUID NULL`. |
| `stock_media.assets` | `id UUID PK`; `contributor_id UUID`; `title TEXT`; `description TEXT`; `asset_type TEXT`; `category_id UUID`; `status TEXT`; `current_version_id UUID NULL`; `published_at TS NULL`. |
| `stock_media.asset_versions` | `id UUID PK`; `asset_id UUID`; `version_no INT`; `moderation_status TEXT`; `metadata_json JSONB`; `created_at TS`. |
| `stock_media.asset_files` | `id UUID PK`; `asset_version_id UUID`; `rendition TEXT`; `object_key TEXT`; `mime_type TEXT`; `size_bytes BIGINT`; `checksum BYTEA`; `width INT NULL`; `height INT NULL`; `duration_ms BIGINT NULL`. |
| `stock_media.licenses` | `id UUID PK`; `code TEXT`; `terms_version INT`; `terms_json JSONB`; `status TEXT`. |
| `stock_media.collections` | `id UUID PK`; `owner_id UUID`; `title TEXT`; `visibility TEXT`; `created_at TS`. |
| `stock_media.collection_assets` | `collection_id UUID`; `asset_id UUID`; `added_at TS`; `PK(collection_id, asset_id)`. |
| `stock_media.asset_purchases` | `id UUID PK`; `buyer_id UUID`; `asset_id UUID`; `license_id UUID`; `order_id UUID`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `created_at TS`. |
| `stock_media.download_grants` | `id UUID PK`; `purchase_id UUID`; `user_id UUID`; `expires_at TS`; `download_limit INT`; `remaining_downloads INT`. |
| `stock_media.submissions` | `id UUID PK`; `contributor_id UUID`; `asset_id UUID`; `submitted_at TS`; `moderation_status TEXT`; `reviewer_id UUID NULL`; `reviewed_at TS NULL`; `feedback TEXT NULL`. |
| `stock_media.royalty_accruals` | `id UUID PK`; `contributor_id UUID`; `asset_purchase_id UUID`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `ledger_entry_id UUID NULL`; `created_at TS`; `UNIQUE(asset_purchase_id, contributor_id)`. |
| `stock_media.royalty_statements` | `id UUID PK`; `contributor_id UUID`; `period_start DATE`; `period_end DATE`; `currency_code CHAR(3)`; `payable_minor BIGINT`; `status TEXT`; `created_at TS`; `UNIQUE(contributor_id, period_start, period_end, currency_code)`. Raw download/impression logs are analytics events; royalty accrual source is `royalty_accruals`, final payout authority is wallet ledger. |
| `blog.publications` | `id UUID PK`; `owner_user_id UUID`; `slug TEXT`; `title TEXT`; `status TEXT`; `custom_domain TEXT NULL`; `created_at TS`. |
| `blog.publication_members` | `publication_id UUID`; `user_id UUID`; `role TEXT`; `status TEXT`; `joined_at TS`; `PK(publication_id, user_id)`. |
| `blog.posts` | `id UUID PK`; `publication_id UUID NULL`; `author_id UUID`; `slug TEXT`; `title TEXT`; `excerpt TEXT`; `content_json JSONB`; `version_no INT`; `status TEXT`; `visibility TEXT`; `published_at TS NULL`; `created_at TS`; `updated_at TS`; `deleted_at TS NULL`. |
| `blog.post_versions` | `id UUID PK`; `post_id UUID`; `version_no INT`; `editor_id UUID`; `content_json JSONB`; `created_at TS`; `UNIQUE(post_id, version_no)`. |
| `blog.series` | `id UUID PK`; `publication_id UUID NULL`; `author_id UUID`; `slug TEXT`; `title TEXT`; `status TEXT`; `created_at TS`; `UNIQUE(author_id, slug)`. |
| `blog.series_posts` | `series_id UUID`; `post_id UUID`; `position INT`; `PK(series_id, post_id)`; `UNIQUE(series_id, position)`. |
| `blog.topics` | `id UUID PK`; `slug TEXT UNIQUE`; `name TEXT`. |
| `blog.post_topics` | `post_id UUID`; `topic_id UUID`; `PK(post_id, topic_id)`. |
| `blog.comments` | `id UUID PK`; `post_id UUID`; `author_id UUID`; `parent_comment_id UUID NULL`; `body_text TEXT`; `status TEXT`; `created_at TS`. |
| `blog.bookmarks` | `user_id UUID`; `post_id UUID`; `created_at TS`; `PK(user_id, post_id)`. |
| `blog.reactions` | `post_id UUID`; `user_id UUID`; `reaction_type TEXT`; `created_at TS`; `PK(post_id, user_id, reaction_type)`. |
| `blog.author_subscriptions` | `id UUID PK`; `subscriber_id UUID`; `author_id UUID NULL`; `publication_id UUID NULL`; `status TEXT`; `created_at TS`; unique subscriber-target; `CHECK` exactly one target. |
| `blog.newsletter_issues` | `id UUID PK`; `publication_id UUID`; `post_id UUID NULL`; `subject TEXT`; `status TEXT`; `scheduled_at TS NULL`; `sent_at TS NULL`; `provider_job_id TEXT NULL`. |
| `blog.partner_applications` | `id UUID PK`; `user_id UUID`; `status TEXT`; `applied_at TS`; `reviewed_by UUID NULL`; `reviewed_at TS NULL`. |
| `blog.earning_snapshots` | `author_id UUID`; `period_start DATE`; `period_end DATE`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `source_count BIGINT`; `status TEXT`; `PK(author_id, period_start)`. Snapshot is not financial authority; wallet ledger is. |

## Wallet and billing

| Table | Fields and source-defined constraints |
|---|---|
| `wallet.accounts` | `id UUID PK`; `owner_user_id UUID NULL`; `owner_organization_id UUID NULL`; `currency_code CHAR(3)`; `status TEXT`; `created_at TS`; `CHECK` exactly one owner is non-null; partial unique `(owner_user_id, currency_code)` and partial unique `(owner_organization_id, currency_code)` for their respective non-null owner. |
| `wallet.ledger_transactions` | `id UUID PK`; `idempotency_scope TEXT`; `idempotency_key TEXT`; `reference_type TEXT`; `reference_id UUID`; `status TEXT`; `created_at TS`; `posted_at TS NULL`; `reversal_of UUID NULL`; `UNIQUE(idempotency_scope, idempotency_key)`. |
| `wallet.ledger_entries` | `entry_id UUID PK`; `transaction_id UUID`; `account_id UUID`; `side TEXT CHECK(side IN ('debit','credit'))`; `amount_minor BIGINT CHECK(amount_minor > 0)`; `currency_code CHAR(3)`; `created_at TS`; `memo TEXT NULL`; `reversal_of_entry_id UUID NULL`. Immutable; debit and credit totals must balance per transaction/currency before posting; correct by reversal, never edit/delete old entry. |
| `wallet.balance_projections` | `account_id UUID PK`; `available_minor BIGINT`; `pending_minor BIGINT`; `reserved_minor BIGINT`; `version BIGINT`; `updated_at TS`. Rebuild/reconcile from ledger. |
| `wallet.payouts` | `id UUID PK`; `account_id UUID`; `provider TEXT`; `provider_payout_ref TEXT NULL`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `idempotency_key TEXT`; `requested_at TS`; `settled_at TS NULL`. |
| `wallet.payout_items` | `payout_id UUID`; `ledger_entry_id UUID`; `PK(payout_id, ledger_entry_id)`; `amount_minor BIGINT`. |
| `billing.plans` | `id UUID PK`; `code TEXT`; `version INT`; `price_minor BIGINT`; `currency_code CHAR(3)`; `interval TEXT`; `status TEXT`; `effective_at TS`. |
| `billing.subscriptions` | `id UUID PK`; `owner_user_id UUID NULL`; `owner_organization_id UUID NULL`; `plan_id UUID`; `status TEXT`; `current_period_start TS`; `current_period_end TS`; `cancel_at TS NULL`; `provider_subscription_ref TEXT NULL`; `CHECK` exactly one owner field non-null. |
| `billing.subscription_items` | `id UUID PK`; `subscription_id UUID`; `entitlement_code TEXT`; `quantity BIGINT`; `source_id UUID`. |
| `billing.invoices` | `id UUID PK`; `customer_user_id UUID NULL`; `customer_organization_id UUID NULL`; `status TEXT`; `currency_code CHAR(3)`; `subtotal_minor BIGINT`; `tax_minor BIGINT`; `total_minor BIGINT`; `issued_at TS`; `due_at TS NULL`; `paid_at TS NULL`. |
| `billing.invoice_lines` | `invoice_id UUID`; `line_no SMALLINT`; `description TEXT`; `quantity NUMERIC(12,3)`; `unit_price_minor BIGINT`; `tax_minor BIGINT`; `total_minor BIGINT`; `period_start TS NULL`; `period_end TS NULL`; `PK(invoice_id, line_no)`. |
| `billing.entitlement_grants` | `id UUID PK`; `owner_user_id UUID NULL`; `owner_organization_id UUID NULL`; `entitlement_code TEXT`; `value_json JSONB`; `source_type TEXT`; `source_id UUID`; `starts_at TS`; `expires_at TS NULL`; `status TEXT`. |
| `billing.fee_rules` | `id UUID PK`; `module TEXT`; `category TEXT`; `level TEXT`; `plan_id UUID NULL`; `country_code CHAR(2)`; `fee_bps INT`; `min_fee_minor BIGINT NULL`; `currency_code CHAR(3)`; `effective_at TS`; `expires_at TS NULL`; `version INT`. |
| `billing.tax_profiles` | `id UUID PK`; `owner_user_id UUID NULL`; `owner_organization_id UUID NULL`; `country_code CHAR(2)`; `tax_id_ciphertext BYTEA NULL`; `status TEXT`; `updated_at TS`. |

## Ads, growth, support, trust and platform

| Table | Fields and source-defined constraints |
|---|---|
| `ads.advertisers` | `id UUID PK`; `organization_id UUID`; `billing_account_id UUID`; `status TEXT`. |
| `ads.campaigns` | `id UUID PK`; `advertiser_id UUID`; `name TEXT`; `objective TEXT`; `budget_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `starts_at TS`; `ends_at TS NULL`. |
| `ads.ad_sets` | `id UUID PK`; `campaign_id UUID`; `placement TEXT`; `targeting_json JSONB`; `bid_minor BIGINT`; `budget_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`. |
| `ads.ads` | `id UUID PK`; `ad_set_id UUID`; `media_id UUID`; `click_url TEXT`; `status TEXT`; `review_status TEXT`. |
| `ads.ad_reviews` | `id UUID PK`; `ad_id UUID`; `reviewer_id UUID NULL`; `decision TEXT`; `reason_code TEXT NULL`; `created_at TS`; `decided_at TS NULL`. |
| `ads.placement_rules` | `id UUID PK`; `module TEXT`; `slot TEXT`; `cadence_json JSONB`; `frequency_cap INT`; `status TEXT`; `version INT`. |
| `ads.budget_reservations` | `id UUID PK`; `ad_set_id UUID`; `idempotency_key TEXT`; `amount_minor BIGINT`; `status TEXT`; `created_at TS`; `settled_at TS NULL`; `UNIQUE(ad_set_id, idempotency_key)`. Raw impression/click/view events are analytics data; PostgreSQL stores campaign, budget reservation, settlement and reconciliation aggregates. |
| `growth.referral_codes` | `id UUID PK`; `owner_user_id UUID`; `code TEXT UNIQUE`; `status TEXT`; `created_at TS`. |
| `growth.referrals` | `id UUID PK`; `code_id UUID`; `referee_user_id UUID`; `status TEXT`; `qualified_at TS NULL`; `reward_minor BIGINT NULL`; `currency_code CHAR(3) NULL`; referee uniqueness is required. |
| `growth.affiliate_accounts` | `id UUID PK`; `user_id UUID UNIQUE`; `status TEXT`; `payout_account_id UUID NULL`. |
| `growth.affiliate_commissions` | `id UUID PK`; `affiliate_account_id UUID`; `source_type TEXT`; `source_id UUID`; `amount_minor BIGINT`; `currency_code CHAR(3)`; `status TEXT`; `ledger_entry_id UUID NULL`; `created_at TS`. |
| `support.tickets` | `id UUID PK`; `requester_id UUID`; `assigned_staff_id UUID NULL`; `category TEXT`; `priority SMALLINT`; `status TEXT`; `created_at TS`; `updated_at TS`. |
| `support.ticket_messages` | `id UUID PK`; `ticket_id UUID`; `author_id UUID`; `body_text TEXT`; `visibility TEXT`; `created_at TS`. |
| `support.ticket_events` | `id UUID PK`; `ticket_id UUID`; `actor_id UUID`; `event_type TEXT`; `payload_json JSONB`; `occurred_at TS`. |
| `trust_safety.reports` | `id UUID PK`; `reporter_id UUID`; `target_type TEXT`; `target_id UUID`; `reason_code TEXT`; `evidence_ref TEXT NULL`; `status TEXT`; `created_at TS`. |
| `trust_safety.moderation_cases` | `id UUID PK`; `target_type TEXT`; `target_id UUID`; `queue TEXT`; `severity SMALLINT`; `assigned_to UUID NULL`; `status TEXT`; `created_at TS`; `closed_at TS NULL`. |
| `trust_safety.case_events` | `id UUID PK`; `case_id UUID`; `actor_id UUID`; `action TEXT`; `reason TEXT NULL`; `occurred_at TS`. |
| `trust_safety.appeals` | `id UUID PK`; `case_id UUID`; `appellant_id UUID`; `status TEXT`; `reviewer_id UUID NULL`; `submitted_at TS`; `decided_at TS NULL`. |
| `platform.media_assets` | `id UUID PK`; `owner_id UUID`; `object_key TEXT UNIQUE`; `storage_provider TEXT`; `mime_type TEXT`; `size_bytes BIGINT`; `checksum BYTEA`; `scan_status TEXT`; `created_at TS`; `retention_until TS NULL`. Metadata only; binary objects live in Google Cloud Storage. |
| `platform.notifications` | `created_at TS`; `id UUID`; `recipient_id UUID`; `type TEXT`; `entity_type TEXT NULL`; `entity_id UUID NULL`; `payload_json JSONB`; `read_at TS NULL`; `expires_at TS NULL`; `PK(created_at, id)`. The source states id is globally generated as UUIDv7; partitioned-table global uniqueness is not enforced by this PK. |
| `platform.notification_preferences` | `user_id UUID`; `channel TEXT`; `category TEXT`; `enabled BOOL`; `updated_at TS`; `PK(user_id, channel, category)`. |
| `platform.outbox_events` | `created_at TS`; `event_id UUID`; `aggregate_type TEXT`; `aggregate_id UUID`; `aggregate_version BIGINT`; `event_type TEXT`; `schema_version INT`; `payload_json JSONB`; `published_at TS NULL`; `attempt_count INT`; `next_attempt_at TS NULL`; `PK(created_at, event_id)`. Globally generated UUIDv7 event_id is not globally unique by DB constraint on a partitioned table. |
| `platform.inbox_dedup` | `consumer_name TEXT`; `event_id UUID`; `processed_at TS`; `PK(consumer_name, event_id)`. |
| `platform.idempotency_keys` | `scope TEXT`; `key TEXT`; `request_hash BYTEA`; `status TEXT`; `response_ref TEXT NULL`; `created_at TS`; `expires_at TS`; `PK(scope, key)`. Same key with a different request hash is rejected; TTL/cleanup is explicit and auditable. |
| `platform.audit_logs` | `occurred_at TS`; `event_id UUID`; `tenant_id UUID NULL`; `actor_id UUID NULL`; `action TEXT`; `target_type TEXT`; `target_id UUID NULL`; `correlation_id UUID NULL`; `details_json JSONB`; `PK(occurred_at, event_id)`; append-only. Keep secrets and unnecessary PII out. |
| `platform.feature_flags` | `flag_key TEXT PK`; `module TEXT`; `rule_json JSONB`; `status TEXT`; `updated_at TS`. |
| `platform.module_registry` | `module_id TEXT PK`; `version TEXT`; `manifest_json JSONB`; `status TEXT`; `registered_at TS`; `updated_at TS`. |
| `platform.config_entries` | `environment TEXT`; `config_key TEXT`; `value_json JSONB`; `version INT`; `updated_at TS`; `PK(environment, config_key)`. Not for secrets. |
| `platform.shard_directory` | `entity_kind TEXT`; `logical_shard_id INT`; `cluster_id TEXT`; `region TEXT`; `status TEXT`; `routing_version INT`; `moved_at TS NULL`; `PK(entity_kind, logical_shard_id)`. |

## Required webhook and reconciliation records

These additional records are specified later in the source's database/API implementation section and must be included in the database contract.

| Table | Fields and source-defined constraints |
|---|---|
| `platform.webhook_inbox` | `provider_code TEXT`; `provider_event_id TEXT`; `received_at TIMESTAMPTZ`; `payload_hash BYTEA`; `signature_verified_at TIMESTAMPTZ NULL`; `state TEXT`; `attempt_count INT`; `next_attempt_at TIMESTAMPTZ NULL`; `processed_at TIMESTAMPTZ NULL`; `UNIQUE(provider_code, provider_event_id)`. Index state/next_attempt_at for pending processing. |
| `wallet.reconciliation_runs` | `id UUID PK`; `provider_code TEXT`; `statement_ref TEXT`; `currency_code CHAR(3)`; `period_start TIMESTAMPTZ`; `period_end TIMESTAMPTZ`; `status TEXT`; `started_at TIMESTAMPTZ`; `completed_at TIMESTAMPTZ`. |
| `wallet.reconciliation_items` | `run_id UUID`; `external_ref TEXT`; `internal_ref UUID NULL`; `expected_minor BIGINT NULL`; `observed_minor BIGINT NULL`; `currency_code CHAR(3)`; `category TEXT`; `status TEXT`; `resolution_ref UUID NULL`; `PK(run_id, external_ref)`. |

Store only required/redacted webhook data or payload hashes. Raw-body retention and access require privacy/security approval.

## Source-to-implementation gaps (do not silently fill)

1. The source catalog is a logical schema, not a complete executable DDL specification. Several tables do not have explicit nullability/defaults, full FK definitions, or all unique/check rules.
2. The source says same-schema/same-shard FKs only; cross-schema/module/shard references use owner-defined ID/API/event contracts, not direct joins or FKs.
3. The source's module count wording and schema inventory are not identical: the catalog includes platform-wide schemas and more owners than the phrase “8 modules”. Keep the schema inventory as listed; resolve module-count language in the product/architecture decision log rather than deleting owners.
4. Indexes and partitioning remain query-, volume-, and retention-evidence driven. The examples are not blanket DDL instructions.
5. Provider selection, callback signature algorithm, raw webhook retention, final retention periods, exact data residency, and production SLO/RPO/RTO values remain decisions/evidence items.
6. The source's earning snapshots, analytics, feed, counters, leaderboard, search and other projections are not financial authority. Wallet ledger is the accounting source of truth.
7. Do not add securities-market candle tables based only on the “Stock Media” product name; the source explicitly says a financial market-data product has not been defined.
