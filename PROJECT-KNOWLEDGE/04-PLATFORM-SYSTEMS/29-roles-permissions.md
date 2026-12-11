<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২৯ | Preserved verbatim -->

২৯. রোল ও পারমিশন সিস্টেম
কেন আলাদা মডেল: ইউজাররাই কনটেন্ট তৈরি করবে (Quiz Creator, Seller, Contributor), তাই শুধু 'User/Admin' যথেষ্ট নয়। রোল স্তরভিত্তিক ও যোগযোগ্য (additive)।
২৯.১ পাঁচ স্তর
Base Role: Guest → Member → Verified Member (Email/Phone/ID যাচাই)
Capability Role (মডিউলভিত্তিক, আবেদন/আর্জন): Quiz Creator · Forum Trusted/Expert · Seller · Contributor · Employer/Recruiter · Freelancer · Group/Page Admin · API Developer
Resource-scoped Membership: Store (Owner/Manager/Staff) · Company (Owner/Hiring Manager/Interviewer) · Group/Page (Admin/Moderator/Editor) · Forum Category Moderator · Team Workspace (Owner/Admin/Member)
Entitlements (প্ল্যান থেকে): লিমিট ও ফিচার ফ্ল্যাগ — যেমন stock.download.monthly=300, quiz.create.max=50
Staff Role (অভ্যন্তরীণ): Support · Moderator · Reviewer (Content/Asset) · Finance · Admin · Super Admin
২৯.২ কীভাবে রোল পাওয়া যায়
রোল
পাওয়ার পথ
নিয়ন্ত্রণ
Quiz Creator
তাৎক্ষণিক (Verified Email)
নতুন হলে Publish-এর আগে Auto-review; Trust বাড়লে Fast-track
Forum Expert
Reputation থ্রেশহোল্ড বা Admin নির্বাচন
Badge ও Moderation Privilege
Seller
আবেদন + KYC + Store Setup
Product Review, Payout Hold, Level-ভিত্তিক Fee
Contributor
আবেদন + ৫–১০টি স্যাম্পল অ্যাসেট অনুমোদন + KYC/Tax
Upload Review Queue, Royalty Level
Employer/Recruiter
Company Verification
Job Post লিমিট, Scam Check
Freelancer
Profile + Skill Verification
Gig/Contract Escrow
Moderator/Reviewer
Staff নিয়োগ বা Trusted Community
Scope-limited (Category/Queue), সব অ্যাকশন Audit Log-এ
Writer
তাৎক্ষণিক (Verified Email)
নতুন লেখকের Distribution সীমিত; Spam/Plagiarism Check
Partner Writer (আয় করা)
Partner Program আবেদন: কমপক্ষে ৩টি Original আর্টিকেল, KYC/Tax Form, Policy Strike নেই
Earnings Hold, Quality Review; Monetization যেকোনো সময় বন্ধযোগ্য
Publication Editor
Publication Owner-এর আমন্ত্রণ
শুধু ওই Publication-এর Scope; Audit Log

২৯.৩ পারমিশন নামকরণ ও মূল্যায়ন
ফরম্যাট: module:resource:action — যেমন quiz:quiz:publish, shop:product:update, stock:asset:upload, jobs:application:review, wallet:payout:approve।
Decision Rule (fail-closed; server-side): Allow only when authenticated + active principal AND resource/tenant scope matches AND an explicit, current permission grant covers the action AND entitlement/limit is satisfied AND every policy predicate (ownership/status/KYC/region/trust/workflow) passes; explicit deny, scope/role conflict, missing policy data, or required step-up/dual-approval failure => Deny. Entitlement alone never grants permission; no “highest role wins” rule (§37.7)।
Engine: Phase 0/1-এ NestJS-এর in-process authorization module; কোনো আলাদা policy service নয়। Library নির্বাচন ADR/contract test-এ; scoped relationship check ও deny/allow/conflict policy unit-test বাধ্যতামূলক।
২৯.৪ নমুনা মেট্রিক্স
অ্যাকশন
Member
Creator/Seller/Contributor (নিজের)
Moderator
Admin
Quiz খেলা/Report
✔
✔
✔
✔
Quiz তৈরি ও Publish
—
✔ (Entitlement লিমিটে)
Takedown
✔
Product লিস্ট/Order Fulfill
—
✔ (নিজের Store)
Takedown
✔
Asset Upload/Earnings দেখা
—
✔ (নিজের)
Review/Reject
✔
Thread Lock/Move
—
নিজের থ্রেড Close
✔ (Scope)
✔
Payout অনুমোদন
—
—
—
Finance + দ্বি-অনুমোদন
আর্টিকেল লেখা/Publish ও Earnings
—
✔ (নিজের; Earn = Partner)
Takedown/Demonetize
✔

অ্যাডমিন নিরাপত্তা: Least Privilege, Time-bound Elevated Access, Impersonation কেবল লগসহ, সব Staff অ্যাকশনের Immutable Audit Log, Sensitive Action-এ Step-up Auth (2FA)।
