# Game Design Document
## African Empires — A Living Historical World

**Document status:** Foundational design  
**Version:** 0.1  
**Target platform:** Android first  
**Genre:** Historical grand strategy / text simulation / living-world simulation

---

## 1. Product vision

African Empires is a continent-wide historical simulation in which the player enters a particular African society and historical period, takes on a socially and politically plausible role, and makes decisions while the wider world continues to evolve independently.

The game is text-led, but it is not a conventional text adventure. Its central interface is an interactive historical atlas. Selecting a place, institution, person, polity, or route opens a contextual view with records, current conditions, relationships, and available decisions.

The game should communicate the scale and diversity of African history without treating Africa as a single civilisation or assuming that every society followed the same political model.

### Design promise

- Every mapped place has a reason to be on the map.
- Every political entity exists within a researched time period.
- Every important character has responsibilities, interests, and relationships.
- Every society has institutions appropriate to its own history.
- Other actors make decisions without waiting for the player.
- Every major decision can create consequences beyond its immediate moment.
- The chronicle distinguishes documented history from simulated outcomes.

## 2. Core experience

A player begins in a selected historical campaign or sandbox start. They choose a society, time, and a role appropriate to that setting. They receive reports, meet characters, manage responsibilities, and make decisions. Meanwhile, other polities negotiate, compete, trade, reform, experience leadership changes, and respond to local pressures.

The player can focus on their own settlement or government, inspect regional developments, or zoom out to understand continental change.

## 3. Game modes

### 3.1 Historical Campaign

A campaign begins from a researched historical snapshot. The snapshot defines the date, known polities, settlements, rulers, institutions, relationships, and relevant conditions.

Documented events may be represented with source notes and confidence levels. The player can participate in the setting through a historically plausible role. Once player choices diverge from the record, the simulation should clearly identify the resulting path as an alternate development.

### 3.2 Living World Sandbox

A sandbox also begins from a researched historical baseline, but allows the simulation to develop without requiring history to follow its documented path. The world uses the same rules for player and non-player actors.

Possible start dates are scenario decisions, not proof that every listed polity existed in every year. Each scenario requires its own historical validation.

## 4. The African historical atlas

### 4.1 Geographic scope

The map covers the African continent, including:
- North Africa and the Mediterranean coast
- The Sahara and Sahel
- West Africa
- The Horn of Africa
- East Africa and the Great Lakes
- Central Africa
- Southern Africa
- Madagascar and relevant island/coastal networks

Modern national borders must not be used as if they were ancient or medieval political borders. Modern boundaries may be offered as an optional reference layer, clearly labelled.

### 4.2 Zoom hierarchy

1. **Continental:** regions, major political entities, broad trade networks, major geographic features.
2. **Regional:** political boundaries, neighbouring polities, routes, major settlements.
3. **Polity:** provinces or equivalent divisions where historically supported, settlements, local routes, rivers, and borders.
4. **Settlement:** local administration, population estimates, economic activity, notable institutions, and historical records.

Not every society will have provinces or a centralised territorial administration. The interface must adapt to the documented structure.

### 4.3 Map layers

- Political territories and affiliations
- Settlements and settlement categories
- Population estimates
- Economy and production
- Trade networks and routes
- Culture and language
- Religion and religious institutions
- Terrain, rivers, coastlines, and ecological regions
- Administration and local authority
- Diplomacy and relationships
- Historical events and chronology
- Intelligence and information known to the player

Layers must be independently switchable and composable. The player should be able to inspect why a boundary or location is shown.

### 4.4 Settlement records

Settlement categories may include capitals, royal or ceremonial centres, regional centres, commercial towns, agricultural villages, religious centres, mining or craft settlements, ports, frontier communities, and archaeological sites.

A settlement marker must distinguish a continuously inhabited settlement from an archaeological site, a modern location associated with a historical predecessor, and a reconstructed or uncertain location.

## 5. Historical scope and societies

The game must cover empires, kingdoms, sultanates, city-states, confederations, chiefdoms, councils, decentralised societies, and other historically supported forms of political organisation.

Potential content areas include the Mali and Songhai empires, Oyo, Benin, Asante, Dahomey, Hausa city-states, Kanem-Bornu, Ethiopian and Adal polities, Swahili city-states, Buganda, Bunyoro, Kongo, Luba, Lunda, Great Zimbabwe's societies, Mutapa, and many others.

This is an illustrative research list, not a claim that these entities coexisted. Every polity must have a validated time range and historical context. Smaller and less centralised societies must not be omitted simply because they are harder to represent.

## 6. Player identity and life path

The player's role depends on the selected society and period. Possible origins include a royal household, noble or influential family, merchant household, administrative family, artisan community, rural community, or scholarly/religious environment.

Possible roles include ruler, heir, provincial authority, local leader, merchant, adviser, administrator, scholar, or other period-appropriate positions. The game must not guarantee that every character can become a monarch.

Characters can age, gain or lose influence, change positions, form relationships, become incapacitated, or die. Succession and appointment rules must reflect the institutions of the selected society rather than a universal hereditary model.

### Character attributes

Use attributes as modifiers, not as substitutes for player judgement:
- Political judgement
- Diplomacy
- Administration
- Scholarship and knowledge
- Leadership
- Reputation and legitimacy
- Social influence

Important characters also have personality, interests, responsibilities, relationships, institutional affiliations, knowledge, and personal histories.

## 7. Government and institutions

Government is modelled through historically researched institutions, responsibilities, relationships, and constraints. Broad simulation patterns may include centralised monarchy, council-influenced monarchy, confederation, sultanate, city-state, decentralised authority, and other forms. These are modelling categories, not labels to impose without evidence.

Possible political variables include authority, legitimacy, institutional influence, local autonomy, administrative effectiveness, public confidence, opposition, and succession stability.

### Oyo as the first deep campaign

Oyo is the initial showcase for institution-level design. Research and represent the Alaafin, Oyomesi, Bashorun, provincial authorities, Ajele and other relevant offices, metropolitan/provincial relationships, and Ogboni in the appropriate historical contexts.

Do not assume that powers, offices, or relationships remained unchanged throughout Oyo's history. The campaign must represent period-specific evidence and scholarly disagreement.

## 8. Population and society

Population is represented through estimates and social/economic groups appropriate to the setting. Possible groups include farmers, herders, traders, craftspeople, builders, scholars, religious specialists, administrators, fishers, and others.

Settlement and polity conditions may include:
- Estimated population and confidence range
- Food availability and security
- Migration and settlement growth
- Employment and productive activity
- Wealth distribution
- Education and knowledge
- Social cohesion and public confidence
- Environmental and demographic pressures

Migration can result from opportunity, family movement, trade, political change, environmental conditions, urban growth, or insecurity. Avoid false precision where historical population data is unavailable.

## 9. Economy and trade

Economic systems must be grounded in local ecology, geography, technology, institutions, and period. Production and exchange may involve crops, livestock, timber, stone, clay, iron, copper, gold, textiles, pottery, leatherwork, salt, kola, and other locally supported goods.

Player decisions can concern agriculture, storage, markets, infrastructure, taxation, trade agreements, administration, and public works.

Trade networks are represented as data with routes, participants, goods, time ranges, political conditions, and economic significance. Relevant networks may include Trans-Saharan, Niger River, Sahelian, Red Sea, Indian Ocean, Central African, West African regional, and Southern African exchange systems.

## 10. Diplomacy and relationships

Diplomacy is not a single friendliness score. Relationships can reflect trust, competition, shared interests, trade dependence, cultural ties, past agreements, grievances, and territorial disputes.

Actions may include sending representatives, negotiating agreements, trading, requesting assistance, forming alliances, recognising authority, negotiating disputes, and ending agreements. Marriage diplomacy should appear only where historically appropriate.

Non-player polities must conduct diplomacy with one another independently.

## 11. Strategic conflict

Conflict is resolved at a strategic and institutional level, not as tactical battlefield control. Systems may represent expenditure, readiness, recruitment capacity, logistics, leadership, security, alliances, terrain at an abstract level, morale, and uncertainty.

Reports describe decisions and consequences without turning the game into a real-world tactical instruction manual. Conflict can affect population movement, economic activity, political legitimacy, diplomacy, settlement stability, and recovery.

## 12. Culture, religion, and knowledge

Culture includes language, art, architecture, clothing, political customs, ceremonies, oral traditions, material culture, and social organisation.

Religious traditions must be represented in their historical and local contexts, including African indigenous traditions, Christianity, Islam, and forms of coexistence or syncretism where supported by evidence. Religious identity must not automatically determine political loyalty.

Knowledge systems can include scholarship, manuscript production, craft knowledge, agricultural knowledge, architecture, education, and preservation.

## 13. Events, narrative, and chronicle

Event categories include political affairs, provincial matters, economy, society, diplomacy, religion, culture, environment, administration, conflict, and personal developments.

Each event should record:
- Title and date or date range
- Location and involved actors
- Background and significance
- Evidence classification
- Player choices, if applicable
- Immediate and delayed effects
- Relevant sources for historical events

### Two event classes

**Documented historical events:** sourced, with date/participant/outcome confidence recorded.

**Simulation-generated events:** derived from current world conditions and labelled as campaign events. They must never be presented as historical facts.

The chronicle records decisions, leadership changes, agreements, territorial developments, economic milestones, relationships, and turning points. At campaign end it can produce a readable account of the player's era.

## 14. Independent World Intelligence System (IWIS)

IWIS is a foundational game pillar, not an optional feature. The world must continue to act when the player is inactive or focused elsewhere.

### Actors with independent agency

- Individual rulers and influential characters
- Councils and political institutions
- Kingdoms, empires, city-states, and other polities
- Settlement and provincial authorities
- Regional networks and organisations where historically appropriate

Each actor has responsibilities, interests, priorities, available information, capabilities, and constraints. Internal institutions can disagree. New leadership can change an agenda. A settlement can respond to local conditions even when its central authority is distracted.

### AI decision layers

1. **Character layer:** personal interests, relationships, ambitions, duties, and knowledge.
2. **Institution layer:** responsibilities, influence, internal agreement, and competing priorities.
3. **Polity layer:** long-term strategic agenda and government decisions.
4. **Settlement layer:** local production, services, population pressures, and administration.
5. **Regional layer:** wider patterns and interactions between polities.

### Decision process

1. Observe the actor's current state and permitted information.
2. Identify problems and opportunities.
3. Generate feasible candidate decisions.
4. Score candidates against priorities, institutions, resources, and risk.
5. Validate the chosen decision against simulation rules.
6. Apply the state change through the simulation engine.
7. Record the decision and its consequences in the world history.

AI-controlled actors must use the same economic, political, and simulation rules as the player. They must not create resources, ignore travel/time constraints, or act on information they could not know.

The player can inspect a World Intelligence interface showing known political developments, diplomacy, leadership changes, settlement growth, trade, and instability. Information is limited by what the player's society could reasonably know. Secret deliberations are not automatically visible.

## 15. Time and simulation

The world has a date and a controllable simulation speed, including pause and faster update modes. Actions consume plausible amounts of time: an audience may take hours, correspondence or travel days, and institutional reforms months or years.

Simulation systems update on schedules or in response to events rather than every rendered frame. The simulation must remain deterministic under a saved random seed where practical, supporting reproducible tests and saves.

## 16. Interface and player experience

The map is the primary view. On Android:
- Top status area: date, player role, society, key resources, and time controls.
- Main area: pannable and zoomable map with selectable layers and locations.
- Context panel: selected place, person, institution, polity, or event.
- Draggable bottom sheet: reports, decisions, messages, and selected-object details.
- Navigation areas: World, Government, Economy, Society, Diplomacy, Security, and Chronicle.

Avoid presenting all systems as a dense desktop interface squeezed onto a phone. Prioritise the map and reveal detailed controls contextually.

## 17. Historical integrity

The game must distinguish documented, disputed, probable, reconstructed, and unknown information. It must preserve source attribution and time validity. A map that is less visually complete but honest is preferable to a detailed map full of invented facts.

Historical content should be reviewed for chronology, geography, terminology, institutional context, and cultural representation. Generated narrative must not be allowed to silently convert uncertainty into fact.

## 18. Technical direction

- Flutter and Dart for the Android client.
- A map renderer such as MapLibre Native or a purpose-built vector renderer, selected after a technical prototype.
- GeoJSON/vector data for geographic features.
- PostGIS for research and geographic authoring workflows where useful.
- SQLite for offline campaign state and local content.
- Structured JSON or another versioned format for historical records.
- Optional Supabase for account features, cloud backup, or content distribution; never a requirement for core simulation.
- GitHub for source control and documentation.

The simulation core must be independent of Flutter widgets and testable without rendering the app.

## 19. Monetisation principles

The game should be designed as an offline-capable single-player experience. Possible later models include a paid premium game, a free introductory campaign with optional paid historical expansions, or curated scenario/content packs. Avoid pay-to-win mechanics and intrusive advertising.

## 20. Product success criteria

The game is successful when a player can:
- Explore a credible Africa-wide map at multiple scales.
- Understand that societies have distinct institutions and histories.
- Start a researched campaign and make meaningful decisions.
- Observe non-player actors making independent, consequential decisions.
- Follow trade, diplomacy, population, and political change over time.
- Distinguish historical evidence from generated campaign outcomes.
- Save and continue a campaign offline.
