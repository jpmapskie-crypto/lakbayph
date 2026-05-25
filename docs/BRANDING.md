# LakbayPH — Brand & Design System

## 1. Brand Essence

| | |
|---|---|
| **Name** | LakbayPH ("lakbay" = journey, voyage in Filipino) |
| **Tagline** | *Plan. Navigate. Find comfort.* |
| **Voice** | Warm, witty, Taglish-aware. Like a friend who knows the best CRs. |
| **Personality** | Calm · Confident · Caring · Local |
| **Anti-personality** | Loud · Generic · Stock-photo corporate |

### Voice examples
- ✅ *"Magandang umaga, Maria — heto ang malinis na CR malapit sayo."*
- ✅ *"Bagyo alert: I-download mo na 'yung map."*
- ❌ *"Welcome user! Please select an option below."*

---

## 2. Logo Direction

- **Wordmark:** `lakbay` in custom soft-geometric sans (think SF Pro + a touch of Filipino baybayin curve on the *y*), followed by superscript `PH` in emerald.
- **Symbol:** A stylized **"L" map-pin** — the bottom of the L curves into a teardrop pin. Inside the pin, a tiny compass dot. Emerald-to-sky gradient.
- **Clearspace:** Equal to the height of the cap-letter.
- **Min size:** 24px (icon), 80px (wordmark).
- **Don'ts:** No drop shadows on the mark, no skews, no rotating, no full-color photo backgrounds without frosted scrim.

---

## 3. Color System

### Brand
| Token | Hex | Use |
|---|---|---|
| `emerald.600` | `#0E8F6E` | Primary brand, CTAs, active states |
| `emerald.500` | `#14A37D` | Hover / pressed |
| `emerald.100` | `#D7F2E8` | Tint backgrounds, chips |
| `sky.500`    | `#3FA8FF` | Gradient end, links |
| `sky.300`    | `#8DCBFF` | Gradient mid |
| `gradient.brand` | `linear-gradient(135deg, #0E8F6E 0%, #3FA8FF 100%)` | Hero CTAs, splash, AI orb |

### Neutrals (light mode)
| Token | Hex |
|---|---|
| `bg.canvas` | `#FAFAFA` |
| `bg.surface` | `#FFFFFF` |
| `bg.frost` | `rgba(255,255,255,0.72)` (blur 24px) |
| `text.primary` | `#0F1417` (charcoal) |
| `text.secondary` | `#5C6770` |
| `text.tertiary` | `#9AA3AB` |
| `border.subtle` | `#ECEEF1` |

### Neutrals (dark mode)
| Token | Hex |
|---|---|
| `bg.canvas` | `#0B0F12` |
| `bg.surface` | `#141A1F` |
| `bg.frost` | `rgba(20,26,31,0.64)` (blur 32px) |
| `text.primary` | `#F4F6F8` |
| `text.secondary` | `#A6B0B8` |
| `border.subtle` | `#1F262C` |

### Semantic
| Token | Hex | Use |
|---|---|---|
| `success` | `#10B981` | Verified, open, clean |
| `warning` | `#F59E0B` | Limited offline, busy |
| `danger`  | `#EF4444` | Flood alert, closed |
| `info`    | `#3FA8FF` | Tips, AI badges |

### Comfort Score gradient
- 9.0–10 → emerald solid
- 7.0–8.9 → emerald → sky
- 5.0–6.9 → amber
- < 5.0  → coral red

---

## 4. Typography

**Primary:** **Inter** (UI, body) — variable, ships via `google_fonts`.
**Display:** **Plus Jakarta Sans** — for hero titles and onboarding ("Plan. Navigate. Explore." vibes).
**Mono:** **JetBrains Mono** — for timestamps, coordinates, codes.

### Scale (iOS-ish)
| Token | Size / Line | Weight | Use |
|---|---|---|---|
| `display.lg` | 34 / 40 | 700 | Splash, onboarding hero |
| `display.md` | 28 / 34 | 700 | Screen titles |
| `title.lg` | 22 / 28 | 600 | Section headers |
| `title.md` | 17 / 22 | 600 | Card titles, nav titles |
| `body.lg` | 17 / 24 | 400 | Default body |
| `body.md` | 15 / 22 | 400 | Secondary body |
| `caption` | 13 / 18 | 500 | Labels, chip text |
| `overline` | 11 / 14 | 600, tracking 1.2 | Tiny labels |

Letter-spacing: -0.2 on display, -0.1 on titles, 0 on body.

---

## 5. Spacing & Layout

- **Unit:** 4pt base. Use multiples: 4, 8, 12, 16, 20, 24, 32, 40, 56.
- **Screen padding:** 20pt horizontal default.
- **Section spacing:** 28pt between sections.
- **Card padding:** 16pt.
- **Radius scale:** `xs:8` `sm:12` `md:16` `lg:20` `xl:28` `pill:999`.
- **Cards default:** radius 20, border 1px `border.subtle`, soft shadow `0 8px 24px rgba(15,20,23,0.06)`.
- **Frosted cards:** backdrop blur 24, white 72% alpha (light) / charcoal 64% (dark).

---

## 6. Iconography

- **Library:** `lucide_icons` (consistent stroke, 1.5px), supplemented with Cupertino for iOS-native flavor.
- **Custom domain icons:** restroom (clean, gender-neutral), jeepney silhouette, MRT/LRT marker, flood drop, comfort-score star, pet-paw.
- **Style:** 1.5px stroke, rounded caps, 24×24 base, monochrome (color from context).

---

## 7. Imagery

- **Photography:** real Philippines locations — Banaue rice terraces, BGC at dusk, Manila jeepneys, Siargao boardwalks, Vigan calesas. Cinematic, slightly desaturated, warm gold/blue grade.
- **Illustration accent:** subtle baybayin script and woven-pattern dividers in onboarding and empty states (low contrast, decorative only).
- **No stock-photo cliché.** Prefer commissioned or licensed local imagery.

---

## 8. Elevation & Shadow

| Token | Spec |
|---|---|
| `shadow.xs` | `0 1px 2px rgba(15,20,23,0.04)` |
| `shadow.sm` | `0 4px 12px rgba(15,20,23,0.06)` |
| `shadow.md` | `0 8px 24px rgba(15,20,23,0.08)` |
| `shadow.lg` | `0 16px 40px rgba(15,20,23,0.12)` |
| `shadow.glow` | `0 0 24px rgba(20,163,125,0.35)` (AI orb, verified pulse) |

Dark mode uses softer shadows + outer emerald glow on focus states.

---

## 9. Components Library (Flutter widgets in `lib/core/widgets/`)

- `FrostedCard` — backdrop blur + tint + border
- `GradientButton` — emerald→sky pill with press scale
- `ComfortScorePill` — animated number + gradient ring
- `CategoryChip` — icon + label, selectable, with spring tap
- `MapPinMarker` — custom pin per category + verified ripple
- `AiOrb` — breathing animated orb, used in nav + chat
- `LakbayBottomNav` — 5-tab with elevated center AI button
- `SectionHeader` — title + optional CTA link
- `EmptyState` — illustration + copy + CTA
- `ConnectivityBanner` — slides down on offline change

---

## 10. Brand Don'ts

- ❌ Don't use the emerald gradient on small text (contrast fails).
- ❌ Don't combine more than 2 brand colors in one component.
- ❌ Don't use heavy drop shadows (we're frosted + soft, not material).
- ❌ Don't anglicize the Taglish copy.
- ❌ Don't use emoji as a replacement for icons in UI chrome.

---

*Implementation tokens live in `lib/core/theme/`.*
