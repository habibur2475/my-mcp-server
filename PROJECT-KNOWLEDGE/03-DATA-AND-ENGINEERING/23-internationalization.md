<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২৩ | Preserved verbatim -->

২৩. ইন্টারন্যাশনাল রিলিজ ও লোকালাইজেশন
Source Language = English: সব UI টেক্সট, Error, Email, Docs, API Message প্রথমে English-এ লেখা হবে; কোডে কোনো হার্ডকোডেড টেক্সট নয় — সব t('key') দিয়ে।
অন্য ভাষা: ICU Message Format (Plural/Gender), next-intl + Translation Management (Crowdin/Lokalise), Locale ফাইল Lazy-load; প্রথম ধাপে English, পরে Bangla, Hindi, Arabic (RTL), Spanish, Portuguese, Indonesian, French।
Content Language: ইউজারের কনটেন্টে lang ফিল্ড; Feed/Search-এ Language Filter ও Auto-translate (AI) অপশন।
Currency ও Tax: launch market, merchant entity, provider settlement ও accounting review না হওয়া পর্যন্ত base/settlement currency TBD; ledger currency-separated, FX policy/effective rate explicitly approved; tax, invoice ও withholding rules counsel/accountant যাচাই করবেন (§37.5)।
Payments: PaymentPort থাকবে; gateway/processor target country, merchant eligibility, payout coverage, fees ও local compliance যাচাই করে নির্বাচন করুন। Global/আঞ্চলিক adapters কেবল বাস্তব launch market-এ প্রয়োজন হলে; card data নিজের server-এ নয়।
Compliance: কোনো বিদেশি বা Bangladesh আইন স্বয়ংক্রিয়ভাবে প্রযোজ্য ধরে নেওয়া নয়; target-country applicability, age, consent, notice/takedown, privacy, retention ও residency counsel-এর evidence-backed matrix-এ নথিভুক্ত হবে (§37.5)।
Performance: Cloudflare edge/CDN as selected; multi-region data replicas only after residency, RTT, failover and cost evidence + ADR; time zone/date/number format follow user locale।
