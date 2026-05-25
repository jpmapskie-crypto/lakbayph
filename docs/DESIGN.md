# LakbayPH — Product & Design Document

> **Tagline:** *Plan. Navigate. Find comfort.*
> **Version:** 1.0 — 2026 MVP
> **Platforms:** iOS 16+, Android 10+ (Flutter 3.x)

---

## 1. Product Vision

LakbayPH is the first **comfort-first travel companion** built for the
Philippines. Where Google Maps tells you *how* to get there, LakbayPH tells
you **where to pause, refresh, eat affordably, and stay safe along the way.**

Filipino travelers and commuters constantly ask:

- *"Saan malinis na CR?"* (Where's a clean restroom?)
- *"May murang kainan ba malapit?"* (Is there affordable food nearby?)
- *"Safe ba mag-park dito?"* (Is parking safe here?)
- *"Baha ba sa daan?"* (Is the road flooded?)

LakbayPH answers all four — in one frosted-glass, map-first interface,
with an AI assistant that speaks Taglish.

### 1.1 Target users

| Persona | Need |
|---|---|
| **Maria, 28** — Manila commuter | Find clean restrooms + jeepney info on her daily route |
| **Carlo, 35** — Weekend road-tripper | Plan Tagaytay trip with food stops + safe parking |
| **Anna, 42** — Family traveler | Family-friendly, pet-friendly, 24/7 spots |
| **Liam, 24** — Backpacker / digital nomad | Hidden gems, budget stops, Wi-Fi cafés |

### 1.2 Differentiators

1. **Comfort Score™** — proprietary composite rating (cleanliness × safety × accessibility × value)
2. **AI Travel Assistant** — Taglish-fluent, route-aware, suggests stops in chat
3. **Offline-first** — pre-cache routes, restrooms, gas for typhoon season
4. **Filipino context baked in** — jeepney/MRT stops, mall navigation, flood overlays
5. **Premium aesthetic** — Airbnb × Apple Maps × Notion polish, not the usual Pinoy app look

---

## 2. App Flow

```
Splash (1.5s brand reveal)
  └─► First launch? ──yes──► Onboarding (3 slides) ──► Permissions ──► Home
                  └──no───► Home Dashboard
                              │
                              ├─► Interactive Map (floating search)
                              │     ├─► Business Detail
                              │     └─► Route Planner ──► Active Navigation
                              ├─► Nearby Essentials (CR, food, gas, ATM, etc.)
                              │     └─► CR Finder (specialized view)
                              ├─► AI Assistant Chat (modal sheet)
                              ├─► Saved Trips ──► Trip Detail
                              ├─► Community Reviews ──► Submit Review
                              └─► Profile ──► Offline Mode / Settings
```

### 2.1 First-run flow (≤ 60 seconds to value)

1. Splash (logo + gradient reveal) — 1.5s
2. Onboarding slide 1 — *"Find clean comfort rooms in seconds"*
3. Onboarding slide 2 — *"Plan smarter trips with AI"*
4. Onboarding slide 3 — *"Works offline — even sa probinsya"*
5. Location + notification permissions (soft-asked with rationale card)
6. Home with smart suggestions for current location

---

## 3. Screen-by-screen Specs

### 3.1 Splash Screen
- **Visual:** Centered "L" monogram in emerald-to-sky-blue gradient, subtle parallax of map grid lines fading in behind.
- **Motion:** Logo scales from 0.8 → 1.0 with spring curve; tagline fades in after 600ms.
- **Duration:** 1.5s, then auto-routes.

### 3.2 Onboarding (3 slides)
- Full-bleed photographic background (Filipino travel imagery: Banaue, BGC skyline, Siargao).
- Bottom frosted-glass card: title + 1-line copy + page dots.
- Skip button top-right (Cupertino-style, small).
- Final CTA: gradient "Get Started" pill.

### 3.3 Home Dashboard
- **Top:** "Magandang umaga, Maria 👋" greeting + avatar + notification bell.
- **Floating search bar** (frosted): *"Saan ka papunta?"* with mic icon.
- **Quick action chips** (horizontal scroll): `CR Finder`, `Food`, `Gas`, `ATM`, `Parking`, `Charging`.
- **"Suggested for you"** — dynamic cards based on time of day & location:
  - Morning: nearby breakfast spots
  - Lunch: budget kainan within 500m
  - Evening: safe parking near destination
- **"Continue your trip"** card if a saved trip is active.
- **Comfort Score spotlight** — featured high-rated place of the day.
- **Bottom nav:** Home · Map · AI · Trips · Profile (5 tabs, center AI is elevated FAB-style).

### 3.4 Interactive Map Screen
- Full-bleed map (`flutter_map` w/ OSM tiles, dark/light themed).
- **Floating top search bar** with frosted blur.
- **Filter pills** below search: All · CR · Food · Gas · ATM · Parking.
- **Custom map pins:**
  - Emerald drop for restrooms with Comfort Score badge
  - Sky-blue for food, gold for gas, etc.
  - Pin scales up on selection with spring; ripple pulse for "verified clean today"
- **Bottom peek sheet** (drag handle): list of nearby results, swipe up for full list.
- **My-location FAB** (frosted circle, bottom-right).
- **Layers FAB** — toggle flood overlay, traffic, jeepney routes.

### 3.5 Route Planner
- Top: "From" + "To" inputs with swap button between them.
- **Smart stops suggestions** auto-injected: *"Add a CR stop?"*, *"Affordable lunch at km 35?"*.
- **Travel mode pills**: Drive · Commute · Walk · Bike.
- **Timeline preview** (vertical, dot-connector): origin → suggested stop → destination, each with ETA + Comfort Score.
- **Estimated cost** (fuel / fare) breakdown card.
- CTA: gradient "Start trip" button (sticky bottom).

### 3.6 CR Finder Screen
- Specialized view. Hero header: *"Clean CRs near you"* + count.
- **Sort tabs:** Nearest · Cleanest · Free · 24/7 · PWD-friendly.
- **List cards** with:
  - Photo, name, distance, ⭐ Comfort Score
  - Tag chips: `Free`, `Bidet`, `Tissue stocked`, `Verified 2h ago`
  - "Last cleaned" timestamp from community
- Floating "Report a CR" button.

### 3.7 Nearby Essentials Screen
- Grid of category cards (2 cols): Food, Gas, Parking, Convenience, Charging, ATM, Tourist, Hidden Gems.
- Tap card → filtered map view.
- Hero metric: *"42 spots within 1 km"*.

### 3.8 AI Travel Assistant Chat
- Modal bottom sheet (90% height) with frosted glass top.
- Avatar: small animated emerald orb (breathing pulse).
- Chat bubbles: user right (sky gradient), AI left (frosted white/charcoal).
- **Suggestion chips above input:** *"Plan my Tagaytay weekend"*, *"Where's the cleanest CR sa SM North?"*, *"Budget food sa Cubao?"*.
- AI replies stream token-by-token with subtle typing dots.
- **Rich responses:** AI can return place cards inline (tap to open Business Detail).
- Voice input mic + Taglish recognition.

### 3.9 Saved Trips
- Top: segmented control — `Upcoming` · `Ongoing` · `Past`.
- Trip cards: cover photo, title, date range, progress bar (for ongoing), party avatars.
- Pull-to-refresh with custom emerald spinner.
- Empty state: friendly illustration + *"Plan your first lakbay"*.

### 3.10 Community Reviews
- Feed of recent reviews (Instagram-feed-style).
- Each card: user avatar, place card, star + Comfort Score breakdown, photos, body, like/comment.
- Filter: `My area`, `Following`, `Trending`.
- FAB: "Write review".

### 3.11 Business Detail Page
- **Hero:** parallax photo carousel, back + save buttons over frosted blur.
- **Title block:** name, category icon, Comfort Score (large pill), distance + ETA.
- **Quick actions row** (frosted circles): Directions · Call · Share · Save.
- **Tag chips:** 24/7, Pet-friendly, Family-friendly, Wi-Fi, PWD-accessible, Flood-safe.
- **Info section:** address, hours (today highlighted), phone, website.
- **Comfort Score breakdown** (4 mini-bars): Cleanliness · Safety · Accessibility · Value.
- **Reviews preview** (3 cards) + "See all".
- **Sticky bottom bar:** "Get Directions" gradient CTA.

### 3.12 User Profile
- Avatar + name + "LakbayPH Explorer Lv. 4" badge.
- Stats row: Trips · Reviews · Places Saved.
- Settings groups (frosted cards): Preferences, Offline Maps, Notifications, About.
- Dark mode toggle with smooth crossfade.

### 3.13 Offline Mode Screen
- Status banner: 🟢 Connected / 🟠 Limited / ⚫ Offline.
- Map regions downloaded (with size + last updated).
- "Download current region" CTA with progress ring.
- List of cached essentials available offline.
- Tip card: *"Pre-download before bagyo season"*.

---

## 4. UX Principles

1. **One-thumb reach** — primary actions in bottom 40% of screen.
2. **Map-first** — everything is anchored to location context.
3. **Frosted glass over photography** — depth without clutter.
4. **Taglish copy** — warm, conversational, never robotic.
5. **Progressive disclosure** — Comfort Score is one number, expandable to 4 sub-scores.
6. **Optimistic UI** — saves & reviews feel instant.
7. **Always show offline state** — never silently fail.

---

## 5. Animation & Motion Ideas

| Surface | Motion |
|---|---|
| Splash logo | Spring scale + gradient sweep |
| Onboarding | Parallax photo + slide-up frosted card |
| Map pin tap | Spring scale 1.0 → 1.25 → 1.0 + ripple |
| Bottom sheet | iOS rubber-band drag with snap points (peek / half / full) |
| AI assistant orb | Continuous breathing 2.0s loop; pulse on response |
| Bottom nav | Hero icon morph + emerald underline slide |
| Card press | Scale 0.97 + soft shadow lift |
| Theme switch | Crossfade 300ms with circular reveal from toggle |
| Trip timeline | Staggered fade-in (80ms stagger) on enter |
| Verified badge | Tiny sparkle animation on first appearance |

All motion uses **`Curves.easeOutCubic`** by default, **spring** for tactile feedback, and respects iOS reduced-motion setting.

---

## 6. Accessibility

- WCAG AA contrast minimums on all text over photography (frosted overlays guarantee this).
- Dynamic Type / text scale support up to 200%.
- VoiceOver / TalkBack labels on every actionable element.
- Min tap target 44×44.
- Color is never the only signal (icons + text alongside color states).
- PWD-accessible filter is a first-class feature, not buried.

---

## 7. Localization

- **Default:** English (PH)
- **v1.1:** Filipino (Tagalog), Bisaya
- All copy externalized via `flutter_localizations` + ARB files.
- Taglish blend is curated (e.g., *"Saan ka papunta?"*) — feels native, not auto-translated.

---

## 8. App Store Presentation Direction

**Screenshots (6 frames):**
1. Hero — Map with frosted pins + tagline *"Plan. Navigate. Find comfort."*
2. CR Finder list — *"Find clean comfort rooms in seconds"*
3. AI chat — *"Your Taglish travel buddy"*
4. Route planner — *"Smart stops along your trip"*
5. Business detail — *"Know before you go — Comfort Score™"*
6. Offline mode — *"Works pati sa probinsya"*

**Keywords:** philippines, travel, commute, restroom finder, CR, MRT, jeepney, AI travel assistant, offline maps, gas, parking, tagaytay, baguio.

---

*See `BRANDING.md` for visual identity and `ARCHITECTURE.md` for technical design.*
