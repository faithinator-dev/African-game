# African Empires — A Living Historical World

> An Android-first historical strategy and living-world simulation, beginning with a researched 1500 AD African atlas and designed to expand globally.

**Project status:** Early playable text-driven sandbox + historical atlas review build  
**Technology:** Flutter + Dart  
**Starting historical snapshot:** 1500 AD

## Current playable flow

1. Launch the app and choose **The Living World**.
2. Create a character, background and ambition.
3. Enter the playable sandbox.
4. Use the Overview, Atlas, People and Chronicle tabs.
5. Open Atlas to explore the world-scale map canvas and inspect the current 1500 AD African research layer.

The sandbox scenario is explicitly fictional. The historical atlas is a separate research-backed layer and should not be confused with generated sandbox events.

## Phase 4 — Historical Time and Political Geography

- Global map navigation with pan and zoom.
- A year scrubber covering 1450–1550 AD.
- 1500 AD is currently the only verified political snapshot.
- Historical geometry records include polity links, geometry type, date validity, confidence, sources and research notes.
- Unsupported years do not reuse the 1500 political overlays.
- Existing African influence zones remain approximate reconstructions, not surveyed borders.

See [Phase 4 — Historical Time and Political Geography](docs/PHASE_4_HISTORICAL_TIME_POLITICAL_GEOGRAPHY.md).

## Historical data

The 1500 AD starter layer includes selected African polities, rulers, settlements and societies. Oyo is the first deeply researched showcase, but its early chronology and territory are represented cautiously. The current map does not yet contain a complete global political dataset.

- [Historical Atlas — Africa, 1500 AD](docs/HISTORICAL_ATLAS_1500.md)
- [Historical Data & Research Standard](docs/HISTORICAL_DATA_STANDARD.md)
- [Phase 3 — Historical People, Settlements & Territories](docs/PHASE_3_HISTORICAL_WORLD.md)
- [Game Design Document](docs/GAME_DESIGN_DOCUMENT.md)
- [Simulation Architecture](docs/SIMULATION_ARCHITECTURE.md)

## Important limitations

- The map canvas is global, but researched political overlays currently cover only a selective set of African records.
- Europe, Asia, the Americas and Oceania still need sourced historical datasets.
- The timeline is not yet a continuous annual simulation; only 1500 AD is currently advertised as a verified snapshot.
- Territory polygons are approximate influence zones, not precise borders.
- The map base uses online OpenStreetMap tiles; offline map packaging is not implemented.
- Campaign save/load and a full historical simulation loop are not yet complete.
- The sandbox prototype is playable but intentionally small.

## Run locally

    flutter pub get
    flutter analyze
    flutter test
    flutter run

## Development principles

- Do not invent historical rulers, settlements, borders or dates to fill map gaps.
- Preserve source provenance and uncertainty.
- Keep historical facts separate from generated campaign outcomes.
- Keep simulation rules deterministic and independently testable.
- Expand globally through researched regional datasets rather than copying modern national borders backward in time.
