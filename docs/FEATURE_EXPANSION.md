# Carpevion EV expansion

Status: backlog, not a claim of implementation. Offline-first, free core, no mandatory account. Preserve existing records and provider abstractions.

| Priority | Module | Acceptance criteria |
|---|---|---|
| P0 | CI and release | JDK 17, analyzer, tests, APK artifact, physical Android smoke test; iOS build on macOS; maintainer approval before merge or signing |
| P0 | Brand migration | Decide final package ID before store registration; maintain migration path for existing users |
| P1 | Charging tools | Wall-energy, tariff and charging-duration estimates; validate input; label estimates |
| P1 | Analytics | Monthly energy, cost/km, efficiency and odometer trends from measured logs; missing data explicitly shown |
| P1 | Reminders | Local due-date notifications for service, EMI, insurance, warranty and charging; opt-in permission |
| P1 | Documents | Private receipt and policy attachments; encrypted export option; deletion and restore tests |
| P1 | Finance | Principal, interest, amortization, prepayment and total ownership cost; distinguish estimates from actual payments |
| P2 | Maps | Embedded map, provider attribution, city search, route alternatives, saved routes, offline fallback |
| P2 | Routing | Multi-stop optimization; compatible chargers, reserve at every leg, estimated charging time and cost; no fabricated availability |
| P2 | Vehicle catalog | Generic cars and scooters plus verified regional model/variant specifications with dates and source URLs |
| P2 | Battery | Manual SOC and measured capacity history; estimated health with method and uncertainty |
| P2 | Settings | Dark/light/system theme, currency and units, accessibility, English/Malayalam localization |
| P3 | Connectivity | Opt-in read-only official OEM APIs or documented BLE/OBD adapters; no control commands or credential scraping |
| P3 | Sync | Optional encrypted transport, scoped access, deletion, conflict resolution and tested restore; no deployment without approval |
| P3 | Community | Moderated charger feedback, stale data labels, abuse reporting, no public precise home location |
| P3 | Advanced planning | Weather/elevation-aware estimates, customizable reserve and consumption; graceful offline fallback |

## Release gates
Each module needs unit tests, relevant widget/integration tests, error and offline states, accessibility review, and privacy review. Do not ship unsupported manufacturer integrations or claim real-time telemetry without a verified provider. No automatic store publication.
