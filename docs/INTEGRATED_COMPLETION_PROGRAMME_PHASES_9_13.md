# Integrated Completion Programme — Phases 9–13

This programme treats the remaining work as one connected game-development effort while preserving dependency order and verification gates.

## Phase 9 — Independent AI rulers and a living political world

Initial implementation:
- Atlas polities are represented by independent AI realm records.
- Each AI realm has its own treasury, food reserves, stability, military readiness, ambition, grievance, trade links and policy history.
- Every in-game month each court chooses a policy: invest, negotiate, consolidate or recover.
- Food pressure and grievances affect stability; treasury and military readiness evolve independently.
- AI state is included in the versioned campaign snapshot and restored on load.
- The Army overview exposes the independent courts and their current policy summaries.

Independent court diplomacy now includes persistent bilateral trust and grievance, player delegations, one-year trade treaties, six-month non-aggression pacts, treaty expiry, and save/load restoration. Stable AI courts can independently initiate time-limited trade or non-aggression proposals when relations are strong; the player can accept or decline, with outcomes recorded in the chronicle and preserved in saves. AI courts also respond gradually to the player's stability and unresolved grievance. The diplomacy screen exposes these standings, incoming proposals and response controls. Every 90 days, foreign courts also assess the player's realm: prolonged instability or very low public support weakens trust and raises grievance, while sustained stability and strong support gradually rebuild confidence. Assessment timing is saved, and major shifts are recorded in the chronicle.

Independent courts now also maintain a bilateral relationship graph with every other simulated realm. Each pair has separate trust, grievance, trade and non-aggression records. At regular intervals, stable courts can independently establish trade accords or non-aggression pacts; strained pairs can develop rivalries. These foreign-to-foreign relationships are saved and restored, and the Diplomacy screen surfaces active agreements and rivalries. This is deterministic simulation logic, not a claim that the named historical polities signed these exact treaties in 1500.

Autonomous foreign wars now build on that relationship graph. Ambitious courts with weak relations accumulate political friction over time, while instability and existing grievances can accelerate the deterioration. When trust and grievance cross conflict thresholds, both courts have sufficient ambition, stability and treasury, and no active non-aggression pact blocks escalation, one AI court can generate a political dispute and declare war on another without player input. Wars advance in 30-day campaign phases using relative military readiness, supply, morale, public support and exhaustion. The courts independently negotiate peace as exhaustion rises; settlements can include reparations or status quo terms, improve or worsen their bilateral relationship, and establish a three-year truce. War records, phase state, settlements and truce dates are saved and restored. The Diplomacy screen shows active and concluded foreign wars. These disputes and outcomes are alternate-history simulation events, not documented claims or wars between the named polities in 1500. The AI war model does not yet simulate multi-front theatres, coalitions, occupation or territorial transfers.

Important boundary: generated AI court labels are simulation actors, not claims about the names or biographies of undocumented historical rulers. The political simulation is deterministic and remains a foundation for deeper strategic AI, not a finished geopolitical simulation.

## Phase 10 — More playable historical campaigns

Candidate campaigns should be added only when each has:
- A dated and sourced political snapshot.
- Verified ruler/succession context or an explicit uncertainty note.
- A researched capital and settlement set.
- Institutions and political rules appropriate to the place and period.
- Campaign-specific objectives, resources, crises and victory/defeat conditions.
- Playtests and historical-data validation.

Initial research candidates: Benin, Songhai, Kongo and Ethiopia. They are not declared playable merely because they appear in the atlas. Oyo remains the first complete campaign until each candidate passes the campaign-readiness checklist.

## Phase 11 — Expanded life paths

The character system should grow into distinct playable rule sets, not just different labels. Candidate paths:
- Ruler: direct court and realm governance.
- Noble or provincial governor: delegated authority, local revenue, court influence and obligations.
- Military commander: command reputation, appointments, army readiness and political loyalty.
- Merchant: trade networks, contracts, wealth and access to court.
- Scholar or court official: knowledge, administration, legitimacy and institutional influence.

Each path needs a separate progression loop, meaningful failure conditions, access restrictions and a path-specific campaign ending. A path remains unavailable until its rules and tutorial are implemented.

## Phase 12 — Deeper diplomacy, economy and political simulation

Planned connected systems:
- Relationship memory and diplomatic actions with independent courts.
- Trade routes, tariffs, market access, shortages and price pressure.
- Alliances, guarantees, tribute and negotiated settlements.
- Succession, regency, legitimacy and factional politics.
- Autonomous claims and conflict decisions for AI realms.
- Territorial administration, local support and post-conflict recovery.
- Clear event provenance separating historical context from alternate-history simulation.

Diplomacy and war decisions must be grounded in game state, have visible costs, and produce chronicle entries.

## Phase 13 — Integration and production readiness

Release gate:
- Save schema migrations, corruption recovery and multi-slot regression tests.
- Performance profiling with all supported AI realms active.
- Offline/poor-network behaviour for map and media assets.
- Accessibility, responsive layouts and readable UI.
- Tutorial, campaign selection, settings and help.
- Balance passes across campaign starts and life paths.
- Full test coverage for win/loss conditions, save/load, AI decisions and diplomatic outcomes.
- Historical-data review and clear labels for uncertain evidence.
- Device playtesting, crash checks and release build validation.

## Definition of core feature-complete

The game is not core feature-complete until the player can:
1. Start and finish more than one researched campaign.
2. Play multiple distinct life paths with different progression.
3. Interact with independent AI realms that pursue their own interests.
4. Conduct diplomacy and war with meaningful negotiated outcomes.
5. Save, close, reopen and continue without losing simulation state.
6. Reach meaningful victory and defeat outcomes and replay with different choices.

The current commit implements the first independent-realm simulation foundation. Phases 10–13 remain active work and are not represented as completed.


## Phase 10 — Benin playable campaign foundation (implementation in progress)

The first Benin campaign slice is now implemented separately from Oyo:
- Campaign ruler: Oba Ozolua, the documented ruler associated with the 1500 snapshot. The campaign profile visibly preserves the disputed end-date chronologies (c.1504 and c.1516); it does not force a succession event on a falsely precise date.
- A Benin City royal/civic core and a market-quarter simulation district replace the Oyo territory seed. The market quarter is an administrative gameplay abstraction, not a claim about a surveyed historical district or boundary.
- The initial court contains Ozolua and three procedural Edo-named court/civic roles. The latter are explicitly labelled generated simulation characters, not documented historical people.
- The campaign models Oba-centred kingship and specialist guild traditions as institutions. A player decision can formalise a simulated court/guild compact; this is an alternate-history mechanic, not a claim that a specific 1500 reform is documented.
- Craft production is represented through palace-sponsored commissions. The game does not claim to reproduce undocumented workshop techniques or exact guild rosters.
- A royal market charter, recurring market/guild income, treasury management and a foreign-court trade treaty form the commercial progression loop.
- A court-confidence hearing creates a political choice with relationship and stability consequences.
- Benin has eight objectives and a four-year deadline: resolve the court question, establish the guild compact, complete two craft commissions, secure external trade, establish a market charter, maintain public support, preserve stability and build the royal treasury.
- Benin campaign state is saved and restored independently; Oyo retains its existing three-year stewardship objectives and crisis sequence.

Historical anchors used for this campaign slice: the Art Institute of Chicago's Benin research resource; Cambridge Museum of Archaeology and Anthropology's Kingdom of Benin resource; and the 2021 *Historical Journal* article on African adoption of the Portuguese crusade. These sources support the broad court, trade and chronology context, but do not document the invented court dilemma, player objectives, fictional NPCs, exact district subdivisions or game-economy values. Those are clearly presented as simulation design.


Benin trade progression now uses the independent-realm diplomacy system: the player can spend 30 coin to conclude a one-year bilateral treaty with the Portuguese monarchy if relations and treaty capacity permit. The objective records that the treaty was secured even after its term expires. This is explicitly an alternate-history campaign outcome, not a claim that this exact treaty was signed in 1500.


## New design direction — dynasty and ruler-life RPG expansion

The project now adopts a connected grand-strategy + narrative RPG direction: realm management, dynasty/family life, court storytelling and a living independent world should reinforce one another. See [Living Dynasty and Grand Strategy Expansion](LIVING_DYNASTY_AND_GRAND_STRATEGY_EXPANSION.md) for the full system requirements and staged implementation order.

This is a design target, not a claim that all features are already implemented. Existing marriage/pregnancy/children fields are currently lightweight placeholders; the next substantial implementation should replace them with persistent individual family characters, heir education and succession logic. The event engine, trade routes, laws and expeditions must then build on that persistent simulation state.
