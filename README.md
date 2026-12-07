# African Empires — A Living Historical World

> A continent-wide historical grand-strategy and living-world simulation centred on Africa's many societies, political systems, settlements, and interconnected histories.

**Project status:** Early playable Flutter prototype (v0.1.0)  
**Initial target:** Android  
**Primary technology direction:** Flutter + Dart  
**Working title:** African Empires

## Vision

African Empires is a text-driven historical strategy simulation presented through an interactive historical atlas of the African continent. The map is the player's primary way to understand the world; reports, characters, institutions, decisions, and a living chronicle make that world feel inhabited.

The player is part of history, not the centre of it. Kingdoms, councils, rulers, merchants, settlements, and influential individuals must make decisions independently. Their choices continue to shape the world whether or not the player intervenes.

## Core pillars

1. **Africa-wide historical atlas** — a map spanning North, West, East, Central, and Southern Africa, including Madagascar, with time-appropriate political geography.
2. **Historically distinct societies** — political institutions, succession, culture, economy, and social organisation must be researched rather than flattened into one generic model.
3. **Living world simulation** — independent polities, institutions, characters, and settlements pursue their own interests and respond to changing conditions.
4. **Text-led grand strategy** — meaningful decisions and consequences are communicated through reports, events, correspondence, and the chronicle.
5. **Historical campaigns and sandbox** — researched starting conditions can lead into documented history or clearly labelled alternate developments.
6. **Offline-first play** — the core simulation and saves must work without a permanent internet connection.

## Documentation

- [Game Design Document](docs/GAME_DESIGN_DOCUMENT.md)
- [Simulation & Technical Architecture](docs/SIMULATION_ARCHITECTURE.md)
- [Historical Data & Research Standard](docs/HISTORICAL_DATA_STANDARD.md)
- [Development Roadmap](docs/ROADMAP.md)
- [Playable Prototype Notes](docs/PLAYABLE_PROTOTYPE.md)

## Current design boundaries

- Oyo is the first deeply developed showcase campaign, not the limit of the game's geographic or historical scope.
- Historical uncertainty must be visible. The game must not invent certainty, dates, borders, rulers, or settlements to make the map look complete.
- Generated events and alternate outcomes must never be presented as documented historical facts.
- Conflict is strategic and abstract. It is not a tactical combat simulator.
- AI may propose decisions and write narrative, but deterministic game systems validate and apply state changes.

## Development status

The repository now includes the first Flutter application scaffold and a small playable text-driven sandbox. The prototype demonstrates player decisions, autonomous world updates, character/faction relationships, resources, reports, and a chronicle. It is not yet a complete game, does not yet include persistence or the historical atlas, and its opening scenario is explicitly fictional.

## Contributing to the project

When adding historical content, include sources, date ranges, confidence levels, and notes about scholarly disagreement. When adding simulation systems, document their inputs, outputs, update frequency, and tests. Keep historical source data separate from mutable campaign state.
