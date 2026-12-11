# 08–10. Social, Quiz and Forum Modules

This document preserves the source's module structure: roles, features, pages, data/API/events and permissions. Detailed page IDs and routes are maintained in the Page Catalog.

## 08. Social Media

### Core capabilities
- Posts: text, image, video, poll, link preview, feeling, location, tag, hashtag and mention.
- Six reaction types; comments nested to two levels; share/repost and save.
- Friend/follow system, friend requests, block, mute and restrict.
- Profiles with cover, avatar, bio, intro, photos, videos, about and timeline.
- Ranked News Feed, 24-hour Stories and short-form Reels.
- Messenger: one-to-one and group chat, typing, seen/delivery receipts, media and voice messages.
- Notifications and Public/Friends/Custom privacy settings.

### Advanced capabilities
- Ranked Feed v1 uses deterministic recency/quality rules in NestJS/PostgreSQL with a versioned, explainable ranking. A Python/ML recommender is optional and requires a scoped feature, privacy review, offline evaluation and measured benefit. Following, Latest and Favorites remain user-facing feed options.
- Feed fan-out v1 uses a PostgreSQL-owned projection/outbox and TypeScript worker only when needed. Pull/merge for high-follower authors requires a measured query/latency threshold. Redis or Go is not the default.
- Groups and Pages: admin roles, post approval, rules and insights. Events: RSVP and reminders.
- Live video and voice/video calls (WebRTC), disappearing messages and end-to-end encryption are later-stage features.
- Creator tools: insights, scheduled posts, monetization and Wallet tips.
- Marketplace links allow product/job sharing directly from posts.
- Safety: reports and policy-based moderation. Age/guardian controls and privacy workflows must follow the approved launch-market requirements and verified jurisdiction matrix.
- Accessibility: auto-generated alt text, captions and dark mode.

## 09. Quiz

### Core capabilities
- Categories/topics; multiple choice, true/false, fill-in-the-blank and image-based questions.
- Timer, instant results, correct answers and explanations.
- Daily Quiz, Practice Mode, Mock Test and result history.
- Daily/weekly/all-time leaderboards, points, badges and levels.

### Advanced capabilities
- Quiz Builder: question bank, CSV/Excel bulk import, preview, draft/publish and public/private/invite-only visibility. AI-generated questions are optional/later, must be labeled and quality-tested, and require an approved model/provider.
- Live Quiz Battle is a later feature. Start with server-authoritative WebSocket through NestJS. Room Code/Host Mode requires concurrency, abuse, reconnect and latency tests. A Go service is a separate measured/ADR decision.
- Adaptive Difficulty based on user skill (IRT model).
- Spaced Repetition, Streak, Challenge Friend, Tournament and PDF Certificate.
- Anti-cheat: shuffle questions/options, tab-switch detection, server-side time validation and rate limits.
- Creator analytics: question-level success rate, drop-off and time per question.
- Prize/Entry Fee Quiz (Wallet) and Sponsored Quiz.

## 10. Forum

### Core capabilities
- Category → Sub-category → Thread → Reply structure.
- Rich Text Editor (Markdown + WYSIWYG), code blocks, image/file attachments, mentions and quotes.
- Upvote/downvote, Best Answer (Q&A mode), pin/lock/close, tags and thread following.
- Search and filters: Latest, Top, Unanswered and My Threads.

### Advanced capabilities
- Reputation and Trust Level: Karma, badges and privilege unlocks (for example, edit/close permissions).
- Nested replies with collapse/expand, thread merge/split, duplicate detection and similar-question suggestions.
- Polls, Wiki Posts, Wallet Point Bounty and topic subscription digest.
- Moderation toolkit: report queue, shadow ban, slow mode, auto-flag, moderator log and appeal.
- Private forums/communities with invite/approval and role-based category access.
- SEO: clean URLs, Schema.org QAPage/DiscussionForumPosting, sitemap and canonical URLs.

## Shared implementation contract

- Each module owns its data schema and migration.
- Cross-module interaction uses public interfaces or domain events, not direct table joins.
- Permission names follow module:resource:action; event names follow entity.verb.
- Numeric rates, thresholds and durations marked as initial assumptions remain configuration values, not immutable constants.
