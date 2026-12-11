<!-- Source: PROJECT_CONTEXT.md v4.2 | Section ২৫ | Preserved verbatim -->

২৫. মডিউল লাইফসাইকেল — যোগ বা বাদ দেওয়া সহজ করা
প্রতিটি মডিউল একটি Module Manifest দিয়ে নিজেকে Platform Kernel-এ Register করে:
export const manifest: ModuleManifest = {
  id: 'stock-media',
  version: '1.0.0',
  nav: { label: 'Stock', icon: 'image', route: '/stock', order: 60 },
  bottomNav: [/* contextual items */],
  permissions: ['stock:asset:read', 'stock:asset:upload', ...],
  entitlements: ['stock.download', 'stock.contribute'],
  events: { publishes: ['asset.published'], consumes: ['user.deleted'] },
  searchIndexes: ['assets'],
  featureFlag: 'module.stock-media',
  settingsSchema: {/* module settings */},
};
নতুন মডিউল যোগ করার চেকলিস্ট:
pnpm gen:module <name> — Template থেকে Backend + Frontend + Schema + Manifest জেনারেট।
নিজস্ব DB Schema ও Migration; অন্য মডিউলের টেবিলে সরাসরি Query নয়।
Kernel Service ব্যবহার: Identity, Wallet/Entitlement, Notification, Search, Media।
Manifest Register → Navigation, Permission, Search, Admin Menu অটো তৈরি।
Feature Flag-এর পেছনে রিলিজ → Beta → GA।
মডিউল বাদ/বন্ধ করার ধাপ: Flag OFF (UI ও API লুকানো) → Event Publish/Consume বন্ধ → Data Export/Archive → Retention Period (যেমন ৯০ দিন) → Schema Drop। অন্য মডিউল ভাঙবে না কারণ তারা শুধু Event/Public API-র মাধ্যমে নির্ভরশীল।
সুরক্ষা ব্যবস্থা:
Dependency Boundary Lint (Nx/dependency-cruiser): মডিউল শুধু kernel ও shared-এর ওপর নির্ভর করতে পারবে।
Event Schema Registry (CloudEvents + JSON Schema/Protobuf), শুধু Backward-compatible পরিবর্তন।
DB Migration = Expand → Migrate → Contract (Zero-downtime)।
API Versioning ও Deprecation Policy (কমপক্ষে ৬ মাস)।
