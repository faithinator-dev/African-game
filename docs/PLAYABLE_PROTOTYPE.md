# Playable Prototype — Vertical Slice 0.1

## Status
The repository now contains the first Flutter implementation scaffold and a playable text-driven sandbox prototype.

## Implemented
- Dark, text-first mobile interface.
- Fictional opening scenario clearly labelled as fictional.
- Player role, date, food, wealth, influence and legitimacy.
- Player actions for commerce, provincial affairs, diplomacy, council briefing, market support, petition and observation.
- Autonomous world updates for merchants, provincial representatives and settlements.
- Character/faction trust and influence.
- World reports and a chronological event log.
- Restartable in-memory campaign.
- Basic unit tests for initial state, player action and resource spending.

## Current limitations
- No persistent save/load yet; restart clears the prototype state.
- No map or researched historical dataset yet.
- The simulation is intentionally small and deterministic for repeatable tests.
- The sample polity, people, settlement and calendar are fictional, not historical claims.
- Diplomacy is currently represented as opening discussions, not a full treaty negotiation system.
- No army/conflict model yet.

## Run locally
1. Install Flutter stable and Android Studio or Android SDK tooling.
2. From the repository root, run: flutter create . --platforms=android
3. Run: flutter pub get
4. Run: flutter test
5. Run: flutter run

The Flutter create command supplies the generated Android platform project files while preserving the Dart application and package configuration.

## Next milestones
1. Persist campaigns using SQLite and add save migration/versioning.
2. Add character creation and background-specific starting conditions.
3. Implement negotiation offers, agreements, obligations and relationship memory.
4. Expand IWIS with utility-scored independent decisions and faction agendas.
5. Add a time-aware regional map and historically sourced scenario content.
6. Add abstract army readiness, expenditure, leadership and conflict consequences.
