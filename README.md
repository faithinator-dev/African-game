# PRESIDENT — The Republic

> A real-time presidential governance simulator set in a fictional African republic.

**Project status:** Early playable Flutter prototype  
**Target platform:** Android first  
**Technology:** Flutter + Dart  
**Working title:** PRESIDENT — The Republic

## Vision

Lead a fictional African republic as its sitting President. Manage a cabinet, public finances, national services, regional development and foreign relations while institutions and citizens respond to the consequences of government decisions.

The game focuses on governance, institutional responsibility and the difficult trade-offs involved in leading a diverse country. It does not model real contemporary political parties or candidates.

## Core pillars

1. **A living republic** — ministries, parliament, regional administrations, businesses and civic actors have independent interests.
2. **Real-time simulation** — pause, resume and change simulation speed using a game clock independent of device time.
3. **Consequential governance** — policies have costs, implementation limits, delayed outcomes and trade-offs.
4. **Institutional checks** — the President operates within constitutional and legal constraints.
5. **Regional diversity** — regions have different needs, capabilities and development priorities.
6. **Offline-first** — core simulation and saves are designed to work without a permanent connection.

## Documentation

- [Presidential Game Design](docs/PRESIDENT_GAME_DESIGN.md)
- [Presidential Technical Roadmap](docs/PRESIDENT_TECHNICAL_ROADMAP.md)
- [Phase 1 — Presidential Setup and Office](docs/PHASE_1_PRESIDENTIAL_OFFICE.md)
- [Legacy Historical Game Design](docs/GAME_DESIGN_DOCUMENT.md)
- [Legacy Historical Simulation Architecture](docs/SIMULATION_ARCHITECTURE.md)
- [Historical Data & Research Standard](docs/HISTORICAL_DATA_STANDARD.md)
- [Historical Atlas — Africa, 1500 AD](docs/HISTORICAL_ATLAS_1500.md)
- [Phase 3 — Historical People, Settlements & Territories](docs/PHASE_3_HISTORICAL_WORLD.md)

## Current prototype

The main menu starts a new presidency setup. Players can enter:
- Country name
- Capital city
- National currency name
- President name

The first campaign opens the Presidential Office with:
- Eight fictional ministries and named ministers
- Initial national indicators and treasury
- A real-time simulation clock with pause, 1x, 2x and 4x controls
- A starter presidential briefing
- A pure Dart simulation model and clock tests

The historical Africa atlas remains accessible as an archive of the previous project direction. It is not the active campaign loop.

## Current limitations

This is an early foundation, not a complete government simulator. Cabinet actions, policy implementation, regional maps, parliament, detailed economy, elections and persistent saves are planned phases. Initial dashboard values and all country/minister identities are illustrative fictional game data, not real national statistics. The current clock advances while the presidential office screen is open; background progression and save/resume are not implemented.

## Run locally

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Development principles

- Keep simulation rules independent of Flutter UI.
- Use deterministic simulation steps and testable state transitions.
- Explain why indicators change.
- Keep fictional content clearly distinguished from real-world facts.
- Respect institutional constraints and avoid presenting presidential authority as unlimited.
