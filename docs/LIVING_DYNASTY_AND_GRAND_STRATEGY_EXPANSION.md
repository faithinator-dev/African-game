# Living Dynasty and Grand Strategy Expansion

**Project:** African Empires — A Living Historical World  
**Status:** Design specification; implementation is staged and not yet complete  
**Design reference:** Genre-level ideas from medieval grand-strategy and narrative RPG games  
**Rule:** Build an original African Empires experience. Do not copy another game's name, marketing text, artwork, characters or proprietary content.

## 10. Living dynasty, ruler-life RPG and grand-strategy expansion

The design now adopts a broader grand-strategy + narrative roleplaying direction. The reference is a genre pattern, not a template to copy: African Empires keeps its own world, historical research standard, cultures, characters, institutions and campaign identity.

### The four connected play loops

1. **Realm strategy:** explore the atlas, develop holdings, manage food and treasury, negotiate, administer territories and pursue campaign objectives.
2. **Dynasty and household:** form family relationships, record spouses and children as individual characters, arrange historically plausible marriages where the campaign context supports them, educate heirs, manage succession and build a multi-generation legacy.
3. **Court and personal story:** hold audiences, appoint trusted people, respond to petitions, attend tournaments and ceremonies, resolve rivalries, and make choices in branching narrative events.
4. **World simulation:** independent courts pursue their own interests, trade networks change, diplomatic offers arrive, political relationships evolve, and the wider map continues while the player governs.

### Dynasty system — required behaviour

The current code has basic marriage counters, a pregnancy flag and a child count. These are placeholders, not a complete family system. The full system must replace counters with persistent character records and relationships.

- Each family member is an inspectable person with a name, portrait identity, culture, age, traits, skills, relationships and life status.
- Marriage is a negotiated social and political relationship, not an instant button. The game must check the campaign's cultural and historical context and explain the consequences.
- Children become individual characters. Birth, upbringing, education, coming of age and succession are separate state transitions.
- Heirs can develop different abilities and relationships through education, mentorship and life events.
- Succession considers legitimacy, law, family relationships, court support and political pressure. It must not assume one universal inheritance rule across all societies.
- Dynasty perks may be inherited as a restrained progression layer, but should not replace the character's own abilities or cultural institutions.
- Family state, relationship changes, succession order and event choices must survive save/load and schema migration.

### Narrative event system

Build a data-driven event engine rather than hard-coding every story into screen widgets.

- Events have an ID, title, narrative, category, eligible campaign/context, trigger conditions, choices, costs, effects, cooldown and provenance label.
- Choices can change treasury, food, stability, support, relationships, court influence, knowledge, character traits or future event eligibility.
- Event chains remember earlier decisions. A choice made years earlier can return as a consequence.
- Procedural variation may change fictional characters and situations, but must never fabricate historical facts or present generated events as documented history.
- Historical events and fictional campaign events must be visually distinguished.
- Initial event families: royal audience, petition from a town, merchant dispute, guild request, court appointment, succession concern, tournament, scholarly invitation, expedition proposal, harvest pressure and diplomatic arrival.
- No event should be a meaningless pop-up: every choice needs a visible consequence or a clear reason why it changes future possibilities.

### Economy, trade and development

- Trade routes connect named market centres and independent realms; routes have access, risk, capacity, tariffs, demand and disruption.
- Merchants, guilds and craft institutions create production and service capacity appropriate to each campaign.
- Royal finances distinguish recurring income, one-time costs, maintenance, tribute, gifts, commissions and expedition costs.
- Construction and development projects have a clear cost, duration, effect and maintenance burden; no arbitrary real-world waiting timer or energy gate.
- Trade and production must be campaign-specific. Do not copy one European feudal economy across Oyo, Benin, Songhai, Kongo, Ethiopia, India or other regions.

### Laws, knowledge and expeditions

- Law changes require a proposal, eligible authority, consultation or approval process, effective date and recorded outcome.
- Research is organised into campaign-appropriate knowledge traditions and practical developments. Avoid assuming one universal technology tree.
- Expeditions are strategic projects with preparation costs, selected participants, objectives, risk bands and narrative outcomes. Resolve them abstractly; do not add operational real-world violence instructions.
- Education can develop a character's administrative, diplomatic, scholarly, commercial or leadership skills.

### Campaign and progression model

- Keep Oyo 1500 and Benin 1500 as distinct researched starts. New campaigns such as Songhai, Kongo and Ethiopia must pass historical readiness review before being playable.
- Scenarios may cover different dates and political contexts, but each needs sourced starting conditions, uncertainty notes, objectives and endings.
- Long campaigns should support multiple generations, while shorter scenarios remain replayable.
- Local offline play is a core product principle. Do not add forced energy systems, artificial wait timers, intrusive ads or pay-to-win progression.
- Cross-device/cloud saves, online events and leaderboards are optional later services; the core campaign must remain playable offline and must not depend on them.
- Historical artefacts and collectible rewards, if introduced, must be earned through play and must not distort historical presentation.

### Current implementation versus target

Already present in some form: world atlas, Oyo and Benin campaign foundations, independent AI courts, basic diplomacy, strategic war/peace, character profiles, court relationships, tournaments and event/news records, technology levels, marriage count, pregnancy flag, child count, save/load.

Phase 11.1 now introduces persistent individual family-member records, parent/spouse references, a player-ruler dynasty founder record, Palace register display and backward-compatible save/load. Still required before calling these systems complete: marriage proposals and relationship compatibility; heir education and coming-of-age; succession and regency resolution; data-driven branching event chains; trade-route simulation; production and tariff model; law proposal/approval flow; expedition resolution; multi-generation campaign playtests; complete save migration and regression tests.

### Implementation order

1. **Dynasty foundation:** persistent spouse, children and heir records; family tree view; save/load tests.
2. **Marriage and household:** proposals, acceptance/decline, alliance and relationship consequences; no forced historical claims.
3. **Heir education and succession:** education choices, age transitions, legitimacy, succession rules and regency.
4. **Narrative event engine:** reusable triggers, conditions, choices, effects, cooldowns and event provenance.
5. **Trade routes and royal finances:** route-level trade, production, tariffs, maintenance and shortages.
6. **Law, research and expeditions:** proposals, institutions, learning and abstract expedition outcomes.
7. **Scenario and replay layer:** more researched campaigns, multi-generation objectives and balance.
8. **Offline and release validation:** save recovery, low-memory performance, accessibility and full device testing.

The game remains a historical world simulation first. A feature is not complete merely because a button or screen exists; it must have rules, consequences, persistence, tests and campaign-specific historical framing.
