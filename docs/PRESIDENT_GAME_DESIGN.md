# PRESIDENT — THE REPUBLIC
## Game Design Document

**Status:** Approved new direction / pre-production  
**Platform:** Android first (Flutter + Dart)  
**Genre:** Real-time national governance simulation  
**Player role:** Sitting President  
**Setting:** Custom fictional African republic

## 1. Vision
The player leads a fictional African republic as its sitting President. The country is a living simulation: ministries implement policy, parliament debates and scrutinises government, regional administrations pursue local priorities, businesses react to conditions, citizens respond to services and economic pressure, and foreign governments pursue their interests.

The game is about governing institutions and balancing competing public needs. It is not a political persuasion product and does not model real contemporary parties or candidates.

## 2. Design pillars
1. **A living republic:** institutions and actors continue to act independently.
2. **Consequential leadership:** decisions create immediate and delayed effects with trade-offs.
3. **Readable simulation:** reports explain why indicators changed.
4. **Institutional checks:** the President operates within a constitution and legal framework.
5. **Regional diversity:** regions have different needs, capacities and opportunities.
6. **Player-controlled time:** real-time clock, pause, speed controls and deterministic simulation steps.
7. **Offline-first:** core play and local saves work without a network connection.

## 3. Fictional country
Working country name: **The Republic of Amani** (placeholder; rename during world-building). Start with six regions, one capital district, a small set of cities and rural communities, and eight ministries. Define a constitution, currency, administrative structure, national history, flag and regional identities before adding extensive content.

The fictional setting allows the game to create a coherent world without misrepresenting current real-world political actors or institutions.

## 4. Player fantasy and loop
The player begins as the sitting President at the start of a new administration.
- Receive the presidential briefing.
- Inspect the treasury, national indicators, regional reports and cabinet performance.
- Set priorities and issue a limited number of directives.
- Appoint or replace ministers, subject to constitutional rules.
- Negotiate with parliament and regional leaders.
- Observe implementation and independent actor responses.
- Review the daily news feed and longer-term reports.
- Save, pause, resume or change simulation speed.

## 5. Real-time model
The simulation clock is separate from the device clock. The engine accepts elapsed simulation time through explicit ticks; UI timers only request ticks while the simulation is running. Pausing stops simulation advancement. Speed multipliers scale simulation time. The game must never silently advance a campaign while suspended or closed in the initial release.

Recommended initial tuning: one real second represents one in-game minute at 1x. This is a tuning value, not a hard-coded assumption. The player can choose 1x, 2x and 4x. Important player decisions pause or remain pending until confirmed. Long-term systems can update on scheduled intervals (hourly, daily, weekly and monthly) rather than recalculating every frame.

## 6. Core national indicators
- Treasury and budget balance
- Economic output and growth
- Inflation / cost-of-living pressure
- Employment and livelihoods
- Public service quality
- Public trust and approval
- Institutional integrity and rule of law
- Regional development balance
- National resilience / stability

Indicators are explanatory summaries, not magic scores. Store underlying factors and provide reports explaining causes and uncertainty.

## 7. Government structure
Initial ministries:
1. Finance
2. Education
3. Health
4. Agriculture
5. Infrastructure
6. Interior and Public Administration
7. Trade and Industry
8. Foreign Affairs

Institutions: Presidency and Cabinet, Parliament, independent courts, civil service, regional governments, electoral commission and public audit office. Each institution has defined powers, constraints, processes and relationships. Do not give the President unchecked authority over every institution.

## 8. Regions and population
Start with six fictional regions and a capital district. Each region has population groups represented in aggregate, infrastructure, service access, economic strengths, public needs, local administration capacity and a confidence/approval profile. Avoid treating a region's population as a single opinion or personality.

## 9. Policy and decision systems
Policy categories include public finance, education, health, agriculture, infrastructure, trade, public administration, environment and foreign affairs. Every policy defines:
- eligibility and legal authority
- upfront and recurring costs
- implementation capacity
- affected regions and groups
- expected outcomes and uncertainty
- delayed effects and possible unintended consequences
- audit and reporting requirements

The game should present trade-offs and consequences, not one universally correct answer.

## 10. Autonomous actors
Ministers, regional governors, parliamentary blocs, civil-service departments, business associations, civic organisations and foreign governments have goals, resources, constraints, trust and current issues. Their behaviour is rule-based and explainable in the first versions. They can submit proposals, delay implementation within defined rules, negotiate, criticise, cooperate and respond to outcomes.

## 11. Event and news system
Events arise from simulated conditions and authored scenario content: budget pressure, service disruptions, infrastructure proposals, parliamentary hearings, regional requests, business investment, environmental conditions and diplomatic opportunities. Every generated event stores its trigger, actors, affected systems, available decisions and applied effects. Avoid arbitrary events that ignore state.

## 12. Elections and term limits
Elections are long-term constitutional systems. They should be introduced after governance, save/load and time simulation are stable. Model transparent rules, peaceful transfers of power, independent electoral administration and constitutional limits. Do not simulate voter manipulation or provide real-world political targeting.

## 13. Interface
Primary navigation:
- Presidential Office / Dashboard
- Cabinet
- Parliament & Institutions
- Regions
- Economy & Treasury
- Policies
- Foreign Affairs
- National News
- Chronicle
- Settings / Saves

Dashboard priority: simulation clock and pause/speed controls; urgent briefing; key indicators; cabinet status; recent decisions; national news. Keep the phone layout readable and avoid placing every system on one screen.

## 14. Technical architecture
Flutter presentation layer; pure Dart simulation domain; repositories for save/load; local persistence introduced after state schema stabilises. The simulation engine must not depend on Flutter widgets, device time, network access or UI timers. Use deterministic seeded randomness and explicit simulation ticks. Persist a versioned snapshot and event log.

Suggested feature-first structure:
- lib/app/
- lib/core/clock/
- lib/core/persistence/
- lib/features/presidency/
- lib/features/cabinet/
- lib/features/institutions/
- lib/features/regions/
- lib/features/economy/
- lib/features/policies/
- lib/features/news/
- lib/simulation/domain/
- lib/simulation/engine/
- lib/simulation/content/

## 15. Scope control
First vertical slice: one fictional country, six regions, eight ministries, a handful of actors, a treasury, five to eight indicators, a real-time clock, a small policy set, a news feed and local save/load. No continent-wide map, tactical conflict, multiplayer, live internet events or advanced election system in the first slice.

## 16. Quality requirements
- Simulation rules have unit tests.
- The same seed and tick sequence produce the same result.
- Pause means no state advancement.
- Speed changes elapsed simulation time predictably.
- Invalid or unauthorised decisions are rejected with explanations.
- Save/load preserves clock, state, actors and event history.
- Reports explain indicator changes.
- UI remains responsive on modest Android devices.
