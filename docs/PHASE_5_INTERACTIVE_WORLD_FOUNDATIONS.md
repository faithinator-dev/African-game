# Phase 5 — Interactive World and Society Foundations

## Implemented in this increment

- The app now opens on a world-scale, pan-and-zoom map.
- Selectable 1500-era map markers provide a starting-polity choice and pass that choice into character creation and campaign state.
- The first global selection layer includes researched-historical starting examples from Africa, Europe, West Asia, South Asia, East Asia, Southeast Asia and the Americas.
- Marker positions are locator points, not political borders. The screen explicitly labels the 1500 snapshot and approximate/variable historical coverage; unverified territory polygons are not fabricated.
- A management dashboard groups government, territories, population, technology, agriculture, industry, education, law, family, diplomacy, war and intrigue. Six technology branches have knowledge-cost upgrades.
- Character records have independent trust, respect, loyalty, influence, ambition, intrigue, detection, legitimacy and intelligence attributes. Intrigue/detection values remain hidden until discovered through the intelligence layer.
- The simulation clock supports 1×, 3× and 5×; one real second advances one, three or five in-game days.
- Law review scheduling uses 1,460 in-game days as a four-year interval on a 365-day simulation calendar.
- Player-state agreement caps are represented: two active trade agreements and one active military pact.
- Family and succession screens include marriage and pregnancy event foundations, with an abstract 280-day pregnancy-to-birth interval.
- A world-news feed records generated simulation events.

## Deliberate limitations

- The world map uses historical locator markers, not complete political borders. A marker does not imply precise sovereignty or a fully researched state dataset.
- The listed starting states need deeper source review, date-specific rulers, and regional boundary research before being presented as fully playable historical campaigns.
- War campaigns and under-attack map alerts, throne-claim records and hidden-plot/detection checks now have playable prototype interactions. Autonomous diplomacy, economic exchange rates and technology effects remain foundations for subsequent increments, not complete simulations.
- Intrigue is represented as abstract political schemes, detection and exposure. No real-world operational violence mechanics are included.
- The current simulation is an in-memory prototype; persistent save/load and background world simulation remain future work.

## Verification

Run `flutter analyze` and `flutter test` in CI. Do not treat this increment as release-ready until the workflow passes and the global historical data receives review.
