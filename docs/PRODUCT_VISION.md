# LakbayPH — Product Vision & Startup Blueprint

> *"Lakbay" (Tagalog: a journey) — the AI-powered Filipino travel, comfort,
> and discovery super app. Built for the Philippines, designed for the world."*

This is the master investor-ready product document for LakbayPH. It complements:
- `DESIGN.md` — screen-by-screen UI/UX specs
- `BRANDING.md` — brand system, color, typography, iconography
- `ARCHITECTURE.md` — engineering architecture
- `ANDROID.md` — Android build & release pipeline

---

## 0. One-liner

**LakbayPH is the AI travel companion built for how Filipinos actually move** —
through floods, jeepneys, malls, provincial roads, sari-sari stops, and 30-minute
queues for a clean restroom. We make every trip more comfortable, more informed,
and more *human*.

---

## 1. Product Vision

### 1.1 Problem
Existing map apps treat the Philippines like any other geography. They don't know:
- That the nearest "clean restroom" is often inside a mall, not on the street.
- That a 5km trip can take 90 minutes because of EDSA.
- That a P50 jeepney + P15 tricycle is the *real* route, not a P450 Grab.
- That **flood-prone roads** kill itineraries every rainy season.
- That Filipinos travel as **families** — kids, lolos, pets, balikbayan boxes.

### 1.2 Solution
LakbayPH is the **comfort-first, AI-native mobility platform** that:
1. Plans trips that *Filipinos* would actually take.
2. Surfaces the **closest, cleanest, safest comfort stops** (CRs, food, parking).
3. Warns about flooding, traffic, and unsafe areas in **real time**.
4. Learns each user's preferences via a private on-device + cloud AI graph.
5. Builds the largest **community-verified Comfort Score™ index** in PH.

### 1.3 Vision (3-year horizon)
> *Become the default trip-planning layer for every Filipino with a smartphone —
> and the data backbone for tourism, logistics, and urban planning in the PH.*

### 1.4 Mission
Make travel in the Philippines **comfortable, safe, and equitable** through
AI-powered, community-verified, locally-aware technology.

### 1.5 Why now
- Smartphone penetration in PH: **86%+ (2025)**.
- Domestic tourism rebound: **DOT 2024 = 5.4M overnight tourists**.
- LLMs are finally cheap enough for **conversational travel UX at scale**.
- Climate change → flooding is now a **daily logistics problem**, not seasonal.
- Gen-Z + millennials want **TikTok-shareable, hyper-local travel stories**.

---

## 2. Target Users & Personas

### Persona A — *"Maria, the Daily Commuter"* (35M people)
- 24-35 yo, Metro Manila / Cebu / Davao, female, office worker
- Pain: needs clean CR between LRT and BGC; never knows where flooding is
- LakbayPH wins by: 1-tap "nearest clean CR", flood-aware reroute

### Persona B — *"Joey, the Provincial Roadtripper"* (8M)
- 28-45 yo, owns car, monthly long-drive to province
- Pain: bad rest stops, no fuel info, kids need CR every 90 min
- LakbayPH wins by: AI itinerary with comfort stops, offline maps

### Persona C — *"Tin, the Solo Female Explorer"* (4M)
- 22-30 yo, Gen-Z, content creator, safety-conscious
- Pain: unsafe areas, can't trust random Google reviews
- LakbayPH wins by: "Safe for solo female" score, community verification

### Persona D — *"Lolo Ramon, the Senior Traveler"* (3M)
- 60+, travels with family, PWD-adjacent
- Pain: needs PWD ramps, seated CRs, slow walkable routes
- LakbayPH wins by: accessibility tags, large-font mode, family routing

### Persona E — *"Aileen, the Balikbayan / Tourist"* (5M annually)
- Filipino abroad or foreign visitor
- Pain: doesn't know "where Filipinos really go"
- LakbayPH wins by: AI tagalog assistant, hidden gems, pasalubong guide

---

## 3. Core Differentiators (the "moat")

| # | Differentiator | Why it's defensible |
| --- | --- | --- |
| 1 | **Comfort Score™** | Proprietary 4-axis index (cleanliness, safety, accessibility, value), grown via community + verification economy. |
| 2 | **CR Finder** | Largest community-verified restroom DB in PH — viral on TikTok and Twitter. |
| 3 | **Flood-aware routing** | Integration with NOAH + PAGASA + crowdsourced reports. Nobody else does this for cars + pedestrians. |
| 4 | **Filipino-first AI** | LLM tuned with Tagalog/Bisaya phrases, jeepney slang, mall lingo, PH transit DSL. |
| 5 | **Mall navigation** | First-mover on indoor mall wayfinding for SM, Ayala, Robinsons. |
| 6 | **Comfort graph** | Each user's private "comfort preferences" embedding — drives retention. |
| 7 | **Offline-first** | Works in elevators, basements, jeepneys, and provincial dead zones. |

---

## 4. Full Feature Architecture

### 4.1 AI Smart Trip Planner
Inputs: origin · destination · date · time · transport type · budget · companions
(family/solo/senior/pet/kids) · mood (relaxing/foodtrip/productive/scenic).

LLM + rules engine emits:
- Optimal **multi-leg route** with transfers
- **Stopover suggestions** ranked by Comfort Score
- **Fuel / EV charging** stops within range
- **Restroom** waypoints every ≤ 90 min for senior/kid trips
- **Food** stops matched to budget + mood
- **Safe parking** at destination
- **Low-traffic timing** ("leave 6:40 AM to avoid EDSA spike")
- **Weather + flood-aware** reroute
- **Public-transport alternatives** (jeepney + MRT + UV Express combos)

### 4.2 CR Finder (viral feature)
Per restroom:
- Cleanliness, queue estimate, bidet, tissue, baby changing, PWD ramp
- Safety score (lighting, attendant present)
- Free vs paid (P5 / P10 / mall-only)
- Operating hours, air-con, gender-neutral, family room
- Photos (community + verified)
- Last verified timestamp

Verification economy:
- Users earn **Comfort Points** for verifying within 24h freshness window
- Verified Explorers (Lv. 5+) gain trust weight on Comfort Score

### 4.3 Nearby Essentials
14 categories — restaurants, cafés, gas, parking, convenience, EV charging,
pharmacies, ATMs, coworking, attractions, hidden gems, viewpoints, pet-friendly,
family-friendly. Filters: open now · crowd level · budget · safety · pet · PWD.

### 4.4 AI Travel Assistant ("Lakbay")
Modes: chat · voice · trip-planning · place-explainer.
Supports Tagalog + English code-switching.
Tool-calls: search_places, plan_route, get_weather, get_traffic, save_trip.
Memory: long-term user prefs (vector DB) + short-term session (Redis).

### 4.5 Realtime Community System
Live reports: traffic · flooding · crowding · CR conditions · safety incidents.
Gamification: Bronze → Silver → Gold → Verified Explorer → Local Guide tiers.
Photo + video uploads with auto EXIF stripping and on-device moderation.

### 4.6 Offline Travel Mode
- Tile-based map caching (vector tiles preferred)
- Itinerary + saved places + reviews available offline
- Emergency Mode: 1-tap shows nearest hospital, police, evac center
- City packs: Metro Manila (180MB), Cebu (90MB), Davao (110MB), Boracay (40MB)

### 4.7 Filipino-specific
Jeepney/MRT/LRT/UV stops · tricycle zones · mall navigation · flood prone
overlay · barangay tags · sari-sari markers · public market discovery ·
pasalubong recommendations · rest-stop curation · solo-female safety score ·
typhoon-aware adjustments.

---

## 5. UX Flow & User Journey

### 5.1 First-Run Journey (cold start to value < 60s)
```
Open app → Splash 1.5s
  → Onboarding 3 swipes (CR · AI · Comfort)
  → Sign in (Apple / Google / Email — skippable)
  → Permissions request (Location: "to find clean CRs near you")
  → Home dashboard with auto-populated "near you" cards
  → First magic moment: tap "Find clean CR" → result in <2 taps
```

### 5.2 Daily Loop
```
Open → Home → either:
  (a) Quick action chip (CR / Food / Gas / Parking) → Map peek card → Detail
  (b) Type in AI orb → conversational plan → Save trip → Navigate
  (c) Flood/traffic banner → reroute → arrive safely
```

### 5.3 Power Loop (Verified Explorer)
```
Arrive at place → push notif "Verify CR conditions?" → 3-tap rating
  → +25 Comfort Points → leaderboard update → social share card
```

---

## 6. Screen Catalog (20 screens)

| # | Screen | Status | Notes |
| --- | --- | --- | --- |
| 1 | Splash | ✅ shipped | Brand reveal + state restore |
| 2 | Onboarding | ✅ shipped | 3 cinematic slides |
| 3 | **Login & Social Auth** | ✅ shipped | Apple / Google / Email + skip |
| 4 | Home Dashboard | ✅ shipped | Greeting · search · quick actions · continue trip |
| 5 | Interactive Map | ✅ shipped | OSM tiles · category filters · peek card |
| 6 | Route Planner | ✅ shipped | Multi-leg · cost · timeline |
| 7 | AI Assistant Chat | ✅ shipped | Suggestions · message bubbles · mock LLM |
| 8 | CR Finder | ✅ shipped | Sort + report FAB |
| 9 | Nearby Essentials | ✅ shipped | 14-category grid |
| 10 | Business Detail | ✅ shipped | Parallax · comfort breakdown |
| 11 | Saved Trips | ✅ shipped | Upcoming / ongoing / past |
| 12 | Community Feed | ✅ shipped | Reviews & verification stream |
| 13 | **Notifications** | ✅ shipped | Categorized inbox · realtime alerts |
| 14 | User Profile | ✅ shipped | Stats · tier · prefs |
| 15 | **Settings** | ✅ shipped | Account · privacy · language · data |
| 16 | Offline Mode | ✅ shipped | City packs · connectivity status |
| 17 | **Flood Alert** | ✅ shipped | Realtime PAGASA/NOAH + community |
| 18 | **Travel Timeline** | ✅ shipped | Year-in-review · journey stats |
| 19 | **Smart Recommendations** | ✅ shipped | AI-curated For You feed |
| 20 | **Premium Subscription** | ✅ shipped | Lakbay+ paywall · pricing tiers |

Each screen is specified in `docs/DESIGN.md`.

---

## 7. Technical Architecture (summary)

See `ARCHITECTURE.md` for the full spec. Highlights:

**Client** — Flutter 3.27 · provider (today) / Riverpod-ready · go_router ·
flutter_map (OSM) · Hive for offline · flutter_animate for motion.

**Backend** — ASP.NET Core 8 microservices behind an API Gateway (YARP):
`places-svc` · `trips-svc` · `ai-svc` · `community-svc` · `alerts-svc` ·
`auth-svc` · `notification-svc`.

**Data** — PostgreSQL 16 + **PostGIS** for geospatial · Redis 7 for cache &
sessions · **pgvector** for embeddings · Elasticsearch for full-text · S3/R2
for media · ClickHouse for analytics.

**Realtime** — SignalR for traffic/flood streams · FCM for push.

**AI** — OpenAI GPT-4o-mini (primary) + Gemini 1.5 Flash (fallback) +
Llama-3-8B fine-tuned on PH commute corpus (private cloud) for low-cost
intent classification. Vector store: pgvector → Pinecone at scale.

**Infra** — Docker · Kubernetes (Azure AKS, region: Southeast Asia) ·
Cloudflare CDN + R2 · Sentry · Datadog · GitHub Actions CI/CD.

---

## 8. Database Architecture (high-level)

```
users(id, email, phone, name, avatar_url, tier, lang, created_at, push_token)
user_prefs(user_id, mood, budget_band, transport_pref, companions, embedding)
places(id, name, category, location[geog], address, hours_json, verified_at)
comfort_scores(place_id, cleanliness, safety, accessibility, value, count,
               recomputed_at)
reviews(id, place_id, user_id, rating, comfort_breakdown_json, body, photos[],
        created_at, likes, status)
trips(id, user_id, origin[geog], dest[geog], mode, cost_php, status,
      stops_json, created_at)
trip_legs(id, trip_id, ord, from_id, to_id, mode, duration_min, cost_php)
ai_messages(id, user_id, session_id, role, content, embedding[1536], tool_call)
realtime_reports(id, user_id, type, location[geog], severity, body, photos[],
                 expires_at, verified_count)
flood_alerts(id, source, geom[geog], severity, started_at, ends_at, body)
badges(id, name, icon, criteria_json)
user_badges(user_id, badge_id, awarded_at)
saved_places(user_id, place_id, note, created_at)
notifications(id, user_id, type, payload_json, read_at, created_at)
subscriptions(user_id, tier, store, started_at, ends_at, auto_renew)
```

Geospatial indexes (`GIST`) on every `geog` column. Composite indexes:
`(category, location)`, `(user_id, created_at desc)`.

---

## 9. AI System Design

### 9.1 Pipelines
1. **Intent classification** — small fine-tuned Llama-3-8B (cheap, fast).
2. **Tool router** — GPT-4o-mini with function-calling against our API.
3. **Place recommender** — hybrid: BM25 (Elasticsearch) + vector cosine
   (pgvector) with re-ranker (cross-encoder).
4. **Route optimizer** — graph + LLM-as-judge for soft constraints
   (e.g., "scenic but fast").
5. **Comfort prediction** — gradient-boosted tree on temporal + community
   features; updates every 6h.
6. **Safety scoring** — multi-signal (lighting density, incident reports,
   community ratings, time-of-day, gender-aware).

### 9.2 Personalization
Each user has a **prefs embedding** (1536-d) updated by:
- Explicit prefs (onboarding choices)
- Implicit signals (saves, dwell time, repeat visits)
- Trip outcomes (rating after trip)

Recommendations are scored as
`final_score = 0.5·content_match + 0.3·comfort + 0.15·distance + 0.05·novelty`.

### 9.3 Cost control
- Aggressive caching of LLM completions keyed by (intent_hash, user_tier)
- ~75% of queries served by cheap fine-tuned model
- LLM token budget per free user: 50k/day; Premium: 500k/day

---

## 10. Realtime System

```
[Client]  ←—— SignalR Hub ——→  [alerts-svc]
                                    │
                                    ├── PAGASA poller (5 min)
                                    ├── NOAH WMS poller (10 min)
                                    ├── MMDA Twitter scraper (1 min)
                                    └── community reports (instant)
```
Backpressure: client subscribes only to a **3 km radius** + saved-trip corridors.
Fan-out: Redis Streams → fan-out to SignalR groups by geo-hash.

---

## 11. Third-Party Integrations

### Mapping
- **OpenStreetMap** (primary, free) via flutter_map + Tile cache
- **Mapbox** vector tiles (premium tier, P0.0005/tile after 50k MAU)
- **HERE Maps** (fallback for routing in poor OSM coverage areas)
- **Google Maps Platform** (Places API only, $17/1k req — used for verification)

### Transportation
- **Grab API** — partner deep-link for ride hand-off (revenue share)
- **Angkas / JoyRide / Move It** — partner deep-links
- **LTFRB open data** — public transport routes (GTFS-PH)
- **DOTr** — official transit feeds

### Traffic
- **Waze for Cities** partnership (free, government-tier)
- **MMDA Traffic** (public REST feed)
- **Google Traffic** (paid API; used sparingly)

### Weather + Disaster
- **PAGASA** open API — weather + typhoon
- **Project NOAH** — flood hazard maps (WMS)
- **GeoRiskPH** — multi-hazard
- **OpenWeatherMap** — international fallback

### Business Data
- **Google Places** (verification only)
- **Foursquare Places API** — supplementary catalog
- **Yelp Fusion** — international travelers
- **Facebook Places** — community pages

### Payments
- **GCash Open API** (primary local), **Maya** (secondary)
- **Stripe** (international + cards), **Apple Pay**, **Google Pay**

### Auth
- **Firebase Auth** (Apple, Google, email, phone OTP via local SMS gateway)

### AI
- **OpenAI** GPT-4o-mini · text-embedding-3-small
- **Gemini** 1.5 Flash (fallback + non-OpenAI customer hedge)
- **Anthropic Claude** Sonnet (long-context itineraries)
- **Pinecone** (vector at scale) — pgvector for <1M vectors

### Realtime
- **SignalR** · **WebSockets** · **Firebase Realtime DB** (chat presence)

### Analytics
- **Firebase Analytics** · **Mixpanel** (funnels) · **Amplitude** (cohorts)

### Push
- **FCM** · **OneSignal** (rich notifications + segmentation)

### Storage
- **Cloudflare R2** (zero-egress, cheap) · **S3** (DR) · **Firebase Storage**

### Observability
- **Sentry** (client + server) · **Datadog** (APM) · **Better Stack** (uptime)

---

## 12. API Ecosystem

Public REST (v1) examples:
```
GET    /v1/places/nearby?lat&lng&category&radius
GET    /v1/places/{id}
POST   /v1/places/{id}/reviews
GET    /v1/trips
POST   /v1/trips
POST   /v1/trips/smart-plan          # AI route
POST   /v1/ai/chat                    # streaming SSE
GET    /v1/alerts/flood?bbox
POST   /v1/community/reports
GET    /v1/users/me
PATCH  /v1/users/me/prefs
GET    /v1/notifications
POST   /v1/subscriptions/checkout
```
SDKs auto-generated via OpenAPI 3.1 for Dart, TypeScript, Swift, Kotlin, Python.

---

## 13. Scalability Planning

| Stage | MAU | Strategy |
| --- | --- | --- |
| Seed | 0 – 10k | Single AKS node pool · single Postgres · Redis Standard |
| Series A | 10k – 250k | Read replicas · Redis Cluster · CDN for media · SignalR scale-out via Redis backplane |
| Series B | 250k – 2M | Microservices split · Citus / partitioned tables · pgvector → Pinecone migration · multi-region (PH Manila + SG) |
| Scale | 2M – 20M | Event-sourced core · Kafka · ClickHouse analytics · Anycast CDN · regional active-active |

---

## 14. Security & Privacy

- **Data residency** in PH where required (NPC RA 10173 compliance).
- TLS 1.3 everywhere; certificate pinning on client.
- OAuth 2.1 + PKCE for client; short-lived JWT (15 min) + refresh.
- **Privacy-by-design**: location precision is rounded to 250 m unless user
  explicitly enables "precise" for navigation.
- All photos auto-stripped of EXIF GPS server-side.
- **PII vault** (separate encrypted schema) — names, phone, email only.
- Penetration test pre-launch (CREST / OSCP certified vendor).
- DPO (Data Protection Officer) registered with NPC.

---

## 15. Offline Support System

- **Hive** boxes for: places, trips, reviews, prefs, notifications.
- **Tile cache** with LRU eviction (default cap 500 MB; user-configurable).
- **Sync engine**: outbox pattern — community reports queued, replayed on
  reconnect with idempotency keys.
- **Optimistic UI** — saved trips and reviews appear instantly; server confirms
  in the background.
- **Conflict resolution** — server wins for places; client wins for personal
  notes/saved.

---

## 16. Monetization Strategy

### 16.1 Lakbay+ (B2C subscription) — **primary revenue**
- ₱99/mo or ₱799/yr
- Unlimited AI trip plans (vs 3/day free)
- Offline city packs (vs 1 free)
- "Local Guide" hidden-gem feed
- Ad-free, larger LLM budget, priority support
- Family plan (4 seats) ₱249/mo

### 16.2 Lakbay Business (B2B SaaS)
- Verified business profile + insights dashboard ₱1,499/mo
- Promoted Discovery (CPC) — auction-based, capped at 20% of feed
- Comfort Score Verified Badge (P9,999/yr)

### 16.3 Enterprise / Government
- Tourism boards: aggregated travel insights API (P500k/yr per LGU)
- Logistics: routing API with PH-specific traffic + flood (per-request)
- Urban planning: anonymized mobility data (consent-gated, P2M/yr per agency)

### 16.4 Affiliate
- Booking deep-links (Klook, Agoda, KKday) — 4-10% rev share
- Ride-hailing partner referral (Grab/Angkas) — ₱5-15 per completed trip
- Gas station loyalty (Shell, Petron) — CPM + CPA mix

### 16.5 Sponsored discovery
- Native, clearly-labeled, max 1 per 6 cards.

### 16.6 Targets (yr 3 base case)
- 1.2M MAU · 4% Lakbay+ conversion = 48k subs · ₱799 avg = **₱38M ARR**
- 8k business profiles × ₱1,499 = **₱144M ARR**
- Enterprise: 12 LGUs + 4 logistics = **₱14M ARR**
- Affiliate: **₱22M / yr**
- **Total ARR target: ₱218M (~$3.9M USD)**

---

## 17. Growth & Virality

- **CR Finder shareable cards** — "I found a 9.4 CR at SM North!" → TikTok/IG.
- **Travel Timeline** — Spotify Wrapped for trips, year-end share.
- **Referral** — both sides get 30 days of Lakbay+ on signup.
- **Local Creator Program** — verified TikTok travel creators get co-branding.
- **Comfort Score badges** for businesses — displayed in storefronts.
- **Public Comfort leaderboard** per city/mall — "Cleanest CRs of Q3 2026".
- **Embeddable widgets** for tourism websites.

---

## 18. Business Expansion Roadmap

| Quarter | Milestone |
| --- | --- |
| 2026 Q2 | MVP launch in Metro Manila (TestFlight + Play Beta) |
| 2026 Q3 | Public launch · Cebu + Davao city packs · Lakbay+ subscription live |
| 2026 Q4 | Mall partnerships (SM, Ayala) · GCash integration |
| 2027 Q1 | Business dashboard · Verified Comfort badge program |
| 2027 Q2 | Government API · DOT partnership · barangay LGU pilot |
| 2027 Q3 | Tourism boards expansion (Palawan, Bohol, Siargao) |
| 2027 Q4 | Indonesia & Vietnam expansion (same comfort-finder thesis) |
| 2028 | LakbayASEAN — multi-country super app |

---

## 19. Brand Direction (startup-grade)

- Wordmark: **LakbayPH** — geometric sans, custom "ay" ligature suggesting a road.
- Mark: a stylized "L" that morphs into a map pin, with an emerald-to-sky gradient.
- Voice: warm · clever · pro-Filipino · never condescending · low cringe.
- Imagery: real people · jeepneys at golden hour · clean mall CR aesthetics ·
  rain-soaked streets shot well · authentic, not stocky.
- Tagline: **"Travel the Philippines comfortably."**
- Anti-tagline: never use "premium" in marketing copy. Show, don't say.

---

## 20. App Store Presentation

- **App icon** — emerald-sky gradient with white "L" pin glyph.
- **Screenshot 1** — Home with the AI orb pulsing, headline:
  *"Plan trips like a Filipino, not a tourist."*
- **Screenshot 2** — CR Finder: *"The cleanest CR in 200m."*
- **Screenshot 3** — Flood alert reroute: *"Around the flood. Right now."*
- **Screenshot 4** — AI chat in Tagalog: *"Magtanong sa Tagalog, sasagot kami."*
- **Screenshot 5** — Travel Timeline: *"Your year in journeys."*
- **Screenshot 6** — Premium paywall: *"Lakbay+ — unlimited AI, offline maps."*
- **Preview video** (30s) — kinetic typography + real footage + UI overlays.
- **Featured pitch to Apple PH** — "App of the Day for ASEAN Travel Month".

---

## 21. Premium UI Direction

- **Layered glass** — `BackdropFilter` blur on floating cards (`σ=24` light /
  `σ=32` dark) over animated map tiles.
- **Dynamic gradients** that shift with time of day (golden 5–7 PM, indigo at night).
- **Microinteractions** — every tap has a spring scale (0.96 down / 1.0 up)
  with 180 ms ease-out-back curve.
- **Map cinematic** — vector tile rendering with smooth zoom-and-tilt on
  selection (Mapbox-native; OSM fallback uses image tiles).
- **AI orb** — Lottie + custom shader pulsing at 1.4 Hz when idle, 0.9 Hz
  when listening, gradient hue-shifts on emotion.
- **Onboarding** — full-bleed video loops at 60fps + parallax overlay.

---

## 22. Animation & Interaction Ideas

- **Hero shared-element** transitions between map peek-card and detail page.
- **Parallax app bar** in business detail (current MVP) — extend with
  blur-as-scroll for premium feel.
- **Skeleton shimmer** with brand emerald → sky gradient.
- **Pull-to-refresh** becomes a Lakbay compass spinning to recalibrate.
- **Trip success animation** — confetti + map zoom-out flyover replay.
- **CR verified haptic** — UIImpactFeedbackGenerator (.success) on iOS.

---

## 23. Infrastructure Recommendations

- **Cloud** — Azure (PH region) primary; AWS Singapore for DR.
- **Compute** — AKS (Kubernetes) with KEDA autoscaling on SignalR + AI queues.
- **DB** — Azure Database for PostgreSQL Flexible Server, HA pair, PITR 35d.
- **Cache** — Azure Cache for Redis (Standard C2 → Cluster C5 at scale).
- **Storage** — Cloudflare R2 (egress-free) + Azure Blob (DR replica).
- **CDN** — Cloudflare (global) + Akamai for AS-Pacific premium tier.
- **DNS** — Cloudflare with Argo + Bot Mgmt.
- **CI/CD** — GitHub Actions → ACR → AKS via Helm; iOS Fastlane → TestFlight;
  Android Gradle → Play Internal track.
- **IaC** — Terraform modules per service; Pulumi for K8s manifests.
- **Secrets** — Azure Key Vault + Workload Identity (no static SP creds).

---

## 24. Why we win

1. **No incumbent loves the Filipino commuter the way we do.**
2. **Comfort Score** is a data moat that compounds with every verification.
3. **AI cost curve is collapsing** — we ride it without locking in.
4. **Filipino diaspora** = inbound tourism flywheel = additional CAC channel.
5. **Climate-resilient routing** is a category we *create*, not enter.
6. **Government + tourism boards** desperately need our data layer.

---

## 25. The 90-second pitch

> *"Every Filipino with a smartphone is one Saturday away from a 90-minute
> traffic nightmare, a flooded street, a sketchy parking lot, and a dirty mall
> CR. We built the first AI assistant that understands all four problems —
> because all four are connected. Today we have 13 production screens, 7 more
> ready to ship, a backend in ASP.NET Core, an OpenAI-powered itinerary
> planner, and PH-specific data partnerships. We're raising to take Lakbay+
> from MVP to 1M MAU in 18 months, then to ASEAN. We are Apple Maps for the
> Filipino reality — and the data backbone for Philippine mobility in 2030."*

— LakbayPH Team
