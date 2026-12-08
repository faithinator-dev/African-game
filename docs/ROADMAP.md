# Development Roadmap
## African Empires

**Status:** Proposed roadmap  
**Version:** 0.1

This roadmap prioritises proving the map, historical data pipeline, offline campaign state, and independent simulation before expanding into the full continent-wide game.

---

## Phase 0 — Pre-production and validation

**Goals**
- Approve the core game design and technical boundaries.
- Establish historical research standards.
- Choose an initial target device profile.
- Prototype map rendering options.
- Define the first Oyo campaign period only after research review.

**Deliverables**
- Game Design Document
- Simulation & Technical Architecture
- Historical Data & Research Standard
- Map-renderer technical decision record
- Vertical-slice acceptance criteria

**Exit criteria:** the team can explain the first playable slice, its data requirements, and the highest technical risks.

## Phase 1 — Historical atlas foundation

**Goals**
- Create the Flutter application shell.
- Render an Africa-wide geographic base map.
- Support pan, zoom, and selection.
- Load offline geographic and historical content.
- Add time-aware settlement and polity overlays.

**Deliverables**
- Map-first Android shell
- Continental and regional zoom levels
- Basic layer controls
- Settlement selection panel
- Initial versioned content bundle

**Exit criteria:** a player can explore the map offline and inspect researched locations without starting a full simulation.

## Phase 2 — Historical world data foundation

**Goals**
- Implement source registry and confidence metadata.
- Add time-bounded polity, settlement, institution, ruler, and event records.
- Support historical names and uncertain geography.
- Build content validation tools.

**Deliverables**
- Versioned historical schemas
- Initial regional dataset
- Data validation tests
- Research provenance workflow

**Exit criteria:** records can be loaded, filtered by date, traced to sources, and displayed with uncertainty intact.

## Phase 3 — Campaign and character foundation

**Goals**
- Create campaign start selection.
- Load a historical snapshot into mutable campaign state.
- Add player character, origin, role, and basic relationships.
- Implement time progression and save/load.

**Deliverables**
- Historical campaign start
- Initial young-adult origin-based story flow
- Campaign clock and speed controls
- Local SQLite save system
- Chronicle event log

**Exit criteria:** a player can start, advance, save, close, and resume a small offline campaign.

## Phase 4 — Historical Time and Political Geography

**Goals**
- Add a reusable historical timeline and explicit snapshot coverage.
- Version territory geometry by polity and historical validity.
- Connect political geography, ruler tenures and settlements to selected dates.
- Expand map navigation to a world-scale canvas without overstating data coverage.

**Deliverables**
- Year scrubber and unsupported-snapshot state
- Date-bounded historical geometry records
- Global pan/zoom map navigation
- 1500 AD African starter snapshot with confidence and provenance
- Validation tests for date coverage and geometry validity

**Exit criteria:** the map never silently reuses a historical snapshot for an unsupported year, and every displayed territory geometry has an explicit validity interval and uncertainty note.

## Phase 5 — Interactive World, Society and Diplomacy

**Goals**
- Make the global map the primary home screen, with selectable 1500-era starting polities and clearly labelled approximate map locations.
- Add character attributes, political relationships, intrigue and detection foundations.
- Add role-aware management areas for government, economy, technology, law, family, diplomacy, war and news.
- Add family, marriage/pregnancy event foundations, succession and throne-stability concepts.
- Add trade and military agreement limits, a 1/3/5× world clock and four-year law-review scheduling.
- Implement autonomous non-player polity and settlement decisions in subsequent increments.

**Deliverables**
- Map-first world navigation and starting-polity selection
- Character attribute and relationship foundation
- Family, succession, intrigue and political intelligence foundations
- War, diplomacy, management-card and news sections
- Simulation clock, law-review scheduler and agreement limits
- Decision explanations in the chronicle

**Exit criteria:** at least two non-player actors can make independent, valid decisions with persistent consequences while the player does something else.

## Phase 6 — Oyo showcase campaign

**Goals**
- Research and implement one selected Oyo period deeply.
- Model period-appropriate institutions and political relationships.
- Add relevant settlements, characters, events, and regional neighbours.
- Validate historical claims and uncertainty.

**Deliverables**
- Oyo campaign scenario
- Period-specific political model
- Local and regional map data
- Historical and generated event distinction
- Campaign test scenarios

**Exit criteria:** the Oyo scenario demonstrates the game's distinctive institutional and living-world systems without pretending to represent every period of Oyo history.

## Phase 7 — Global historical expansion

**Goals**
- Expand beyond Africa with researched polities, rulers, settlements and territories.
- Add region-specific political and social models.
- Add cross-regional trade and diplomacy.
- Improve hierarchical simulation and performance.

**Deliverables**
- Researched regional datasets across Europe, Asia, the Americas and Oceania
- Trade-network simulation
- Regional intelligence summaries
- Expanded polity and institution templates

**Exit criteria:** the world map supports multiple distinct societies without forcing them into one government or economy template.

## Phase 8 — Advanced systems and narrative

**Goals**
- Expand culture, religion, knowledge, migration, succession, and long-term social change.
- Improve character-driven stories and event generation.
- Add abstract strategic conflict and recovery.
- Improve campaign-end chronicle.

**Deliverables**
- Advanced social and cultural systems
- Strategic conflict model
- Context-grounded dialogue and reports
- Campaign history generation

**Exit criteria:** major systems interact coherently and narrative presentation remains faithful to simulation state.

## Phase 9 — Optimisation and release preparation

**Goals**
- Profile on target Android devices.
- Optimise map rendering and simulation cadence.
- Validate long saves and migrations.
- Test offline reliability, accessibility, and usability.
- Complete historical and cultural review.

**Deliverables**
- Performance and memory budgets
- Save migration tests
- Release candidate
- Content and attribution audit
- Android distribution package

**Exit criteria:** stable offline campaigns, reliable saves, acceptable performance, and reviewed launch content.

---

## First vertical slice: definition

The first vertical slice should be deliberately small but prove the whole concept:

1. World-scale map canvas with pan/zoom and a small, sourced 1500 AD African starter layer.
2. One selected historical start scenario.
3. Player character and a small set of historically grounded institutions.
4. A few meaningful text decisions.
5. Basic settlement economy and population indicators.
6. At least two autonomous non-player actors.
7. Diplomacy or local political interaction between those actors.
8. Time progression, chronicle, and offline save/load.
9. Clear distinction between historical records and generated campaign outcomes.

The first slice is not a full global simulation. It is an architectural proof that can be expanded safely.

## Quality gates

Every phase must pass:
- Historical data validation
- Unit tests for simulation rules
- Save/load and migration tests where applicable
- Offline behaviour tests
- Android performance checks
- UI usability checks on a phone-sized display

Do not add large amounts of content before the underlying time, data, and simulation rules are stable.
