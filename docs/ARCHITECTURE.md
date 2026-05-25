# LakbayPH — Technical Architecture

## 1. High-level

```
┌────────────────────┐        ┌──────────────────────┐        ┌──────────────────┐
│  Flutter App       │ HTTPS  │  ASP.NET Core 8 API  │  EF    │  PostgreSQL +    │
│  (iOS / Android)   │◄──────►│  (LakbayPH.Api)      │◄──────►│  PostGIS         │
└─────────┬──────────┘        └────────┬─────────────┘        └──────────────────┘
          │                            │
          │ FCM push                   │ OpenAI / Gemini proxy
          ▼                            ▼
┌────────────────────┐        ┌──────────────────────┐
│  Firebase          │        │  AI Provider         │
│  (Auth, FCM,       │        │  (LLM, embeddings)   │
│   Firestore lite)  │        └──────────────────────┘
└────────────────────┘
          │
          ▼
┌────────────────────┐
│  Offline cache     │
│  (Hive + tiles)    │
└────────────────────┘
```

## 2. Flutter app structure

```
lib/
├── main.dart
├── core/
│   ├── theme/
│   │   ├── app_colors.dart       # brand + neutral + semantic tokens
│   │   ├── app_typography.dart   # text styles
│   │   ├── app_theme.dart        # light + dark ThemeData
│   │   └── app_spacing.dart
│   ├── router/
│   │   └── app_router.dart       # go_router config
│   ├── widgets/                  # shared design-system widgets
│   │   ├── frosted_card.dart
│   │   ├── gradient_button.dart
│   │   ├── comfort_score_pill.dart
│   │   ├── category_chip.dart
│   │   ├── map_pin_marker.dart
│   │   ├── ai_orb.dart
│   │   ├── lakbay_bottom_nav.dart
│   │   ├── section_header.dart
│   │   └── empty_state.dart
│   └── utils/
├── data/
│   ├── models/                   # Place, Trip, Review, User, AiMessage
│   ├── mock/                     # seed data for MVP
│   └── repositories/             # PlaceRepo, TripRepo, AiRepo
├── features/
│   ├── splash/
│   ├── onboarding/
│   ├── home/
│   ├── map/
│   ├── route_planner/
│   ├── cr_finder/
│   ├── nearby/
│   ├── ai_chat/
│   ├── trips/
│   ├── reviews/
│   ├── business_detail/
│   ├── profile/
│   └── offline/
└── shell/
    └── main_shell.dart           # bottom-nav scaffold
```

### State management
- `provider` + `ChangeNotifier` for screen-level state.
- Repositories are singletons (provided at root).
- No global redux store — keeps mental model simple for MVP.

### Routing
- `go_router` with typed routes.
- Shell route hosts the bottom nav.
- Modal sheets (AI chat, filters) use `showModalBottomSheet` with custom routes for deep-linking.

### Offline strategy
1. **Tile cache** — `flutter_map_tile_caching` keeps last 200 MB of OSM tiles per region.
2. **Place cache** — Hive box `places_cache` keyed by geohash-5, TTL 7 days.
3. **Pending writes** — reviews/reports queued in `pending_ops` box; flushed when online.
4. **Connectivity banner** — `connectivity_plus` listens, shows banner via root scaffold.

---

## 3. Data Models

### Place
```dart
class Place {
  final String id;
  final String name;
  final PlaceCategory category;   // cr, food, gas, parking, atm, ev, store, tourist, gem
  final LatLng location;
  final String address;
  final double comfortScore;      // 0..10
  final ComfortBreakdown breakdown; // cleanliness, safety, accessibility, value
  final List<String> tags;        // "24/7", "pet-friendly", "pwd", "wifi", "flood-safe"
  final List<String> photoUrls;
  final OpenHours hours;
  final String? phone;
  final String? website;
  final int reviewCount;
  final DateTime? lastVerifiedAt;
}
```

### Trip
```dart
class Trip {
  final String id;
  final String title;
  final LatLng origin;
  final LatLng destination;
  final List<TripStop> stops;
  final DateTime startAt;
  final TripStatus status;        // upcoming, ongoing, past
  final TravelMode mode;
  final double estimatedCostPhp;
}
```

### Review, AiMessage, User — see `lib/data/models/`.

---

## 4. Backend (ASP.NET Core 8) — `backend/LakbayPH.Api/`

### Endpoints (MVP)
| Method | Path | Purpose |
|---|---|---|
| GET  | `/api/places/nearby?lat&lng&category&radius` | nearby places |
| GET  | `/api/places/{id}` | place detail |
| POST | `/api/places/{id}/reviews` | submit review |
| GET  | `/api/trips` | user trips |
| POST | `/api/trips` | create trip |
| POST | `/api/trips/plan` | smart-plan (AI-assisted stops) |
| POST | `/api/ai/chat` | proxied LLM chat (streams SSE) |
| GET  | `/api/alerts/flood?region` | flood alerts |
| POST | `/api/cr/report` | community CR report |

### Tech
- ASP.NET Core 8 Minimal APIs + Controllers (hybrid).
- EF Core 8 + Npgsql + **PostGIS** for geospatial queries (`ST_DWithin`, `ST_Distance`).
- Swagger / OpenAPI exposed at `/swagger`.
- JWT auth via Firebase Auth token validation (middleware).
- Rate limiting via `Microsoft.AspNetCore.RateLimiting`.

### Folder structure
```
backend/LakbayPH.Api/
├── Program.cs
├── Controllers/
│   ├── PlacesController.cs
│   ├── TripsController.cs
│   ├── AiController.cs
│   └── AlertsController.cs
├── Models/
│   ├── Place.cs
│   ├── Trip.cs
│   ├── Review.cs
│   └── User.cs
├── Dtos/
├── Services/
│   ├── IPlaceService.cs / PlaceService.cs
│   ├── IAiService.cs / AiService.cs (OpenAI client)
│   └── IGeoService.cs / GeoService.cs
├── Data/
│   └── AppDbContext.cs
└── appsettings.json
```

---

## 5. Firebase usage

| Service | Purpose |
|---|---|
| **Auth** | Phone + Google sign-in for Filipino users |
| **FCM** | Push alerts (flood, traffic, trip reminders) |
| **Firestore** | Realtime community CR verifications (low-write, high-read) |
| **Crashlytics** | Stability monitoring |
| **Remote Config** | Feature flags (e.g., enable AI chat per cohort) |

Configuration files (`google-services.json`, `GoogleService-Info.plist`) are **not committed** — see `firebase_setup.md` after first build.

---

## 6. AI Travel Assistant

**Pipeline:**
1. User message → backend `/api/ai/chat` with conversation context + user location.
2. Backend enriches prompt with nearby places (top 20 by Comfort Score within 2km).
3. LLM (GPT-4o-mini or Gemini 2.5 Flash) responds with structured output:
   ```json
   {
     "reply": "Sa SM North may malinis na CR sa 3rd floor...",
     "place_refs": ["place_id_1", "place_id_2"]
   }
   ```
4. Backend streams reply tokens via SSE; client renders place cards inline using `place_refs`.

**Guardrails:** system prompt enforces Taglish tone, Philippines-only context, and never invents Comfort Scores — uses retrieved data.

---

## 7. Maps

- **MVP:** `flutter_map` with OpenStreetMap tiles (no API key needed → ships immediately).
- **v1.1:** Add Google Maps adapter behind `MapProvider` interface; toggle via build flavor.
- **Mapbox** alternative for custom styling later.

---

## 8. Performance budgets

| Metric | Target |
|---|---|
| Cold start (release iOS) | < 1.8s to interactive Home |
| Map first frame | < 600ms after navigation |
| AI first token | < 1.2s (p50) |
| Bundle size (iOS .ipa) | < 35 MB |
| Memory steady-state | < 180 MB on map screen |

---

## 9. Roadmap

| Version | Highlights |
|---|---|
| **0.1 MVP** | All 13 screens with mock data, OSM map, mock AI, offline cache stub |
| **0.2** | Real backend wired, Firebase Auth, real AI chat |
| **0.3** | Community reviews submit + moderation, flood alerts API |
| **1.0** | Google Maps option, premium tier (offline regions, advanced AI) |
| **1.1** | Group trips, in-app jeepney/MRT directions |
| **2.0** | Wearable (Apple Watch / Wear OS) glanceable CR finder |

---

*See `DESIGN.md` for product/UX specs and `BRANDING.md` for visual identity.*
