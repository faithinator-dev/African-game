# Playable Oyo Campaign — Vertical Slice 0.2

## Status

The project now has its first complete playable campaign loop: the Oyo 1500 stewardship challenge. The global map remains an atlas for exploring the wider historical world; Oyo is the first campaign with connected rules and win/lose conditions.

## Start flow

1. Launch into the world atlas.
2. Select Oyo and start the Oyo 1500 campaign.
3. Create a player name, social background and personal ambition.
4. Enter the campaign with the simulation paused.
5. Review the campaign objectives and choose strategic actions.

Only Oyo can currently be started as a campaign. Other polities remain atlas-only until their own period-specific simulation content is ready.

## Core gameplay loop

- Inspect treasury, monthly income, food reserves, public support and stability.
- Choose development, government, food and diplomacy actions.
- Pay the listed cost and spend in-game time when taking a strategic decision.
- Respond to autonomous court pressure and the provincial authority crisis.
- Settle the throne claim through a player decision.
- Monitor the chronicle and objective progress.
- Win by completing every objective before the three-year deadline.
- Lose if realm stability collapses, prolonged food shortages overwhelm the realm, or the deadline expires before all objectives are complete.

## Campaign objectives

- Public support: 70 or higher.
- Stability: 75 or higher.
- Treasury: at least 250 coin.
- Development: complete two public projects.
- Diplomacy: sign one regional trade accord.
- Provincial politics: resolve the provincial authority crisis.
- Court politics: resolve any outstanding throne claim.

## Strategic actions

| Action | Cost | Time | Main effect |
|---|---:|---:|---|
| Build granary | 65 coin | 30 days | More food and ongoing food resilience |
| Establish market charter | 85 coin | 30 days | Improves market trade, prosperity and public support |
| Improve roads | 110 coin | 30 days | Improves trade and prosperity across territories |
| Hold council assembly | 35 coin | 30 days | Improves stability, public support and subordinate loyalty |
| Negotiate trade accord | 50 coin | 30 days | Adds a trade agreement, knowledge and public support |
| Import food | 30 coin | 30 days | Restores food reserves |
| Hold public festival | 45 coin | 30 days | Improves public support and stability |

The provincial authority crisis appears during the opening months. Recognising local authority costs 40 coin and improves support, stability and loyalty. Rejecting the request preserves central control but reduces support, stability and loyalty.

## Time controls

- Paused by default.
- 1×, 3× and 5× automatic simulation speeds.
- Manual 30-day advance.
- The simulation stops when the campaign reaches victory or defeat.

## Character creation

The first campaign is played as the ruler of Oyo. Background and ambition choices affect starting resources and conditions:

- Administrative household: a modest stability advantage.
- Merchant family: more starting treasury and trade capacity.
- Craft community: more knowledge and prosperity.
- Rural household: more food and public support.
- Ambition choices add further starting advantages in commerce, scholarship, community support or public confidence.

Other playable social positions and life paths are not yet represented by complete game rules, so they are not offered as selectable roles in this first vertical slice.

## Test coverage

The simulation tests cover:
- Campaign pause and objective setup.
- Resource spending and action time costs.
- Autonomous throne claim and provincial crisis.
- Player choices and resulting state changes.
- A complete route to victory.
- Defeat from neglecting food and stability.
- Existing historical, character, political and economy systems.

## Known limitations

- Campaign save/load is not implemented yet.
- Oyo is the only fully playable campaign.
- The world atlas uses online map tiles and is not fully offline.
- War and large-scale inter-polity conflict need a complete strategic resolution loop.
- Independent AI behaviour is currently limited to the implemented court and settlement pressures; the full multi-polity intelligence system remains a future milestone.
- Historical information and alternate-history campaign outcomes remain separate.

## Run

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```
