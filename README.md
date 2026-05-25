# LakbayPH 🇵🇭

> **Plan. Navigate. Find comfort.** A premium travel & commute companion built for the Philippines.

LakbayPH helps Filipino travelers and commuters plan trips, discover nearby
essentials (clean restrooms, affordable food, safe parking, ATMs, gas, EV
chargers, jeepney/MRT stops), and locate comfort places along the way —
powered by an AI travel assistant, community ratings, and offline-first
maps.

---

## 📦 Repo layout

```
lakbayph/
├── lib/                    # Flutter app source
│   ├── core/               # theme, design system, router, constants
│   ├── data/               # mock data, models, repositories
│   ├── features/           # feature modules (home, map, ai, trips, ...)
│   └── main.dart
├── backend/                # ASP.NET Core 8 Web API skeleton
│   └── LakbayPH.Api/
├── docs/
│   ├── PRODUCT_VISION.md   # YC-grade startup blueprint + monetization
│   ├── DESIGN.md           # UX + screen-by-screen specs
│   ├── BRANDING.md         # brand identity + design tokens
│   ├── ARCHITECTURE.md     # system architecture + data flow
│   ├── ANDROID.md          # Android build & release pipeline
│   └── IOS.md              # iOS build & TestFlight pipeline
└── pubspec.yaml
```

## 🚀 Quick start

```powershell
# Flutter app
flutter pub get
flutter run

# Backend (optional, requires .NET 8 SDK)
cd backend/LakbayPH.Api
dotnet restore
dotnet run
```

## 📚 Documentation

- **[docs/PRODUCT_VISION.md](docs/PRODUCT_VISION.md)** — Investor-ready blueprint, personas, monetization, AI architecture, growth strategy
- **[docs/DESIGN.md](docs/DESIGN.md)** — UX flows + 20 screen specs + animation ideas
- **[docs/BRANDING.md](docs/BRANDING.md)** — Brand voice, logo, color tokens, typography
- **[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)** — Tech stack, APIs, data models, offline strategy
- **[docs/ANDROID.md](docs/ANDROID.md)** — Android build, signing, Play Store release
- **[docs/IOS.md](docs/IOS.md)** — iOS build, signing, TestFlight & App Store release

## 📱 Screens (20)

Splash · Onboarding · **Login** · Home · Map · Route Planner · AI Chat · CR
Finder · Nearby Essentials · Business Detail · Saved Trips · Community Feed ·
**Notifications** · Profile · **Settings** · Offline · **Flood Alert** ·
**Travel Timeline** · **Smart Recommendations** · **Lakbay+ Premium**

## 🛠 Tech stack

| Layer       | Technology |
|-------------|------------|
| Mobile      | Flutter 3.x (iOS + Android) |
| Maps        | `flutter_map` (OSM) for MVP, swappable to Google Maps / Mapbox |
| State       | `provider` + `ChangeNotifier` |
| Routing     | `go_router` |
| Storage     | `shared_preferences` + `hive` (offline cache) |
| Backend     | ASP.NET Core 8 Web API |
| Realtime    | Firebase (FCM, Firestore) — config notes in ARCHITECTURE.md |
| AI          | OpenAI / Gemini through backend proxy |

## 🇵🇭 Philippines-first features

- **Comfort Score™** — composite cleanliness + safety + accessibility rating
- **Commute-aware routing** — jeepney, MRT, LRT, PUV stops surfaced inline
- **Flood-prone alerts** — overlay during typhoon season
- **24/7 indicators**, **pet-friendly**, **family-friendly** filters
- **Mall navigation** support (SM, Ayala, Robinsons)

---

© 2026 LakbayPH. Built with ❤️ in the Philippines.

