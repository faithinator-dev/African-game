# PRESIDENT — Technical Roadmap

## Phase 0 — Direction and foundation (current)
- Approve fictional country, President role and real-time clock.
- Establish design and architecture boundaries.
- Preserve historical atlas and legacy prototype as archived material, not active game flow.
- Add pure Dart simulation domain and deterministic clock tests.

**Exit:** the project clearly boots into the new presidential identity and has a tested time model.

## Phase 1 — Presidential office vertical slice
- New game setup with fictional country and presidential term.
- Presidential dashboard and simulation controls.
- National indicators, treasury, cabinet overview and news feed.
- Clock pause/resume and 1x/2x/4x speed.
- Seeded, deterministic simulation tick.

**Exit:** player can start a presidency, run/pause time, observe changes and read explanations.

## Phase 2 — Government and cabinet
- Eight ministries with mandates and capacity.
- Minister profiles, appointments and performance.
- Cabinet meetings, proposals and implementation reports.
- Legal authority and presidential constraints.

**Exit:** cabinet actions change state through tested rules.

## Phase 3 — Regions and citizens
- Six regions plus capital district.
- Regional needs, services, infrastructure and economic profiles.
- Aggregate population groups and public sentiment.
- Regional governors and reports.

**Exit:** national policies create different regional outcomes.

## Phase 4 — Economy and public policy
- Revenue, expenditure, budget, debt and reserves.
- Policy proposals with costs, capacity, delayed effects and uncertainty.
- Employment, prices, growth and service delivery models.
- Audits and policy evaluation.

**Exit:** player can make a budget trade-off and see traceable consequences.

## Phase 5 — Institutions and politics
- Parliament, committees, courts, civil service, audit office and electoral commission.
- Hearings, legislation, oversight, lawful constraints and negotiations.
- Opposition and civic organisations represented as fictional institutional actors.

**Exit:** governing requires cooperation and lawful processes, not unrestricted presidential commands.

## Phase 6 — Foreign affairs and national events
- Foreign governments, trade agreements and diplomacy.
- Condition-triggered news and events.
- National projects and long-term outcomes.

## Phase 7 — Elections, continuity and release
- Constitution, term limits, election calendar and peaceful transfer.
- Save migration, accessibility, performance and content review.
- Android release preparation.

## Engineering gates
Every phase requires unit tests, deterministic simulation tests, save migration tests when persistence is added, UI checks at phone sizes, and performance checks on modest Android hardware. Do not build a huge content catalogue before the simulation loop is reliable.
