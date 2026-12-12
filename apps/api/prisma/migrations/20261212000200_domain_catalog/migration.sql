-- Migration: 20261212000200_domain_catalog
-- Source: PROJECT-KNOWLEDGE/05-DATA-ENGINEERING/03-canonical-table-catalog.md
-- Scope: remaining 142 of 152 canonical catalog tables; foundation migration creates the other 10.
-- Nullability: fields marked NULL are nullable; unmarked fields are NOT NULL, following catalog notation.
-- No defaults or constraints beyond those explicitly represented in the catalog are invented.
-- Review cross-shard FK policy, table ownership, retention, query indexes and actual Cloud SQL version before production.

BEGIN;

CREATE SCHEMA IF NOT EXISTS "identity";
CREATE SCHEMA IF NOT EXISTS "private_data";
CREATE SCHEMA IF NOT EXISTS "social";
CREATE SCHEMA IF NOT EXISTS "quiz";
CREATE SCHEMA IF NOT EXISTS "forum";
CREATE SCHEMA IF NOT EXISTS "commerce";
CREATE SCHEMA IF NOT EXISTS "jobs";
CREATE SCHEMA IF NOT EXISTS "stock_media";
CREATE SCHEMA IF NOT EXISTS "blog";
CREATE SCHEMA IF NOT EXISTS "wallet";
CREATE SCHEMA IF NOT EXISTS "billing";
CREATE SCHEMA IF NOT EXISTS "ads";
CREATE SCHEMA IF NOT EXISTS "growth";
CREATE SCHEMA IF NOT EXISTS "support";
CREATE SCHEMA IF NOT EXISTS "trust_safety";
CREATE SCHEMA IF NOT EXISTS "platform";

CREATE TABLE "identity"."users" (
    "id" UUID NOT NULL,
    "username_key" TEXT NOT NULL,
    "display_name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "home_region" CHAR(2) NOT NULL,
    "locale" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    "version" INTEGER NOT NULL,
    CONSTRAINT "uq_users_username_key" UNIQUE ("username_key"),
    CONSTRAINT "pk_users" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."profiles" (
    "user_id" UUID NOT NULL,
    "bio" TEXT NOT NULL,
    "avatar_media_id" UUID,
    "cover_media_id" UUID,
    "visibility" TEXT NOT NULL,
    "website_url" TEXT,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "fk_profiles_user_id" FOREIGN KEY ("user_id") REFERENCES identity.users(id),
    CONSTRAINT "pk_profiles" PRIMARY KEY ("user_id")
);

CREATE TABLE "identity"."user_emails" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "email_normalized" TEXT NOT NULL,
    "verified_at" TIMESTAMPTZ,
    "is_primary" BOOLEAN NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "fk_user_emails_user_id" FOREIGN KEY ("user_id") REFERENCES identity.users(id),
    CONSTRAINT "uq_user_emails_email_normalized" UNIQUE ("email_normalized"),
    CONSTRAINT "pk_user_emails" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."auth_identities" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "provider_code" TEXT NOT NULL,
    "provider_subject" TEXT NOT NULL,
    "email_snapshot" TEXT,
    "linked_at" TIMESTAMPTZ NOT NULL,
    "revoked_at" TIMESTAMPTZ,
    CONSTRAINT "fk_auth_identities_user_id" FOREIGN KEY ("user_id") REFERENCES identity.users(id),
    CONSTRAINT "uq_auth_identities_1" UNIQUE ("provider_code", "provider_subject"),
    CONSTRAINT "pk_auth_identities" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."devices" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "client_type" TEXT NOT NULL,
    "push_token_ciphertext" BYTEA,
    "last_seen_at" TIMESTAMPTZ NOT NULL,
    "revoked_at" TIMESTAMPTZ,
    CONSTRAINT "pk_devices" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."user_preferences" (
    "user_id" UUID NOT NULL,
    "timezone" TEXT NOT NULL,
    "locale" TEXT NOT NULL,
    "privacy_settings" JSONB NOT NULL,
    "notification_settings" JSONB NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "fk_user_preferences_user_id" FOREIGN KEY ("user_id") REFERENCES identity.users(id),
    CONSTRAINT "pk_user_preferences" PRIMARY KEY ("user_id")
);

CREATE TABLE "identity"."organizations" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "home_region" CHAR(2) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_organizations_0" UNIQUE ("home_region", "slug"),
    CONSTRAINT "pk_organizations" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."organization_members" (
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role_code" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "joined_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_organization_members" PRIMARY KEY ("organization_id", "user_id")
);

CREATE TABLE "identity"."roles" (
    "id" UUID NOT NULL,
    "organization_id" UUID,
    "scope_type" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_roles" PRIMARY KEY ("id")
);

CREATE TABLE "identity"."permissions" (
    "permission_code" TEXT NOT NULL,
    "module" TEXT NOT NULL,
    "resource" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    CONSTRAINT "pk_permissions" PRIMARY KEY ("permission_code")
);

-- Catalog correction: role_id is named in this table's composite PK but omitted from its field list.
-- UUID matches identity.roles.id; no FK is added because the catalog does not declare one.
CREATE TABLE "identity"."role_permissions" (
    "role_id" UUID NOT NULL,
    "permission_code" TEXT NOT NULL,
    CONSTRAINT "fk_role_permissions_permission_code" FOREIGN KEY ("permission_code") REFERENCES identity.permissions(permission_code),
    CONSTRAINT "pk_role_permissions" PRIMARY KEY ("role_id", "permission_code")
);

CREATE TABLE "identity"."role_assignments" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role_id" UUID NOT NULL,
    "scope_type" TEXT NOT NULL,
    "scope_id" UUID,
    "granted_by" UUID NOT NULL,
    "starts_at" TIMESTAMPTZ NOT NULL,
    "expires_at" TIMESTAMPTZ,
    "revoked_at" TIMESTAMPTZ,
    CONSTRAINT "pk_role_assignments" PRIMARY KEY ("id")
);

CREATE TABLE "private_data"."kyc_cases" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "provider" TEXT NOT NULL,
    "country_code" CHAR(2) NOT NULL,
    "status" TEXT NOT NULL,
    "submitted_at" TIMESTAMPTZ NOT NULL,
    "reviewed_at" TIMESTAMPTZ,
    "retention_until" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_kyc_cases" PRIMARY KEY ("id")
);

CREATE TABLE "private_data"."kyc_documents" (
    "id" UUID NOT NULL,
    "case_id" UUID NOT NULL,
    "document_type" TEXT NOT NULL,
    "encrypted_object_ref" TEXT NOT NULL,
    "sha256" BYTEA NOT NULL,
    "uploaded_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "fk_kyc_documents_case_id" FOREIGN KEY ("case_id") REFERENCES private_data.kyc_cases(id),
    CONSTRAINT "pk_kyc_documents" PRIMARY KEY ("id")
);

CREATE TABLE "social"."posts" (
    "id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "group_id" UUID,
    "body_text" TEXT,
    "body_json" JSONB,
    "visibility" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "comments_allowed" BOOLEAN NOT NULL,
    "published_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    "version" INTEGER NOT NULL,
    CONSTRAINT "pk_posts" PRIMARY KEY ("id")
);

CREATE TABLE "social"."post_media" (
    "post_id" UUID NOT NULL,
    "position" SMALLINT NOT NULL,
    "media_id" UUID NOT NULL,
    "alt_text" TEXT,
    CONSTRAINT "pk_post_media" PRIMARY KEY ("post_id", "position")
);

CREATE TABLE "social"."comments" (
    "id" UUID NOT NULL,
    "post_id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "parent_comment_id" UUID,
    "body_text" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_comments" PRIMARY KEY ("id")
);

CREATE TABLE "social"."follow_edges" (
    "follower_id" UUID NOT NULL,
    "followee_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_follow_edges" PRIMARY KEY ("follower_id", "followee_id"),
    CONSTRAINT "ck_follow_edges_1" CHECK (follower_id <> followee_id)
);

CREATE TABLE "social"."follow_edges_in" (
    "followee_id" UUID NOT NULL,
    "follower_id" UUID NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "source_version" BIGINT NOT NULL,
    CONSTRAINT "pk_follow_edges_in" PRIMARY KEY ("followee_id", "follower_id")
);

CREATE TABLE "social"."friend_requests" (
    "id" UUID NOT NULL,
    "requester_id" UUID NOT NULL,
    "recipient_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "responded_at" TIMESTAMPTZ,
    CONSTRAINT "pk_friend_requests" PRIMARY KEY ("id")
);

CREATE TABLE "social"."friendships" (
    "low_user_id" UUID NOT NULL,
    "high_user_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "accepted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_friendships" PRIMARY KEY ("low_user_id", "high_user_id"),
    CONSTRAINT "ck_friendships_1" CHECK (low_user_id < high_user_id)
);

CREATE TABLE "social"."blocks" (
    "blocker_id" UUID NOT NULL,
    "blocked_id" UUID NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_blocks" PRIMARY KEY ("blocker_id", "blocked_id")
);

CREATE TABLE "social"."reactions" (
    "post_id" UUID NOT NULL,
    "actor_id" UUID NOT NULL,
    "reaction_type" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_reactions" PRIMARY KEY ("post_id", "actor_id", "reaction_type")
);

CREATE TABLE "social"."post_counters" (
    "post_id" UUID NOT NULL,
    "likes_count" BIGINT NOT NULL,
    "comments_count" BIGINT NOT NULL,
    "shares_count" BIGINT NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_post_counters" PRIMARY KEY ("post_id")
);

CREATE TABLE "social"."groups" (
    "id" UUID NOT NULL,
    "owner_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "visibility" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_groups" PRIMARY KEY ("id")
);

CREATE TABLE "social"."group_members" (
    "group_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "joined_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_group_members" PRIMARY KEY ("group_id", "user_id")
);

CREATE TABLE "social"."stories" (
    "id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "media_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "expires_at" TIMESTAMPTZ NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_stories" PRIMARY KEY ("id")
);

CREATE TABLE "social"."conversations" (
    "id" UUID NOT NULL,
    "conversation_type" TEXT NOT NULL,
    "created_by" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "last_message_id" UUID,
    "last_message_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_conversations" PRIMARY KEY ("id")
);

CREATE TABLE "social"."conversation_members" (
    "conversation_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role" TEXT NOT NULL,
    "joined_at" TIMESTAMPTZ NOT NULL,
    "left_at" TIMESTAMPTZ,
    "last_read_message_id" UUID,
    "muted_until" TIMESTAMPTZ,
    "last_activity_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_conversation_members" PRIMARY KEY ("conversation_id", "user_id")
);

CREATE TABLE "social"."messages" (
    "conversation_id" UUID NOT NULL,
    "bucket_start" DATE NOT NULL,
    "message_id" UUID NOT NULL,
    "sender_id" UUID NOT NULL,
    "kind" TEXT NOT NULL,
    "body_text" TEXT,
    "reply_to_message_id" UUID,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "edited_at" TIMESTAMPTZ,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_messages" PRIMARY KEY ("conversation_id", "bucket_start", "message_id")
);

CREATE TABLE "social"."message_attachments" (
    "conversation_id" UUID NOT NULL,
    "bucket_start" DATE NOT NULL,
    "message_id" UUID NOT NULL,
    "position" SMALLINT NOT NULL,
    "media_id" UUID NOT NULL,
    CONSTRAINT "pk_message_attachments" PRIMARY KEY ("conversation_id", "bucket_start", "message_id", "position")
);

CREATE TABLE "quiz"."quizzes" (
    "id" UUID NOT NULL,
    "creator_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "visibility" TEXT NOT NULL,
    "current_version_id" UUID,
    "created_at" TIMESTAMPTZ NOT NULL,
    "published_at" TIMESTAMPTZ,
    CONSTRAINT "pk_quizzes" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."quiz_versions" (
    "id" UUID NOT NULL,
    "quiz_id" UUID NOT NULL,
    "version_no" INTEGER NOT NULL,
    "settings" JSONB NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_quiz_versions_0" UNIQUE ("quiz_id", "version_no"),
    CONSTRAINT "pk_quiz_versions" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."questions" (
    "id" UUID NOT NULL,
    "quiz_version_id" UUID NOT NULL,
    "position" INTEGER NOT NULL,
    "question_type" TEXT NOT NULL,
    "prompt_json" JSONB NOT NULL,
    "points" NUMERIC(8,2) NOT NULL,
    "required" BOOLEAN NOT NULL,
    CONSTRAINT "pk_questions" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."question_options" (
    "id" UUID NOT NULL,
    "question_id" UUID NOT NULL,
    "position" SMALLINT NOT NULL,
    "option_json" JSONB NOT NULL,
    CONSTRAINT "pk_question_options" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."answer_keys" (
    "question_id" UUID NOT NULL,
    "answer_json" JSONB NOT NULL,
    "explanation" TEXT,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_answer_keys" PRIMARY KEY ("question_id")
);

CREATE TABLE "quiz"."attempts" (
    "id" UUID NOT NULL,
    "quiz_id" UUID NOT NULL,
    "quiz_version_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "started_at" TIMESTAMPTZ NOT NULL,
    "submitted_at" TIMESTAMPTZ,
    "score" NUMERIC(10,2),
    "idempotency_key" TEXT NOT NULL,
    CONSTRAINT "pk_attempts" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."attempt_answers" (
    "attempt_id" UUID NOT NULL,
    "question_id" UUID NOT NULL,
    "answer_json" JSONB NOT NULL,
    "awarded_points" NUMERIC(8,2) NOT NULL,
    "answered_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_attempt_answers" PRIMARY KEY ("attempt_id", "question_id")
);

CREATE TABLE "quiz"."leaderboard_projection" (
    "quiz_id" UUID NOT NULL,
    "period_start" TIMESTAMPTZ NOT NULL,
    "user_id" UUID NOT NULL,
    "score" NUMERIC(12,2) NOT NULL,
    "rank" BIGINT NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_leaderboard_projection" PRIMARY KEY ("quiz_id", "period_start", "user_id")
);

CREATE TABLE "quiz"."badges" (
    "id" UUID NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "criteria_json" JSONB NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "uq_badges_code" UNIQUE ("code"),
    CONSTRAINT "pk_badges" PRIMARY KEY ("id")
);

CREATE TABLE "quiz"."user_badges" (
    "user_id" UUID NOT NULL,
    "badge_id" UUID NOT NULL,
    "awarded_at" TIMESTAMPTZ NOT NULL,
    "source_attempt_id" UUID,
    CONSTRAINT "pk_user_badges" PRIMARY KEY ("user_id", "badge_id")
);

CREATE TABLE "forum"."categories" (
    "id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "parent_id" UUID,
    "name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "sort_order" INTEGER NOT NULL,
    CONSTRAINT "uq_categories_slug" UNIQUE ("slug"),
    CONSTRAINT "pk_categories" PRIMARY KEY ("id")
);

CREATE TABLE "forum"."threads" (
    "id" UUID NOT NULL,
    "category_id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "body_text" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "pinned_until" TIMESTAMPTZ,
    "last_activity_at" TIMESTAMPTZ NOT NULL,
    "reply_count" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_threads" PRIMARY KEY ("id")
);

CREATE TABLE "forum"."replies" (
    "id" UUID NOT NULL,
    "thread_id" UUID NOT NULL,
    "parent_reply_id" UUID,
    "author_id" UUID NOT NULL,
    "body_text" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_replies" PRIMARY KEY ("id")
);

CREATE TABLE "forum"."tags" (
    "id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    CONSTRAINT "uq_tags_slug" UNIQUE ("slug"),
    CONSTRAINT "pk_tags" PRIMARY KEY ("id")
);

CREATE TABLE "forum"."thread_tags" (
    "thread_id" UUID NOT NULL,
    "tag_id" UUID NOT NULL,
    CONSTRAINT "pk_thread_tags" PRIMARY KEY ("thread_id", "tag_id")
);

CREATE TABLE "forum"."thread_votes" (
    "thread_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "value" SMALLINT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_thread_votes" PRIMARY KEY ("thread_id", "user_id")
);

CREATE TABLE "forum"."reply_votes" (
    "reply_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "value" SMALLINT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_reply_votes" PRIMARY KEY ("reply_id", "user_id")
);

CREATE TABLE "forum"."reputation_events" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "source_type" TEXT NOT NULL,
    "source_id" UUID NOT NULL,
    "delta" INTEGER NOT NULL,
    "occurred_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_reputation_events_0" UNIQUE ("user_id", "source_type", "source_id"),
    CONSTRAINT "pk_reputation_events" PRIMARY KEY ("id")
);

CREATE TABLE "forum"."moderation_reports" (
    "id" UUID NOT NULL,
    "reporter_id" UUID NOT NULL,
    "target_type" TEXT NOT NULL,
    "target_id" UUID NOT NULL,
    "reason_code" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "assigned_to" UUID,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_moderation_reports" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."stores" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID NOT NULL,
    "organization_id" UUID,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "base_currency" CHAR(3) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_stores" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."products" (
    "id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "category_id" UUID,
    "status" TEXT NOT NULL,
    "published_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_products" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."product_variants" (
    "id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "product_id" UUID NOT NULL,
    "sku" TEXT NOT NULL,
    "options_json" JSONB NOT NULL,
    "price_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_product_variants_0" UNIQUE ("store_id", "sku"),
    CONSTRAINT "pk_product_variants" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."inventory_balances" (
    "store_id" UUID NOT NULL,
    "warehouse_id" UUID NOT NULL,
    "variant_id" UUID NOT NULL,
    "on_hand_qty" BIGINT NOT NULL,
    "reserved_qty" BIGINT NOT NULL,
    "version" INTEGER NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_inventory_balances" PRIMARY KEY ("store_id", "warehouse_id", "variant_id"),
    CONSTRAINT "ck_inventory_balances_1" CHECK (on_hand_qty >= 0 AND reserved_qty >= 0)
);

CREATE TABLE "commerce"."inventory_reservations" (
    "id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "order_id" UUID NOT NULL,
    "variant_id" UUID NOT NULL,
    "quantity" BIGINT NOT NULL,
    "state" TEXT NOT NULL,
    "expires_at" TIMESTAMPTZ NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_inventory_reservations" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."inventory_movements" (
    "id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "warehouse_id" UUID NOT NULL,
    "variant_id" UUID NOT NULL,
    "quantity_delta" BIGINT NOT NULL,
    "reason" TEXT NOT NULL,
    "reference_type" TEXT NOT NULL,
    "reference_id" UUID NOT NULL,
    "occurred_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_inventory_movements" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."carts" (
    "id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "expires_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_carts" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."cart_items" (
    "cart_id" UUID NOT NULL,
    "variant_id" UUID NOT NULL,
    "quantity" INTEGER NOT NULL,
    "price_snapshot_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_cart_items" PRIMARY KEY ("cart_id", "variant_id")
);

CREATE TABLE "commerce"."checkout_sessions" (
    "id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "idempotency_key" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "total_minor" BIGINT NOT NULL,
    "expires_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_checkout_sessions_0" UNIQUE ("buyer_id", "idempotency_key"),
    CONSTRAINT "pk_checkout_sessions" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."orders" (
    "id" UUID NOT NULL,
    "checkout_id" UUID NOT NULL,
    "store_id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "subtotal_minor" BIGINT NOT NULL,
    "tax_minor" BIGINT NOT NULL,
    "shipping_minor" BIGINT NOT NULL,
    "total_minor" BIGINT NOT NULL,
    "placed_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_orders" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."order_items" (
    "order_id" UUID NOT NULL,
    "line_no" SMALLINT NOT NULL,
    "product_id" UUID,
    "variant_id" UUID,
    "sku_snapshot" TEXT NOT NULL,
    "title_snapshot" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "unit_price_minor" BIGINT NOT NULL,
    "tax_minor" BIGINT NOT NULL,
    "line_total_minor" BIGINT NOT NULL,
    CONSTRAINT "pk_order_items" PRIMARY KEY ("order_id", "line_no")
);

CREATE TABLE "commerce"."payment_intents" (
    "id" UUID NOT NULL,
    "order_id" UUID NOT NULL,
    "provider" TEXT NOT NULL,
    "provider_intent_ref" TEXT,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "idempotency_key" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_payment_intents_0" UNIQUE ("provider", "idempotency_key"),
    CONSTRAINT "pk_payment_intents" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."payment_attempts" (
    "id" UUID NOT NULL,
    "payment_intent_id" UUID NOT NULL,
    "provider_reference" TEXT,
    "status" TEXT NOT NULL,
    "failure_code" TEXT,
    "attempted_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_payment_attempts" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."refunds" (
    "id" UUID NOT NULL,
    "payment_intent_id" UUID NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "provider_reference" TEXT,
    "idempotency_key" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_refunds_0" UNIQUE ("payment_intent_id", "idempotency_key"),
    CONSTRAINT "pk_refunds" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."shipments" (
    "id" UUID NOT NULL,
    "order_id" UUID NOT NULL,
    "carrier" TEXT NOT NULL,
    "tracking_code" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "shipped_at" TIMESTAMPTZ,
    "delivered_at" TIMESTAMPTZ,
    CONSTRAINT "pk_shipments" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."returns" (
    "id" UUID NOT NULL,
    "order_id" UUID NOT NULL,
    "requested_by" UUID NOT NULL,
    "reason_code" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "requested_at" TIMESTAMPTZ NOT NULL,
    "resolved_at" TIMESTAMPTZ,
    CONSTRAINT "pk_returns" PRIMARY KEY ("id")
);

CREATE TABLE "commerce"."reviews" (
    "id" UUID NOT NULL,
    "product_id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "order_item_id" UUID NOT NULL,
    "rating" SMALLINT NOT NULL,
    "body_text" TEXT,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_reviews" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."companies" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "owner_user_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_companies" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."job_listings" (
    "id" UUID NOT NULL,
    "company_id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "body_text" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "employment_type" TEXT NOT NULL,
    "location_json" JSONB NOT NULL,
    "salary_min_minor" BIGINT,
    "salary_max_minor" BIGINT,
    "currency_code" CHAR(3),
    "pay_period" TEXT,
    "published_at" TIMESTAMPTZ,
    "expires_at" TIMESTAMPTZ,
    CONSTRAINT "pk_job_listings" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."resumes" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "media_object_id" UUID NOT NULL,
    "visibility" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_resumes" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."applications" (
    "id" UUID NOT NULL,
    "job_id" UUID NOT NULL,
    "applicant_id" UUID NOT NULL,
    "resume_id" UUID,
    "status" TEXT NOT NULL,
    "cover_letter" TEXT,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_applications_0" UNIQUE ("job_id", "applicant_id"),
    CONSTRAINT "pk_applications" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."skills" (
    "id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    CONSTRAINT "uq_skills_slug" UNIQUE ("slug"),
    CONSTRAINT "pk_skills" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."job_skills" (
    "job_id" UUID NOT NULL,
    "skill_id" UUID NOT NULL,
    "importance" SMALLINT NOT NULL,
    CONSTRAINT "pk_job_skills" PRIMARY KEY ("job_id", "skill_id")
);

CREATE TABLE "jobs"."user_skills" (
    "user_id" UUID NOT NULL,
    "skill_id" UUID NOT NULL,
    "proficiency" SMALLINT,
    "verified_at" TIMESTAMPTZ,
    CONSTRAINT "pk_user_skills" PRIMARY KEY ("user_id", "skill_id")
);

CREATE TABLE "jobs"."interviews" (
    "id" UUID NOT NULL,
    "application_id" UUID NOT NULL,
    "scheduled_at" TIMESTAMPTZ NOT NULL,
    "duration_min" SMALLINT NOT NULL,
    "mode" TEXT NOT NULL,
    "meeting_ref" TEXT,
    "status" TEXT NOT NULL,
    "feedback_json" JSONB,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_interviews" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."application_events" (
    "id" UUID NOT NULL,
    "application_id" UUID NOT NULL,
    "actor_id" UUID NOT NULL,
    "event_type" TEXT NOT NULL,
    "payload_json" JSONB NOT NULL,
    "occurred_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_application_events" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."gigs" (
    "id" UUID NOT NULL,
    "seller_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "category_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "price_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_gigs" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."contracts" (
    "id" UUID NOT NULL,
    "gig_id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "seller_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "total_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_contracts" PRIMARY KEY ("id")
);

CREATE TABLE "jobs"."milestones" (
    "id" UUID NOT NULL,
    "contract_id" UUID NOT NULL,
    "sequence_no" SMALLINT NOT NULL,
    "title" TEXT NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "status" TEXT NOT NULL,
    "due_at" TIMESTAMPTZ,
    "accepted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_milestones" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."contributor_profiles" (
    "user_id" UUID NOT NULL,
    "display_name" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "payout_account_id" UUID,
    "tax_profile_id" UUID,
    CONSTRAINT "pk_contributor_profiles" PRIMARY KEY ("user_id")
);

CREATE TABLE "stock_media"."assets" (
    "id" UUID NOT NULL,
    "contributor_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "asset_type" TEXT NOT NULL,
    "category_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "current_version_id" UUID,
    "published_at" TIMESTAMPTZ,
    CONSTRAINT "pk_assets" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."asset_versions" (
    "id" UUID NOT NULL,
    "asset_id" UUID NOT NULL,
    "version_no" INTEGER NOT NULL,
    "moderation_status" TEXT NOT NULL,
    "metadata_json" JSONB NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_asset_versions" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."asset_files" (
    "id" UUID NOT NULL,
    "asset_version_id" UUID NOT NULL,
    "rendition" TEXT NOT NULL,
    "object_key" TEXT NOT NULL,
    "mime_type" TEXT NOT NULL,
    "size_bytes" BIGINT NOT NULL,
    "checksum" BYTEA NOT NULL,
    "width" INTEGER,
    "height" INTEGER,
    "duration_ms" BIGINT,
    CONSTRAINT "pk_asset_files" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."licenses" (
    "id" UUID NOT NULL,
    "code" TEXT NOT NULL,
    "terms_version" INTEGER NOT NULL,
    "terms_json" JSONB NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_licenses" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."collections" (
    "id" UUID NOT NULL,
    "owner_id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "visibility" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_collections" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."collection_assets" (
    "collection_id" UUID NOT NULL,
    "asset_id" UUID NOT NULL,
    "added_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_collection_assets" PRIMARY KEY ("collection_id", "asset_id")
);

CREATE TABLE "stock_media"."asset_purchases" (
    "id" UUID NOT NULL,
    "buyer_id" UUID NOT NULL,
    "asset_id" UUID NOT NULL,
    "license_id" UUID NOT NULL,
    "order_id" UUID NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_asset_purchases" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."download_grants" (
    "id" UUID NOT NULL,
    "purchase_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "expires_at" TIMESTAMPTZ NOT NULL,
    "download_limit" INTEGER NOT NULL,
    "remaining_downloads" INTEGER NOT NULL,
    CONSTRAINT "pk_download_grants" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."submissions" (
    "id" UUID NOT NULL,
    "contributor_id" UUID NOT NULL,
    "asset_id" UUID NOT NULL,
    "submitted_at" TIMESTAMPTZ NOT NULL,
    "moderation_status" TEXT NOT NULL,
    "reviewer_id" UUID,
    "reviewed_at" TIMESTAMPTZ,
    "feedback" TEXT,
    CONSTRAINT "pk_submissions" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."royalty_accruals" (
    "id" UUID NOT NULL,
    "contributor_id" UUID NOT NULL,
    "asset_purchase_id" UUID NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "ledger_entry_id" UUID,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_royalty_accruals_0" UNIQUE ("asset_purchase_id", "contributor_id"),
    CONSTRAINT "pk_royalty_accruals" PRIMARY KEY ("id")
);

CREATE TABLE "stock_media"."royalty_statements" (
    "id" UUID NOT NULL,
    "contributor_id" UUID NOT NULL,
    "period_start" DATE NOT NULL,
    "period_end" DATE NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "payable_minor" BIGINT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_royalty_statements_0" UNIQUE ("contributor_id", "period_start", "period_end", "currency_code"),
    CONSTRAINT "pk_royalty_statements" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."publications" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "custom_domain" TEXT,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_publications" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."publication_members" (
    "publication_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "joined_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_publication_members" PRIMARY KEY ("publication_id", "user_id")
);

CREATE TABLE "blog"."posts" (
    "id" UUID NOT NULL,
    "publication_id" UUID,
    "author_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "excerpt" TEXT NOT NULL,
    "content_json" JSONB NOT NULL,
    "version_no" INTEGER NOT NULL,
    "status" TEXT NOT NULL,
    "visibility" TEXT NOT NULL,
    "published_at" TIMESTAMPTZ,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    "deleted_at" TIMESTAMPTZ,
    CONSTRAINT "pk_posts" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."post_versions" (
    "id" UUID NOT NULL,
    "post_id" UUID NOT NULL,
    "version_no" INTEGER NOT NULL,
    "editor_id" UUID NOT NULL,
    "content_json" JSONB NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_post_versions_0" UNIQUE ("post_id", "version_no"),
    CONSTRAINT "pk_post_versions" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."series" (
    "id" UUID NOT NULL,
    "publication_id" UUID,
    "author_id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_series_0" UNIQUE ("author_id", "slug"),
    CONSTRAINT "pk_series" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."series_posts" (
    "series_id" UUID NOT NULL,
    "post_id" UUID NOT NULL,
    "position" INTEGER NOT NULL,
    CONSTRAINT "pk_series_posts" PRIMARY KEY ("series_id", "post_id"),
    CONSTRAINT "uq_series_posts_1" UNIQUE ("series_id", "position")
);

CREATE TABLE "blog"."topics" (
    "id" UUID NOT NULL,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    CONSTRAINT "uq_topics_slug" UNIQUE ("slug"),
    CONSTRAINT "pk_topics" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."post_topics" (
    "post_id" UUID NOT NULL,
    "topic_id" UUID NOT NULL,
    CONSTRAINT "pk_post_topics" PRIMARY KEY ("post_id", "topic_id")
);

CREATE TABLE "blog"."comments" (
    "id" UUID NOT NULL,
    "post_id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "parent_comment_id" UUID,
    "body_text" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_comments" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."bookmarks" (
    "user_id" UUID NOT NULL,
    "post_id" UUID NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_bookmarks" PRIMARY KEY ("user_id", "post_id")
);

CREATE TABLE "blog"."reactions" (
    "post_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "reaction_type" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_reactions" PRIMARY KEY ("post_id", "user_id", "reaction_type")
);

CREATE TABLE "blog"."author_subscriptions" (
    "id" UUID NOT NULL,
    "subscriber_id" UUID NOT NULL,
    "author_id" UUID,
    "publication_id" UUID,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_author_subscriptions" PRIMARY KEY ("id"),
    CONSTRAINT "ck_author_subscriptions_one_target" CHECK (num_nonnulls("author_id", "publication_id") = 1)
);

CREATE TABLE "blog"."newsletter_issues" (
    "id" UUID NOT NULL,
    "publication_id" UUID NOT NULL,
    "post_id" UUID,
    "subject" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "scheduled_at" TIMESTAMPTZ,
    "sent_at" TIMESTAMPTZ,
    "provider_job_id" TEXT,
    CONSTRAINT "pk_newsletter_issues" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."partner_applications" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "applied_at" TIMESTAMPTZ NOT NULL,
    "reviewed_by" UUID,
    "reviewed_at" TIMESTAMPTZ,
    CONSTRAINT "pk_partner_applications" PRIMARY KEY ("id")
);

CREATE TABLE "blog"."earning_snapshots" (
    "author_id" UUID NOT NULL,
    "period_start" DATE NOT NULL,
    "period_end" DATE NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "source_count" BIGINT NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_earning_snapshots" PRIMARY KEY ("author_id", "period_start")
);

CREATE TABLE "wallet"."payouts" (
    "id" UUID NOT NULL,
    "account_id" UUID NOT NULL,
    "provider" TEXT NOT NULL,
    "provider_payout_ref" TEXT,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "idempotency_key" TEXT NOT NULL,
    "requested_at" TIMESTAMPTZ NOT NULL,
    "settled_at" TIMESTAMPTZ,
    CONSTRAINT "pk_payouts" PRIMARY KEY ("id")
);

CREATE TABLE "wallet"."payout_items" (
    "payout_id" UUID NOT NULL,
    "ledger_entry_id" UUID NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    CONSTRAINT "pk_payout_items" PRIMARY KEY ("payout_id", "ledger_entry_id")
);

CREATE TABLE "billing"."plans" (
    "id" UUID NOT NULL,
    "code" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "price_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "interval" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "effective_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_plans" PRIMARY KEY ("id")
);

CREATE TABLE "billing"."subscriptions" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID,
    "owner_organization_id" UUID,
    "plan_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "current_period_start" TIMESTAMPTZ NOT NULL,
    "current_period_end" TIMESTAMPTZ NOT NULL,
    "cancel_at" TIMESTAMPTZ,
    "provider_subscription_ref" TEXT,
    CONSTRAINT "pk_subscriptions" PRIMARY KEY ("id"),
    CONSTRAINT "ck_subscriptions_one_owner" CHECK (num_nonnulls("owner_user_id", "owner_organization_id") = 1)
);

CREATE TABLE "billing"."subscription_items" (
    "id" UUID NOT NULL,
    "subscription_id" UUID NOT NULL,
    "entitlement_code" TEXT NOT NULL,
    "quantity" BIGINT NOT NULL,
    "source_id" UUID NOT NULL,
    CONSTRAINT "pk_subscription_items" PRIMARY KEY ("id")
);

CREATE TABLE "billing"."invoices" (
    "id" UUID NOT NULL,
    "customer_user_id" UUID,
    "customer_organization_id" UUID,
    "status" TEXT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "subtotal_minor" BIGINT NOT NULL,
    "tax_minor" BIGINT NOT NULL,
    "total_minor" BIGINT NOT NULL,
    "issued_at" TIMESTAMPTZ NOT NULL,
    "due_at" TIMESTAMPTZ,
    "paid_at" TIMESTAMPTZ,
    CONSTRAINT "pk_invoices" PRIMARY KEY ("id")
);

CREATE TABLE "billing"."invoice_lines" (
    "invoice_id" UUID NOT NULL,
    "line_no" SMALLINT NOT NULL,
    "description" TEXT NOT NULL,
    "quantity" NUMERIC(12,3) NOT NULL,
    "unit_price_minor" BIGINT NOT NULL,
    "tax_minor" BIGINT NOT NULL,
    "total_minor" BIGINT NOT NULL,
    "period_start" TIMESTAMPTZ,
    "period_end" TIMESTAMPTZ,
    CONSTRAINT "pk_invoice_lines" PRIMARY KEY ("invoice_id", "line_no")
);

CREATE TABLE "billing"."entitlement_grants" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID,
    "owner_organization_id" UUID,
    "entitlement_code" TEXT NOT NULL,
    "value_json" JSONB NOT NULL,
    "source_type" TEXT NOT NULL,
    "source_id" UUID NOT NULL,
    "starts_at" TIMESTAMPTZ NOT NULL,
    "expires_at" TIMESTAMPTZ,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_entitlement_grants" PRIMARY KEY ("id")
);

CREATE TABLE "billing"."fee_rules" (
    "id" UUID NOT NULL,
    "module" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "level" TEXT NOT NULL,
    "plan_id" UUID,
    "country_code" CHAR(2) NOT NULL,
    "fee_bps" INTEGER NOT NULL,
    "min_fee_minor" BIGINT,
    "currency_code" CHAR(3) NOT NULL,
    "effective_at" TIMESTAMPTZ NOT NULL,
    "expires_at" TIMESTAMPTZ,
    "version" INTEGER NOT NULL,
    CONSTRAINT "pk_fee_rules" PRIMARY KEY ("id")
);

CREATE TABLE "billing"."tax_profiles" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID,
    "owner_organization_id" UUID,
    "country_code" CHAR(2) NOT NULL,
    "tax_id_ciphertext" BYTEA,
    "status" TEXT NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_tax_profiles" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."advertisers" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "billing_account_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_advertisers" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."campaigns" (
    "id" UUID NOT NULL,
    "advertiser_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "objective" TEXT NOT NULL,
    "budget_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "starts_at" TIMESTAMPTZ NOT NULL,
    "ends_at" TIMESTAMPTZ,
    CONSTRAINT "pk_campaigns" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."ad_sets" (
    "id" UUID NOT NULL,
    "campaign_id" UUID NOT NULL,
    "placement" TEXT NOT NULL,
    "targeting_json" JSONB NOT NULL,
    "bid_minor" BIGINT NOT NULL,
    "budget_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    CONSTRAINT "pk_ad_sets" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."ads" (
    "id" UUID NOT NULL,
    "ad_set_id" UUID NOT NULL,
    "media_id" UUID NOT NULL,
    "click_url" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "review_status" TEXT NOT NULL,
    CONSTRAINT "pk_ads" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."ad_reviews" (
    "id" UUID NOT NULL,
    "ad_id" UUID NOT NULL,
    "reviewer_id" UUID,
    "decision" TEXT NOT NULL,
    "reason_code" TEXT,
    "created_at" TIMESTAMPTZ NOT NULL,
    "decided_at" TIMESTAMPTZ,
    CONSTRAINT "pk_ad_reviews" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."placement_rules" (
    "id" UUID NOT NULL,
    "module" TEXT NOT NULL,
    "slot" TEXT NOT NULL,
    "cadence_json" JSONB NOT NULL,
    "frequency_cap" INTEGER NOT NULL,
    "status" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    CONSTRAINT "pk_placement_rules" PRIMARY KEY ("id")
);

CREATE TABLE "ads"."budget_reservations" (
    "id" UUID NOT NULL,
    "ad_set_id" UUID NOT NULL,
    "idempotency_key" TEXT NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "settled_at" TIMESTAMPTZ,
    CONSTRAINT "uq_budget_reservations_0" UNIQUE ("ad_set_id", "idempotency_key"),
    CONSTRAINT "pk_budget_reservations" PRIMARY KEY ("id")
);

CREATE TABLE "growth"."referral_codes" (
    "id" UUID NOT NULL,
    "owner_user_id" UUID NOT NULL,
    "code" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "uq_referral_codes_code" UNIQUE ("code"),
    CONSTRAINT "pk_referral_codes" PRIMARY KEY ("id")
);

CREATE TABLE "growth"."referrals" (
    "id" UUID NOT NULL,
    "code_id" UUID NOT NULL,
    "referee_user_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "qualified_at" TIMESTAMPTZ,
    "reward_minor" BIGINT,
    "currency_code" CHAR(3),
    CONSTRAINT "pk_referrals" PRIMARY KEY ("id")
);

CREATE TABLE "growth"."affiliate_accounts" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "payout_account_id" UUID,
    CONSTRAINT "uq_affiliate_accounts_user_id" UNIQUE ("user_id"),
    CONSTRAINT "pk_affiliate_accounts" PRIMARY KEY ("id")
);

CREATE TABLE "growth"."affiliate_commissions" (
    "id" UUID NOT NULL,
    "affiliate_account_id" UUID NOT NULL,
    "source_type" TEXT NOT NULL,
    "source_id" UUID NOT NULL,
    "amount_minor" BIGINT NOT NULL,
    "currency_code" CHAR(3) NOT NULL,
    "status" TEXT NOT NULL,
    "ledger_entry_id" UUID,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_affiliate_commissions" PRIMARY KEY ("id")
);

CREATE TABLE "support"."tickets" (
    "id" UUID NOT NULL,
    "requester_id" UUID NOT NULL,
    "assigned_staff_id" UUID,
    "category" TEXT NOT NULL,
    "priority" SMALLINT NOT NULL,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_tickets" PRIMARY KEY ("id")
);

CREATE TABLE "support"."ticket_messages" (
    "id" UUID NOT NULL,
    "ticket_id" UUID NOT NULL,
    "author_id" UUID NOT NULL,
    "body_text" TEXT NOT NULL,
    "visibility" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_ticket_messages" PRIMARY KEY ("id")
);

CREATE TABLE "support"."ticket_events" (
    "id" UUID NOT NULL,
    "ticket_id" UUID NOT NULL,
    "actor_id" UUID NOT NULL,
    "event_type" TEXT NOT NULL,
    "payload_json" JSONB NOT NULL,
    "occurred_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_ticket_events" PRIMARY KEY ("id")
);

CREATE TABLE "trust_safety"."reports" (
    "id" UUID NOT NULL,
    "reporter_id" UUID NOT NULL,
    "target_type" TEXT NOT NULL,
    "target_id" UUID NOT NULL,
    "reason_code" TEXT NOT NULL,
    "evidence_ref" TEXT,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_reports" PRIMARY KEY ("id")
);

CREATE TABLE "trust_safety"."moderation_cases" (
    "id" UUID NOT NULL,
    "target_type" TEXT NOT NULL,
    "target_id" UUID NOT NULL,
    "queue" TEXT NOT NULL,
    "severity" SMALLINT NOT NULL,
    "assigned_to" UUID,
    "status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "closed_at" TIMESTAMPTZ,
    CONSTRAINT "pk_moderation_cases" PRIMARY KEY ("id")
);

CREATE TABLE "trust_safety"."case_events" (
    "id" UUID NOT NULL,
    "case_id" UUID NOT NULL,
    "actor_id" UUID NOT NULL,
    "action" TEXT NOT NULL,
    "reason" TEXT,
    "occurred_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_case_events" PRIMARY KEY ("id")
);

CREATE TABLE "trust_safety"."appeals" (
    "id" UUID NOT NULL,
    "case_id" UUID NOT NULL,
    "appellant_id" UUID NOT NULL,
    "status" TEXT NOT NULL,
    "reviewer_id" UUID,
    "submitted_at" TIMESTAMPTZ NOT NULL,
    "decided_at" TIMESTAMPTZ,
    CONSTRAINT "pk_appeals" PRIMARY KEY ("id")
);

CREATE TABLE "platform"."media_assets" (
    "id" UUID NOT NULL,
    "owner_id" UUID NOT NULL,
    "object_key" TEXT NOT NULL,
    "storage_provider" TEXT NOT NULL,
    "mime_type" TEXT NOT NULL,
    "size_bytes" BIGINT NOT NULL,
    "checksum" BYTEA NOT NULL,
    "scan_status" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL,
    "retention_until" TIMESTAMPTZ,
    CONSTRAINT "uq_media_assets_object_key" UNIQUE ("object_key"),
    CONSTRAINT "pk_media_assets" PRIMARY KEY ("id")
);

CREATE TABLE "platform"."notifications" (
    "created_at" TIMESTAMPTZ NOT NULL,
    "id" UUID NOT NULL,
    "recipient_id" UUID NOT NULL,
    "type" TEXT NOT NULL,
    "entity_type" TEXT,
    "entity_id" UUID,
    "payload_json" JSONB NOT NULL,
    "read_at" TIMESTAMPTZ,
    "expires_at" TIMESTAMPTZ,
    CONSTRAINT "pk_notifications" PRIMARY KEY ("created_at", "id")
);

CREATE TABLE "platform"."notification_preferences" (
    "user_id" UUID NOT NULL,
    "channel" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "enabled" BOOLEAN NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_notification_preferences" PRIMARY KEY ("user_id", "channel", "category")
);

CREATE TABLE "platform"."audit_logs" (
    "occurred_at" TIMESTAMPTZ NOT NULL,
    "event_id" UUID NOT NULL,
    "tenant_id" UUID,
    "actor_id" UUID,
    "action" TEXT NOT NULL,
    "target_type" TEXT NOT NULL,
    "target_id" UUID,
    "correlation_id" UUID,
    "details_json" JSONB NOT NULL,
    CONSTRAINT "pk_audit_logs" PRIMARY KEY ("occurred_at", "event_id")
);

CREATE TABLE "platform"."feature_flags" (
    "flag_key" TEXT NOT NULL,
    "module" TEXT NOT NULL,
    "rule_json" JSONB NOT NULL,
    "status" TEXT NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_feature_flags" PRIMARY KEY ("flag_key")
);

CREATE TABLE "platform"."module_registry" (
    "module_id" TEXT NOT NULL,
    "version" TEXT NOT NULL,
    "manifest_json" JSONB NOT NULL,
    "status" TEXT NOT NULL,
    "registered_at" TIMESTAMPTZ NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_module_registry" PRIMARY KEY ("module_id")
);

CREATE TABLE "platform"."config_entries" (
    "environment" TEXT NOT NULL,
    "config_key" TEXT NOT NULL,
    "value_json" JSONB NOT NULL,
    "version" INTEGER NOT NULL,
    "updated_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_config_entries" PRIMARY KEY ("environment", "config_key")
);

CREATE TABLE "platform"."shard_directory" (
    "entity_kind" TEXT NOT NULL,
    "logical_shard_id" INTEGER NOT NULL,
    "cluster_id" TEXT NOT NULL,
    "region" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "routing_version" INTEGER NOT NULL,
    "moved_at" TIMESTAMPTZ,
    CONSTRAINT "pk_shard_directory" PRIMARY KEY ("entity_kind", "logical_shard_id")
);

CREATE UNIQUE INDEX "uq_roles_org_code" ON "identity"."roles" ("organization_id", "code") WHERE "organization_id" IS NOT NULL;
CREATE UNIQUE INDEX "uq_roles_global_code" ON "identity"."roles" ("code") WHERE "organization_id" IS NULL;
CREATE UNIQUE INDEX "uq_payment_intents_provider_ref" ON "commerce"."payment_intents" ("provider", "provider_intent_ref") WHERE "provider_intent_ref" IS NOT NULL;
CREATE UNIQUE INDEX "uq_reviews_order_item" ON "commerce"."reviews" ("order_item_id");
CREATE UNIQUE INDEX "uq_author_subscriptions_author" ON "blog"."author_subscriptions" ("subscriber_id", "author_id") WHERE "author_id" IS NOT NULL;
CREATE UNIQUE INDEX "uq_author_subscriptions_publication" ON "blog"."author_subscriptions" ("subscriber_id", "publication_id") WHERE "publication_id" IS NOT NULL;
CREATE UNIQUE INDEX "uq_referrals_referee" ON "growth"."referrals" ("referee_user_id");


CREATE FUNCTION platform.reject_append_only_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $function$
BEGIN
    RAISE EXCEPTION 'Table %.% is append-only', TG_TABLE_SCHEMA, TG_TABLE_NAME
        USING ERRCODE = '55000';
END;
$function$;

CREATE TRIGGER trg_platform_audit_logs_append_only
BEFORE UPDATE OR DELETE ON platform.audit_logs
FOR EACH ROW
EXECUTE FUNCTION platform.reject_append_only_mutation();

CREATE TRIGGER trg_commerce_inventory_movements_append_only
BEFORE UPDATE OR DELETE ON commerce.inventory_movements
FOR EACH ROW
EXECUTE FUNCTION platform.reject_append_only_mutation();

COMMIT;
