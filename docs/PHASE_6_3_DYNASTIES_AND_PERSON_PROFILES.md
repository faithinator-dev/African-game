# Phase 6.3 — Dynasties, Named People & Character Profiles

## User-facing requirements

1. Every individual shown in the world must have a proper full name. This includes rulers, royal advisers, nobles, provincial rulers, commanders, scholars, envoys, agents, heroes and newly recruited characters. Institutions and councils remain institution names, not fake people.
2. Selecting a person card or tappable person name opens a profile dialog with portrait, full name, role/title, age, approximate birth year, culture, homeland, biography, traits and character attributes.
3. Kingdom dashboard modules use a compact two-column grid: two tiles per row, with short labels and descriptions.
4. Each playable polity has a deterministic procedural name pool of at least 100 distinct full names, using the polity's mapped cultural naming pool.
5. Procedurally generated names are fictional game characters. They must never be confused with documented historical rulers or real historical people.
6. Historical people and dynasties use separately researched records with dates, source references, confidence and uncertainty notes.

## Implemented in this increment

- Added 100-name generation for every polity culture mapped in `WorldNameRegistry.polityCultures`.
- Added `namesForPolity` and `fullNameForPolity`.
- Replaced generic court labels with full names for the initial adviser, subordinate ruler, scholar and commander.
- Added person profile fields: culture, origin, age, approximate birth year, biography and traits.
- Newly generated court characters receive a full name and profile.
- Person cards open a scrollable character profile dialog.
- Hero, general and intelligence-agent names can open the same profile dialog.
- Recruited generals and agents receive full names.
- Reworked the Kingdom dashboard into two-column compact tiles.

## Historical accuracy rules

- Procedural name pools are for fictional NPCs only.
- Do not assign a generated NPC name to a documented historical ruler.
- A historical ruler must have a period-appropriate name and title, a date range, a source and a confidence label.
- If a ruler is not securely known for the selected date, display “not established” rather than inventing a historical identity.
- Dynastic succession must be date-aware. Do not use a later ruler in the 1500 starting snapshot.

## Next implementation targets

- Create source-backed `HistoricalPerson` and `DynastyRecord` datasets.
- Link historical rulers to their polities and dated reigns.
- Add family and succession relationships, including contested claims.
- Add selectable person profiles from map polity panels, court lists, army leadership, diplomacy and chronicles.
- Add a searchable people directory with filters for polity, role, culture and date.
- Expand each polity's name pool with additional regionally grounded naming forms and aliases.
