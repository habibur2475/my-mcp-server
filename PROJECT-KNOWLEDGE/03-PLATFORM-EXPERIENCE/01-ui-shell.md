# 06. UI Shell (Facebook-style Layout)

## 6.1 Layout layers

- **TopBar (always at the top, sticky):** Logo, global search, quick actions (Create +, Messages, Notifications, Cart, Wallet), Profile menu, and Theme/Language switch.
- **Module Tab Bar (directly below the TopBar):** Social, Quiz, Forum, Shop, Jobs, Stock, Blog, and Tools. It scrolls horizontally and supports swipe/drag on mobile and desktop. The active tab is highlighted. Users can reorder tabs by drag-and-drop and hide/show them. Preferences are saved to the user profile and synchronized through the cloud.
- **Contextual Bottom Navigation:** The menu at the bottom changes according to the active module.
- **Desktop layout:** Replace the Bottom Navigation with a contextual left sidebar and show a right-side Widgets Panel (Trending, Suggestions).

## 6.2 Technical implementation

- **Module Registry:** Each module registers itself through a configuration object containing: id, label, icon, route, bottomNav[], permissions, and featureFlag. Gig discovery, provider profiles and gig-order workflows are registered within the Jobs module manifest and route namespace; Buyer and Freelancer are transaction/capability contexts inside Jobs, not separate modules. Adding a module should require one configuration file, not changes to Shell code.
- **Tab Bar:** Use CSS overflow-x: auto and scroll-snap-type: x proximity. Automatically center the active tab. Use dnd-kit for customization.
- Save tab customization in user_preferences.tab_layout (JSONB).
- Use route prefetching and module-level code splitting so tab changes feel immediate.
- Preserve the previous tab's scroll position and state when users switch tabs.

## 6.3 Responsive breakpoints

| Device | Width | Layout |
|---|---:|---|
| Mobile | 320–639px | 1 column, Bottom Navigation, full-width cards |
| Tablet | 640–1023px | 1–2 columns, collapsible sidebar |
| Laptop | 1024–1439px | 3 columns (Sidebar · Content · Widgets) |
| Desktop/4K | 1440px+ | Centered 3-column layout in a max-width container |

## 6.4 Design system

> **Cross-section alignment:** Section 5 defines `packages/ui-core` and `packages/ui-web`; this section uses those canonical package names rather than the older generic `packages/ui` label.

- **Design tokens:** Color, spacing (4px grid), radius, shadow, and typography through CSS variables. Support Light, Dark, and High-contrast themes.
- **Fonts:** UI = Inter; headings = Plus Jakarta Sans; fallback = Noto Sans family (Bengali, Arabic, Devanagari, etc.). Use font-display: swap.
- **Component library:** Place shared React DOM components in `packages/ui-web` and design tokens/platform-neutral primitives in `packages/ui-core`, matching Section 5. The UI component set includes Button, Input, Select, Modal, Drawer, Toast, Tabs, Card, Ads Card, Avatar, Badge, Skeleton, Table, DataGrid, Chart, RichTextEditor, ImageUploader, InfiniteList, EmptyState, and ErrorState.
- **All lists:** Provide Skeleton Loading, Infinite Scroll/Virtualization, Empty State, and Error + Retry states.
- **i18n:** English by default; Bengali, Hindi, Arabic, Spanish, etc. are optional. Use next-intl plus Translation Management. Be RTL-ready and localize dates, numbers, and currencies.
- **PWA:** Installable, Offline Fallback, and Web Push.
