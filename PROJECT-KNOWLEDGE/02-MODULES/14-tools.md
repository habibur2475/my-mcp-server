<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ১৪ | Preserved verbatim -->

১৪. মডিউল ৭: টুলস
টুল আর্কিটেকচার: প্রতিটি টুল একটি Plugin (tool.config.ts — id, name, category, inputSchema, run()) — নতুন টুল যোগ = একটি ফোল্ডার; UI কমন ToolLayout (Input → Run → Result → Share/Copy/Download)। ক্লায়েন্ট-সাইড যা সম্ভব সেটি ক্লায়েন্টেই চলবে (প্রাইভেসি + কম সার্ভার খরচ)।
ক্যাটাগরি
টুল উদাহরণ
Text
Word/Char Counter, Case Converter, Diff Checker, Markdown Preview, Unicode ↔ Legacy Font Converter (Bangla, Hindi ইত্যাদি)
Image
Resize, Compress, Crop, Format Converter, Background Remove (AI), QR Generator
PDF/File
Merge, Split, Compress, PDF ↔ Image/Word
Developer
JSON Formatter, Base64, Regex Tester, JWT Decoder, Hash, UUID, Cron Builder
Calculator
EMI/Loan, Zakat, Tax, Currency, Unit, Date, BMI, Percentage
Utility
Password Generator, Link Shortener, Pomodoro Timer, Notes, Color Picker
AI
Summarizer, Translator, Grammar Checker, Content Writer

টুলের ফিচার: Favorites, Recent, History, Share Result, Embed, ফ্রি/প্রিমিয়াম Limit, API Access, Tool Request Form, Usage Analytics।
