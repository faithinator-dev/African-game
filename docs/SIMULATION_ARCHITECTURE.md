# Simulation & Technical Architecture
## African Empires

**Status:** Proposed architecture  
**Version:** 0.1

---

## 1. Architecture goals

The architecture must support a large historical world without requiring every settlement or character to run a heavyweight model every frame. It must be testable, deterministic where practical, offline-first, historically data-driven, and independent of the Flutter presentation layer.

### Core principles

- Separate immutable historical source data from mutable campaign state.
- Separate simulation rules from UI and rendering.
- Use hierarchical simulation: detailed local state, aggregated regional state, and continental summaries.
- Use scheduled and event-driven updates rather than per-frame simulation.
- Treat AI as a decision proposer; the simulation engine owns validation and state mutation.
- Keep the core game playable offline.

## 2. High-level modules

### Flutter application
Responsible for navigation, map interaction, panels, reports, accessibility, and player input. It does not own game rules.

### Historical content layer
Versioned records for polities, settlements, rulers, institutions, events, routes, cultures, and historical geography. Records carry time ranges, provenance, and confidence.

### Campaign state layer
Mutable state for the active playthrough: current date, actors, resources, relationships, settlement conditions, events, decisions, and player character.

### World simulation engine
Coordinates time progression and invokes domain systems.

### Domain engines
- Political and institutional engine
- Character and relationship engine
- Settlement and population engine
- Economic and trade engine
- Diplomatic engine
- Strategic conflict and security engine
- Event and chronicle engine
- Independent World Intelligence System (IWIS)

### Persistence layer
SQLite-backed saves, content version tracking, migrations, autosave, and manual save slots.

### Optional online services
Supabase or another backend may support account identity, cloud backup, or content updates. No online service may be required to advance or load a local campaign.

## 3. Proposed Flutter project layout

```text
african_empires/
  lib/
    app/
    core/
      database/
      map/
      persistence/
      simulation/
      time/
      utilities/
    features/
      world_map/
      campaigns/
      characters/
      government/
      settlements/
      population/
      economy/
      diplomacy/
      security/
      culture/
      events/
      chronicle/
      intelligence/
    simulation/
      world_engine/
      political_engine/
      character_engine/
      settlement_engine/
      population_engine/
      economic_engine/
      diplomatic_engine/
      conflict_engine/
      event_engine/
      iwis/
    main.dart
  assets/
    maps/
    historical_data/
    illustrations/
    typography/
    audio/
  research/
    civilizations/
    settlements/
    rulers/
    institutions/
    historical_events/
    source_registry/
  test/
    unit/
    integration/
    fixtures/
  documentation/
```

The exact folder structure can change as implementation is tested. The separation of concerns must remain.

## 4. Historical data versus campaign state

Historical records describe what is known about a place, institution, polity, person, or event during a time range. They should be treated as source content and not silently mutated by gameplay.

Campaign state describes what is currently true in one playthrough. A historical polity may begin with a documented ruler and known institutions, then acquire a generated ruler or changed political relationship after the campaign diverges.

A campaign should retain:
- Historical scenario identifier and content version
- Current simulation date
- Player character and role
- Polity and settlement states
- Character and institution states
- Relationships and agreements
- Population and economic state
- Active and resolved events
- Decision history and chronicle
- Random seed and simulation version

## 5. World clock and update scheduling

The clock owns the current date, pause state, speed, and scheduled actions. Player actions declare their duration or schedule follow-up events.

Suggested update categories:
- Immediate: player decision validation, event consequences, urgent succession.
- Daily/weekly: local stock changes, short-term tasks, travel progress where modelled.
- Monthly/seasonal: production, food availability, population changes, local administration, recurring costs.
- Annual: long-term demographic trends, institutional review, strategic agendas, and historical summaries.
- Event-driven: leadership death, agreement expiry, crisis, succession, migration surge, or other major state change.

These are starting design frequencies. Actual cadence must be profiled and balanced.

## 6. Independent World Intelligence System (IWIS)

IWIS is a hierarchical, bounded decision system. It does not require a large language model for every actor.

### Actor model

Each autonomous actor should have:
- Stable identifier and actor type
- Responsibilities and authority
- Current state and available resources
- Goals and priorities
- Relationships and institutional affiliations
- Knowledge/information boundary
- Decision cadence and urgency
- Feasible action set
- Decision history

### Decision pipeline

```text
World State
   |
   v
Actor Observation (limited information)
   |
   v
Needs, Threats, Opportunities
   |
   v
Candidate Action Generation
   |
   v
Utility / Priority Evaluation
   |
   v
Rule and Capability Validation
   |
   v
Simulation Command
   |
   v
State Transition + Chronicle Record
```

The AI layer must not write directly into campaign tables. It returns a structured proposal. The relevant domain engine checks authority, costs, time, resources, preconditions, and historical/institutional constraints before applying it.

### Decision techniques

- Rule-based logic for routine responsibilities and hard constraints.
- Utility scoring for choosing between feasible priorities.
- Relationship logic for trust, grievances, alliances, and personal interests.
- Optional narrative generation for reports or dialogue, grounded in already-resolved state.

### Hierarchical scheduling

Not every village needs a complex character simulation. Use levels:
- High detail for player-adjacent and strategically important actors.
- Medium detail for active regional actors.
- Aggregated models for distant or low-impact actors.
- Promote an actor to higher detail when it becomes relevant; preserve continuity of its state.

### Fairness and information limits

NPCs use the same rules, costs, and constraints as the player. They only use information available to them. They cannot know secret player actions unless information reaches them through a valid in-world mechanism.

### Reproducibility

Use seeded randomness for stochastic choices. Store seed/state and test important decisions with fixed fixtures. Narrative wording must not alter simulation outcomes.

## 7. Domain engine responsibilities

### Political engine
Models offices, institutions, authority, legitimacy, local autonomy, political processes, and succession. It must be configurable per polity and period rather than assuming one universal government model.

### Character engine
Models life course, personality, duties, skills, reputation, relationships, appointments, and succession eligibility where relevant.

### Settlement and population engines
Model settlement state, estimated population, food security, migration, local activity, and demographic trends. Avoid unsupported numerical precision.

### Economic engine
Models production, storage, markets, taxation, public expenditure, trade, and resource flows. Economic rules should be configurable by ecology, technology, and period.

### Diplomatic engine
Models relations, agreements, representatives, negotiations, trade ties, disputes, and changes in leadership or policy.

### Strategic conflict engine
Models readiness, resources, logistics at an abstract level, leadership, security, political effects, and recovery. It does not simulate actionable real-world tactics.

### Event and chronicle engine
Creates events from validated historical records or simulation triggers. Records decisions, causes, effects, and provenance.

## 8. Map and geospatial architecture

The map renderer consumes geographic features and time-filtered political/settlement overlays. It must not own historical truth.

Potential implementation:
- MapLibre Native for interactive map rendering, subject to a prototype.
- GeoJSON for initial features and authoring.
- Vector tiles for larger data volumes.
- PostGIS for spatial queries and research workflows.
- Offline regional map/content packages for campaign use.

Historical boundaries should be time-bounded and carry confidence and source references. Where borders are uncertain, use appropriate visual treatment rather than a false precise line.

## 9. Data and persistence

SQLite is the proposed local persistence layer. Historical content can be packaged in versioned JSON and imported into local indexed tables or queried through a content repository.

Key requirements:
- Atomic campaign saves
- Autosave and manual slots
- Save schema version
- Historical content version
- Simulation version
- Migration strategy
- Integrity checks and recovery behaviour
- No dependency on network connectivity

## 10. Example domain records

### Historical settlement record

```json
{
  "id": "settlement_example",
  "names": [{"name": "Example", "language": null, "valid_from": null, "valid_until": null}],
  "coordinates": {"latitude": null, "longitude": null, "precision": "unknown"},
  "settlement_type": "town",
  "valid_from": null,
  "valid_until": null,
  "political_affiliations": [],
  "confidence": "unknown",
  "source_ids": [],
  "research_notes": []
}
```

### Autonomous actor decision proposal

```json
{
  "actor_id": "polity_example",
  "observed_at": "campaign-date",
  "decision_type": "diplomatic",
  "action_id": "propose_trade_agreement",
  "target_id": "polity_neighbour",
  "reason_codes": ["shared_trade_interest", "border_stability"],
  "estimated_costs": {},
  "requires_validation": true
}
```

These are illustrative shapes, not final schemas. Use typed models, schema validation, and explicit migrations in implementation.

## 11. Testing strategy

- Unit-test each domain engine independently.
- Test historical time filtering and source/confidence handling.
- Test that NPCs cannot spend unavailable resources or exceed authority.
- Test that information boundaries are respected.
- Test that identical seeds and inputs produce reproducible outcomes where expected.
- Test long simulation runs for performance and state consistency.
- Test save/load and migrations across versions.
- Test map overlays at all zoom levels and on target Android devices.

## 12. Initial technical proof

Before building the full simulation, prove:
1. Africa map renders smoothly on a target Android device.
2. User can pan/zoom and select time-filtered settlement markers.
3. Historical content can be loaded offline.
4. A small campaign state can be saved and restored.
5. A simple autonomous polity can make a validated decision without player input.
6. The chronicle can explain what changed and why.

This vertical slice validates the highest-risk architecture choices before broad implementation.
