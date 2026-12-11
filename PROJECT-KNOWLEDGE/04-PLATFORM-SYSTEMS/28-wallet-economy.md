<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২৮ | Preserved verbatim -->

২৮. ইকোনমি সিস্টেম — Wallet, Credits, Fees, Payouts
এক অ্যাকাউন্টিং ব্যবস্থা: Double-entry Ledger — প্রতিটি টাকা/Credit-এর চলাচল একটি Immutable Entry; ব্যালান্স সবসময় Ledger থেকে গণনাযোগ্য।
ব্যালান্স টাইপ
অর্থ
Withdraw
Cash
আয় ও Top-up
হ্যাঁ (Payout)
Credits
প্ল্যাটফর্ম মুদ্রা (AI, Download, Boost, Tools)
না (শুধু ব্যয়)
Pending/Clearing
রিফান্ড/চার্জব্যাক উইন্ডোর অধীনে
Hold শেষে Cash
Escrow
Order/Gig চলাকালীন আটকানো
Delivery/Milestone অনুমোদনে
XP/Points
Non-monetary গেমিফিকেশন
না; সীমিত পরিমাণ Credit-এ রিডিম

Fee Engine: Fee Rule = Module × Category × Seller/Contributor Level × Plan × Country — Admin থেকে Config; কোডে হার্ডকোড নয়। প্রতিটি লেনদেনে Fee, Tax, Net আলাদা Ledger Line।
Payout: launch-market-verified provider/local payout rails; KYC/KYB, Tax Form (W-8/W-9 বা সমতুল্য), ন্যূনতম Threshold, সাপ্তাহিক/মাসিক Schedule, Hold Period (যেমন ৭ দিন নতুন Seller-এর জন্য), Reserve (চার্জব্যাক ঝুঁকিতে)।
Anti-abuse ও Risk: server-side rules, idempotency, velocity/fraud signals, duplicate/refund review and maker-checker for sensitive payout approvals; thresholds/retention and any model are TBD with evidence, privacy review and owner approval. Python model only after ADR; never auto-claw back without reviewed policy।
ইনসেনটিভ লুপ: Referral Credit · Creator Fund (Top Contributor/Quiz Creator/Seller বোনাস) · Streak Reward · Level-ভিত্তিক Fee ছাড় — সব Budget Cap সহ।
ফাইন্যান্স অপারেশন: Daily Reconciliation (Gateway ↔ Ledger), Revenue Recognition (Subscription), Invoice/Receipt, VAT/GST, Audit Trail, Financial Reports।
মূল মেট্রিক: MRR/ARR, ARPU, Free→Paid কনভার্সন, Churn, LTV/CAC, GMV, Take Rate, Contributor Earnings, Payout Latency, Refund/Chargeback Rate।
