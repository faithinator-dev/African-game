# African Empires — A Living Historical World

> An Android-first historical strategy game built around a world atlas, researched starting contexts and a living political simulation.

**Project status:** Playable Oyo campaign + campaign persistence + strategic war/peace + first independent-realm AI simulation  
**Technology:** Flutter + Dart  
**Starting historical reference:** 1500 AD  
**First playable scenario:** Oyo stewardship campaign, with alternate-history player decisions

## Play the first campaign

1. Launch the app into the world atlas.
2. Explore the map and inspect the historical polity markers.
3. Select **Oyo polity** and choose **Start Oyo 1500 Campaign**. Other map markers are atlas-only until their campaign rules and research are ready.
4. Create your character. Your social background and ambition change your starting resources and realm conditions.
5. Enter the campaign. Time starts paused so you can review the objectives and decide what to do.
6. Use the campaign decisions to develop the realm, manage food and treasury, settle court and provincial disputes, and secure regional trade.
7. Complete all seven objectives before the three-year deadline to win. Severe instability or prolonged food shortages can cause defeat.

### Campaign objectives

- Raise average public support to 70%.
- Raise realm stability to 75.
- Hold at least 250 coin.
- Complete two development projects.
- Secure a regional trade agreement.
- Resolve the provincial authority crisis.
- Settle the outstanding court claim.

Strategic decisions consume in-game time. The simulation can be paused, run at 1×, 3× or 5×, or advanced manually by 30 days. Food reserves, monthly income, public support, stability, court loyalty and autonomous political pressures affect the campaign.

## What is playable now

- A complete first Oyo stewardship challenge with objectives, player decisions, costs, time passage, autonomous court pressure, a provincial crisis, and explicit victory/defeat states.
- Character creation with background and ambition effects.
- Treasury, monthly income, food reserves, public support, stability and knowledge.
- Granary, market charter, road improvement, council assembly, trade accord, food import and public festival decisions.
- A negotiated choice when the provincial authority crisis appears.
- A throne-claim event with player recognition/rejection decisions.
- Campaign chronicle and historical person/dynasty reference profiles.
- Global atlas exploration with selectable historical polity locators.
- Independent neighbouring political courts with autonomous monthly economic, stability, military-investment and recovery decisions; their state persists in campaign saves.
- A pauseable simulation clock and manual time advance.

## Remaining completion programme

Phases 9–13 are being developed as one integrated programme. The first independent-realm simulation foundation is implemented; additional researched campaigns, distinct life paths, deeper diplomacy/economy and production-readiness work remain in progress. See [Integrated Completion Programme](docs/INTEGRATED_COMPLETION_PROGRAMME_PHASES_9_13.md).

## Historical atlas and research

The map includes selected 1500-era polities across Africa and other world regions. A marker is a locator, not a claim that precise historical borders have been completed.

- [Historical Atlas — Africa, 1500 AD](docs/HISTORICAL_ATLAS_1500.md)
- [Historical Data & Research Standard](docs/HISTORICAL_DATA_STANDARD.md)
- [Oyo Historical Showcase](docs/PHASE_6_OYO_HISTORICAL_SHOWCASE.md)
- [Regional History](docs/PHASE_6_2_REGIONAL_HISTORY.md)
- [Historical People, Dynasties & Profiles](docs/PHASE_6_3_DYNASTIES_AND_PERSON_PROFILES.md)
- [Game Design Document](docs/GAME_DESIGN_DOCUMENT.md)
- [Simulation Architecture](docs/SIMULATION_ARCHITECTURE.md)
- [Oyo Campaign Playtest Guide](docs/OYO_CAMPAIGN_PLAYTEST.md)

## Important limitations

- **Oyo is the only playable historical campaign in this vertical slice.** Other polities are currently available for atlas inspection, not as fully simulated campaigns.
- The Oyo campaign uses a researched 1500-era reference setting, but player actions create an alternate-history simulation. Generated outcomes are not presented as documented events.
- Persistent save/load and campaign restoration are not implemented yet.
- The map uses online OpenStreetMap tiles; a fully offline map package is not yet included.
- Historical territory boundaries remain incomplete and must not be inferred from marker positions.
- Large-scale AI diplomacy, complete population simulation, and strategic campaign conflict resolution are still under development.
- Historical ruler and dynasty coverage is selective. Unknown or disputed identities remain labelled rather than invented.

## Run locally

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Development principles

- Build complete playable systems before adding decorative screens.
- Give every meaningful action a cost, a consequence and a clear result.
- Keep simulation rules deterministic and independently testable.
- Do not invent historical rulers, settlements, borders or dates to fill map gaps.
- Preserve source provenance and uncertainty.
- Keep historical facts separate from generated campaign outcomes.
- Expand globally through researched regional datasets rather than copying modern national borders backward in time.


## Campaign persistence (Phase 7)

The Oyo stewardship campaign now supports local versioned saves, three manual save slots, autosave, continuing from the world atlas and loading a selected slot. Campaign restoration starts paused. Saves are stored on the device; cloud sync is not yet included. See [Phase 7 documentation](docs/PHASE_7_CAMPAIGN_PERSISTENCE.md).


## Playable campaigns

- **Oyo 1500** — stewardship, provincial authority and court-claim campaign.
- **Benin 1500** — Oba Ozolua court campaign with guild compact, palace craft commissions, city-market charter, external trade and court-confidence progression. Ozolua's succession chronology remains disputed in the historical record; campaign events do not impose a false exact date.
