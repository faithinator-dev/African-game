# Phase 5 expansion — political, social and military systems

## Interface structure

The bottom navigation is deliberately limited to five destinations:

1. **Kingdom** — palace, court, territories, economy, religion, technology, heroes, guilds, expeditions and claim council.
2. **Chronicles** — dated news about political, diplomatic, family, economic and campaign events.
3. **Map** — world-scale map and selectable starting polities.
4. **Army** — barracks, garrisons, generals, command groups, personal military studies and elite training.
5. **Plots** — intelligence, spies, rumours, secret societies and abstract political schemes.

Secondary systems open from the Kingdom dashboard instead of crowding the bottom navigation.

## Character portraits and image caching

- Characters use a consistent illustrated portrait style rather than childish emoji or generic silhouettes.
- Portrait seeds are deterministic by character name.
- Successful portrait downloads are stored in a persistent on-device cache with a long retention period.
- If a portrait has not been downloaded and the device is offline, the UI displays a local initials fallback.
- All future remote artwork should use the same caching layer. Map tile caching remains a separate infrastructure task.
- Portraits are stylised fictional avatars, not photographs or claims about the real appearance of historical people.

## Political claims, meetings and truces

- A claim can target one city or one subordinate ruling territory.
- Claims record a separate opposing realm so city-level claims still respect state-to-state truces.
- A formal meeting must be held before the council can accept or reject the claim.
- Only an accepted and resolved claim can authorise a campaign.
- Claims expire after four in-game years.
- A campaign peace settlement creates a 1,095-day (three-year) truce between the parties.
- Only one unresolved or approved claim may be active for the player at a time, preventing simultaneous conquest claims.
- A claim may be prepared and heard during a truce, but the campaign cannot launch until the truce expires.
- Expired truces stop blocking campaigns automatically.

## Territorial economy and legitimacy

- Every territory has population, prosperity, public support, barracks, trade, governance, military strength, strategic skill, local faith and a local currency label.
- Daily coin yield scales with population, prosperity and public support.
- The realm's monthly treasury income is calculated from the territories it controls.
- Poor public support lowers local coin yield; stronger support increases it.
- Currency systems are not assumed to be identical everywhere. Later trade simulation must support local coinage, barter and commodity exchange.

## Political hierarchy and military organisation

- Unassigned conquered territory remains under direct imperial authority until a title is granted.
- The current prototype limits a ruler to three direct titles; holding the third creates a relationship penalty with other rulers.
- A territory's barracks determine local garrison capacity.
- Subordinate rulers contribute default army groups to their superior's command structure.
- Generals are separate people with skill, salary and assigned army groups.
- Imperial rulers can train elite army formations. Kings and lesser rulers can train elite city guards.
- Elite training and the player's military education take two to four in-game years.
- Internal conflicts and loyalty failures are represented as political and command risks, not as detailed tactical instructions.

## Religion and society

- Religion is a territory-level property and a world-level population record.
- The starter registry includes African, Abrahamic, Dharmic, Iranian, East Asian, Mesoamerican and Andean religious traditions.
- The player can change personal faith independently of converting a whole selected territory. Conversion currently updates a whole selected territory, adjusts follower records and may affect public support according to tolerance. Public unrest, conversion spread and historical religious institutions require deeper simulation.
- The name registry contains fictional NPC name pools grouped by broad cultural context. It is not a list of historical people. Historical people must be added only with sourced names, dates, offices and confidence labels.

- Non-emperor characters can petition the imperial council for recognition and request financial support from their superior ruler.

## Kingdom modules

The Kingdom dashboard exposes:
- Palace and royal household
- People and relationships
- Territories and titles
- Trade caravans and local currencies
- City leaderboards for trade, government, military and strategy
- Religion and city conversion
- Heroes and tournaments
- Orders and the Ancient Ones
- Guild Hall, the Witch, the Forge and spy network
- Expeditions and promenades
- Claim and council meetings

## Current implementation boundaries

The current release is a playable systems prototype. It does not yet contain a complete historically sourced world database, full campaign AI, persistent save/load, map-tile offline caching, full dynasty genealogy, detailed economic exchange rates, or complete population/religious tolerance simulation. Those must be implemented in separate verified increments.
