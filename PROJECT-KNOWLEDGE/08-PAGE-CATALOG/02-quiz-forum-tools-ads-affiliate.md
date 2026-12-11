# Page Catalog — Quiz and Forum (Part 2)

> Translation of Quiz and Forum rows from the supplied project documentation. IDs and route patterns are preserved.

## 1. Quiz — Creator and Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP147QUIZ33 | Quiz Analytics | `/quiz/studio/[id]/analytics` | Attempts, average score, hardest questions, drop-off and time distribution. | Charts and table; heatmap for difficult questions. |
| TP148QUIZ34 | Participants & Results | `/quiz/studio/[id]/results` | Participant list, scores and CSV export. | Table, filters and export. |
| TP149QUIZ35 | Live Host Console | `/quiz/studio/live/[id]` | Control questions, timer and skip; manage participants; show final results. | Control panel, live scoreboard and prominent Next button. |
| TP150QUIZ36 | Collaborators | `/quiz/studio/[id]/team` | Invite co-editors and assign roles. | Member list, role selector and invite action. |
| TP151QUIZ37 | Quiz Earnings | `/balance/earnings?source=quiz` | Quiz-related earnings, displayed in the Balance Hub. | Balance card and breakdown chart. |

### Quiz — Admin / Moderator

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP152QUIZ38 | Quiz Review Queue | `/admin/quiz/review` | Reported/new quizzes; approve, reject and record reason. | Queue table, filters and bulk actions. |
| TP153QUIZ39 | Reported Questions | `/admin/quiz/questions` | Review reports about incorrect answers or inappropriate content; correct or remove questions. | Queue table, filters and bulk actions. |
| TP154QUIZ40 | Categories & Tags | `/admin/quiz/categories` | Category CRUD, ordering and tag merging. | Tree and table; merge/rename actions. |
| TP155QUIZ41 | Daily Quiz Scheduler | `/admin/quiz/daily` | Calendar, schedule quizzes and configure automatic alternatives. | Calendar grid and drag-and-drop slots. |
| TP156QUIZ42 | Anti-cheat Review | `/admin/quiz/cheating` | Review suspicious attempts (e.g. unusual speed or tab changes), invalidate scores and apply restrictions. | Flag table, attempt timeline and decision buttons. |
| TP157QUIZ43 | Leaderboard Control | `/admin/quiz/leaderboards` | Reset policy, disqualification and season management. | Rule form, reset confirmation and audit note. |
| TP158QUIZ44 | XP & Badge Rules | `/admin/quiz/gamification` | XP formulas, create/edit badges and streak rules. | Rule table, version and impact preview. |
| TP159QUIZ45 | Live Events Manager | `/admin/quiz/live` | Create events, manage prize budgets and assign hosts. | Event table/calendar and status controls. |
| TP160QUIZ46 | Featured Quizzes | `/admin/quiz/featured` | Pin quizzes on Home and set display order. | Sortable list and scheduling. |

## 2. Forum

### Guest / Public Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP161FOR01 | Forum Home | `/forum` | Categories and recent threads; pinned/trending content; unanswered teaser; search. | Information-dense list. |
| TP162FOR02 | Category | `/forum/c/[slug]` | Description, thread list and Latest/Top/Unanswered/Solved filters. | Sticky filter bar. |
| TP163FOR03 | Thread | `/forum/t/[slug]` | Question, replies, votes, highlighted accepted/best answer, tags and related threads; login CTA to reply. | Vote rail on the left and highlighted best answer. |
| TP164FOR04 | Tag | `/forum/tag/[tag]` | Tag description, threads and related tags. | Tag header, thread list and Follow action. |
| TP165FOR05 | Unanswered | `/forum/unanswered` | Unanswered threads, age and category filter. | Dense list, age filter and Help CTA. |
| TP166FOR06 | Forum Search | `/forum/search` | Keyword search, tag/category/date/solved-state filters and highlighted results. | Filters and highlighted matches. |
| TP167FOR07 | Member Profile | `/forum/u/[username]` | Reputation, badges, top answers and recent activity. | Karma badge and activity timeline. |
| TP168FOR08 | Top Contributors | `/forum/top` | Weekly, monthly and all-time rankings. | Leaderboard list and period tabs. |
| TP169FOR09 | Rules | `/forum/rules` | Code of conduct, guidance on asking good questions and enforcement stages. | Numbered rules and anchor links. |

### User Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP170FOR10 | New Thread | `/forum/new` | Title, Markdown/rich editor, category, tags, related-question suggestions, draft autosave and preview. | Draft autosave and similar-question suggestions. |
| TP171FOR11 | Reply Composer | Within a thread | Editor, quote, image/code blocks and draft. | Inline editor, quote and draft autosave. |
| TP172FOR12 | Thread Actions | Within a thread | Upvote/downvote according to reputation; question author can accept an answer; bookmark, subscribe, report, edit/delete own content. | Overflow menu; confirm destructive actions. |
| TP173FOR13 | Edit History | `/forum/t/[slug]/history` | Version list, diffs and editor identity. | Diff view and version list. |
| TP174FOR14 | My Activity | `/forum/me` | User's threads, replies, votes and drafts. | Timeline and type filter. |
| TP175FOR15 | Subscriptions | `/forum/me/following` | Followed threads/categories/tags and notification rules. | List with unsubscribe and digest settings. |
| TP176FOR16 | Reputation | `/forum/me/reputation` | Karma, threshold-based privileges, badges and activity timeline. | Timeline. |
| TP177FOR17 | Bookmarks | `/forum/me/saved` | Saved threads. | Saved-thread list and folders. |
| TP178FOR18 | Review Queue | `/forum/review` | For trusted users: suggested edits and first-post reviews; approve/reject. | Task cards, Approve/Reject and progress. |

### Category Moderator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP179FOR19 | Category Moderator Panel | `/forum/c/[slug]/mod` | Pin, lock, move, merge and split threads; report queue limited to the moderator's category. | Queue tabs and quick actions. |
| TP180FOR20 | Wiki / Guide Editor | `/forum/c/[slug]/wiki` | Edit category guide and manage versions. | Rich editor, version history and publish. |
| TP181FOR21 | Category Insights | `/forum/c/[slug]/insights` | Active members, response time and unanswered rate. | Chart and table. |

### Admin / Moderator Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP182FOR22 | Moderator Dashboard | `/admin/forum` | Report queue, recent activity, warnings, reports, actions and logs. | Table and bulk actions. |
| TP183FOR23 | Reports Queue | `/admin/forum/reports` | Content with context, moderation actions (remove/warn/lock) and logs. | Queue table, filters and bulk actions. |
| TP184FOR24 | Thread Management | `/admin/forum/threads` | Merge, split, move, pin, lock, delete and restore threads. | Table and bulk actions for move/lock/merge. |
| TP185FOR25 | User Sanctions | `/admin/forum/users` | Warning, mute, suspend and ban; duration, reason and appeal. | Case table, duration selector and mandatory reason. |
| TP186FOR26 | Spam Filter Rules | `/admin/forum/spam` | Word/link rules, new-user limits and test runs. | Rule list, test input and hit count. |
| TP187FOR27 | Categories | `/admin/forum/categories` | CRUD, ordering, permissions and moderator assignment. | Tree/reordering and permission panel. |
| TP188FOR28 | Tags | `/admin/forum/tags` | Synonyms, merge and block. | Table with merge/rename. |
| TP189FOR29 | Reputation Rules | `/admin/forum/reputation` | Reputation-point formulas and threshold-based rules. | Rule table and preview. |

### Additional Forum Admin Pages

| Page ID | Page | Route | Content / Requirements | Design Guidance |
|---|---|---|---|---|
| TP190FOR30 | Badges | `/admin/forum/badges` | Create / edit badges and define award criteria. | Badge grid + criteria form |
| TP191FOR31 | Audit Log | `/admin/forum/audit` | Immutable record of moderation actions. | Immutable table; filters; export |

## Coverage

- Quiz creator/admin: TP147QUIZ33–TP160QUIZ46.
- Forum: TP161FOR01–TP191FOR31.
