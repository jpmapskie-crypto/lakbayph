# LakbayPH.Api

ASP.NET Core 8 Web API skeleton for the LakbayPH backend.

## Run

```powershell
cd LakbayPH.Api
dotnet restore
dotnet run
```

Then open http://localhost:5080/swagger.

## Endpoints (MVP)

| Method | Path | Purpose |
|---|---|---|
| GET  | `/api/places/nearby?lat&lng&category&radius` | nearby places |
| GET  | `/api/places/{id}` | place detail |
| POST | `/api/places/{id}/reviews` | submit review |
| GET  | `/api/trips` | user trips |
| POST | `/api/trips` | create trip |
| POST | `/api/trips/plan` | smart-plan stops |
| POST | `/api/ai/chat` | AI chat (proxied) |
| GET  | `/api/alerts/flood?region` | flood alerts |

## Next steps

- Wire EF Core + Postgres + PostGIS (see `docs/ARCHITECTURE.md` § 4).
- Replace `AiService` stub with OpenAI / Gemini implementation.
- Add Firebase JWT auth middleware.
