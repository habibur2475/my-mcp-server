<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১১ | Preserved verbatim -->

১১. মডিউল ৪: ই-কমার্স
মৌলিক ফিচার
Product Listing, Category, Brand, Search, Filter (দাম, রেটিং, ব্র্যান্ড, ডেলিভারি), Sort
Product Details: Gallery, Variant (Size/Color), Stock, Description, Specs, Review/Rating, Q&A
Cart, Wishlist, Checkout (Guest + User), Address Book, Coupon
Payment methods are TBD per counsel-approved launch market and merchant/provider onboarding; do not promise or enable Card, Apple/Google Pay, PayPal, bKash, UPI, PIX, COD or Wallet rail before eligibility, settlement/payout, fees, refunds and compliance are verified. Never store PAN/CVV in platform DB।
Order Tracking, Invoice (PDF), Return/Refund, Notification
অ্যাডভান্সড ফিচার
Multi-vendor Marketplace: Seller Onboarding (KYC), Store Page, Product/Inventory Management, Bulk Upload, Commission Rule, Payout Schedule।
Order State Machine: Pending → Paid → Processing → Shipped → Delivered → Completed (এবং Cancelled/Returned/Refunded); প্রতিটি ধাপ Event ও Audit সহ।
Inventory Reservation: checkout transaction-এ conditional atomic stock reservation + commerce.inventory_reservations (expiry/state) ও idempotency; release/expiry worker retries are safe. Redis lock is not a source of truth; payment webhook signature, dedupe ও out-of-order handling follows §37.3/§37.8।
Escrow Payment (ডেলিভারি নিশ্চিত হলে Seller পাবে), Dispute Center
Shipping Aggregator (Shippo/EasyPost/ShipEngine) + আঞ্চলিক Courier Adapter, Delivery Fee ও Duties/Tax Calculator
Flash Sale, Bundle, Pre-order, Subscription, Loyalty Points, Referral
Personalized Recommendation, Recently Viewed, Price Drop Alert
Review Verification (শুধু ক্রেতা), Fake Review AI Detection
Seller Analytics, Admin Fraud Detection, Multi-currency/Tax, SEO (Product Schema)
Live Commerce ও Social Share (সোশ্যাল মডিউলের সাথে ইন্টিগ্রেশন)
