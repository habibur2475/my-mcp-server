<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ৭ | Preserved verbatim -->

৭. প্ল্যাটফর্ম কোর (সব মডিউলে শেয়ার্ড)
এগুলো একবার বানিয়ে সব মডিউল ব্যবহার করবে:
Identity: Google Cloud Identity Platform দিয়ে managed email/phone/social sign-in, provider-supported MFA ও recovery; app-side profile, roles, permissions ও account linking। Passkey/device-session feature launch provider-এ যাচাই করুন; app DB-তে password hash বা refresh token নয়।
RBAC + ABAC: স্তরভিত্তিক Role (Base · Capability · Resource-scoped · Entitlement · Staff — §29) + Permission; প্রতিটি রিসোর্সে Ownership চেক।
Unified Profile: একটি প্রোফাইলে সব মডিউলের পরিচয় (Social Bio, Seller Store, Job Resume, Contributor Portfolio, Quiz Badge)।
Wallet ও Ledger: Double-entry Ledger, Top-up, Withdraw, Escrow (ই-কমার্স ও জব পেমেন্টের জন্য), Transaction History।
Notification Hub: In-app, Push, Email, SMS; ইউজার-ভিত্তিক প্রেফারেন্স, Digest, Quiet Hours।
Global Search: সব মডিউল একসাথে (People, Posts, Products, Jobs, Stocks, Tools), Autocomplete, Typo Tolerance, বাংলা + ইংরেজি, Recent/Trending।
Media Service: Upload (Presigned URL), Image Resize/WebP/AVIF, Video Transcode (HLS), Virus Scan, CDN।
Moderation Engine: AI Spam/NSFW/Hate Detection (Python), Report Queue, Appeal, Audit Log।
Feature Flags ও A/B Test, Audit Log, Rate Limit, Webhook, Public API + API Key, Analytics Events।
Admin Panel: User/Content/Order/Payout/Report Management, Dashboard, System Health।
Subscription ও Entitlements: Plan, Trial, Coupon, Seat; Feature Limit ও Access Check সব মডিউলে এক জায়গা থেকে (§27–28)।
Fee Engine ও Payout: Commission, Royalty, Writer Pool বণ্টন, KYC, Tax Form, Payout Schedule (§28)।
Ads Platform: Ad Decision, Native Placement, Ads Manager (§32)।
Module Registry ও Config Center: Manifest, Navigation, Feature Flag, Ad Placement Config (§25, §30)।
Content Platform Services: Rich-text Editor, Embeds, Comments/Reactions Engine — Social, Forum, Blog শেয়ার করে।
Unified Inbox, Reviews/Reputation, KYC (Port): §33।
