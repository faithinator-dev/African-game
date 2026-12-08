# Phase 4 — Historical Time and Political Geography

**Status:** Implemented first playable atlas increment; verification pending  
**Starting snapshot:** 1500 AD  
**Geographic navigation:** Global map canvas  
**Researched political content:** Curated African starter layer only

## Delivered

- Restored the historical empire campaign flow as the active application entry point. The player can enter the Living World sandbox, create a character, and reach the playable campaign interface.
- Reopened the historical atlas from the campaign's Atlas tab.
- Expanded map navigation to a world-scale view with pan and zoom beyond Africa.
- Added a year scrubber from 1450 to 1550 AD.
- The atlas explicitly identifies 1500 AD as the only currently verified political snapshot. Selecting another year hides the 1500 overlays and explains that the requested snapshot is not yet researched.
- Added a reusable historical timeline coverage model.
- Added historical geometry records linking a polity, geometry, confidence, sources, geometry type and validity interval.
- Existing approximate influence polygons are exposed as date-bounded 1500 geometry records. They remain approximate influence zones, not surveyed borders.
- Added tests for snapshot coverage, year bounds, geometry validity and unsupported years.
- Kept the prior presidential experiment's source files in the repository, but it is no longer the active application.

## Important data integrity rules

- A map can navigate globally without claiming that every continent's historical political data is populated.
- The current political overlays and settlement markers are African starter data for 1500 AD.
- A year without a verified snapshot must not silently reuse the 1500 political map.
- Null date bounds represent unknown precision; they are not proof that a record existed throughout all history.
- Existing polygon geometry is approximate influence context. Do not interpret it as a modern-style national border.
- Oyo remains a small early Oyo locator and provisional influence reconstruction. Do not project the later Oyo Empire into 1500.

## Current review build

1. Launch the app.
2. Choose **Global Historical Atlas** for a direct map review, or choose **The Living World** to enter the playable sandbox.
3. In the sandbox, create a character and open the **Atlas** tab.
4. Pan and zoom around the world map. The world canvas is navigable; the currently researched overlays are concentrated in Africa.
5. Set the year to 1500 AD to inspect polities, influence zones, settlements and societies.
6. Move the year away from 1500 AD to see the explicit unsupported-snapshot state.

## Not claimed as complete

- This is not yet a complete global historical political atlas. Europe, Asia, the Americas and Oceania still need researched polity, ruler, settlement and territory datasets.
- The 1450–1550 slider is a review window, not a claim of continuous annual coverage.
- The current geometry records version existing influence polygons; they are not precise, surveyed or fully sourced boundary datasets.
- Political transitions, border-change events and year-by-year map interpolation are not implemented.
- The base map uses online OpenStreetMap tiles. Offline map packaging is not implemented.
- Save/load and full campaign simulation remain separate development work.

## Local verification

Run from the repository root:

    flutter pub get
    flutter analyze
    flutter test
    flutter run

The GitHub Actions run is the authoritative automated check once it finishes. Android device review is still required.
