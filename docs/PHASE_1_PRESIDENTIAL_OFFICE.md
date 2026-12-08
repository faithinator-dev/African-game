# Phase 1 — Presidential Setup and Office

**Status:** First vertical slice implemented; local verification pending.

## Player flow

Main menu → New Presidency → Presidential Office.

### New Presidency setup
The player can customise four identity fields:
- Country name (required)
- Capital city (required)
- National currency name (required)
- President name (required)

The first scenario starts on Day 1 at 08:00. The player is the sitting President, with a preassembled eight-ministry cabinet and a four-year constitutional term described in the setup introduction. The term countdown and election mechanics are not yet implemented.

### Presidential Office
The initial dashboard displays:
- Country, capital, President and simulation date/time
- Pause, 1x, 2x and 4x speed controls
- Treasury and national currency label
- Public trust, growth, inflation, employment and public service indicators
- Eight ministries, ministers and illustrative performance values
- Opening presidential briefing

## Initial fictional scenario
The default setup is the Republic of Amani, capital Amani City, currency Amani Credit. The country name, capital, currency and President name are user-editable. The eight minister names and initial national indicators are fictional placeholders, not factual representations.

## Simulation clock
At 1x, one real second advances one in-game minute. The clock is independent of device time and is paused/resumed from the dashboard. Speed options are 1x, 2x and 4x. The current UI timer advances only while the Presidential Office screen is active. Background progression, persistence, and restoration after app closure are not part of this phase.

## Files introduced or updated
- `lib/features/presidency/new_presidency_screen.dart`
- `lib/features/presidency/presidential_office_screen.dart`
- `lib/features/menu/main_menu_screen.dart`
- `lib/simulation/domain/presidential_state.dart`
- `lib/simulation/engine/realtime_simulation.dart`
- `test/widget_test.dart`
- `test/realtime_simulation_test.dart`

## Acceptance checks
- [x] Main menu launches the new presidency setup.
- [x] Country identity fields are editable and validated.
- [x] New campaign passes its configured identity to the dashboard.
- [x] Dashboard displays configured President, capital, country and currency.
- [x] Pause and speed controls are present.
- [x] Historical atlas remains accessible as an archive.
- [x] Widget and clock tests are authored.
- [ ] Run `flutter analyze` locally.
- [ ] Run `flutter test` locally.
- [ ] Verify layout on a small Android screen and a larger device.
- [ ] Review clock behaviour when app is backgrounded or screen is left.

## Next
Phase 2 builds the cabinet as an interactive system: inspect each minister, review mandate/capacity/performance, receive proposals, and approve or reject actions with clear consequences.
