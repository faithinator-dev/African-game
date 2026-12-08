# Phase 6 — Oyo Historical Showcase: Data Foundation

## First increment

The first Phase 6 increment introduces a provenance-aware historical data layer in
`lib/game/data/historical_world_data.dart`.

It separates:
- source records and bibliographic provenance;
- historical claims, confidence, date ranges and uncertainty notes;
- settlement locators and optional population estimates;
- dated polity snapshots and optional boundary assets.

## 1500 Oyo research guardrails

The initial Oyo record is deliberately conservative:
- The 1500 entry is called the **Oyo polity**, not the later expanded Oyo Empire.
- Oyo-Ile is represented as the royal/political centre with a broad map locator.
- The ruler field records Onigbogi as a provisional identification based on Robert Smith's reconstruction; his exact tenure dates are not asserted.
- Smith's proposed c.1535 abandonment and c.1555 Igboho foundation are recorded as tentative later events, not facts silently moved into 1500.
- Ilé-Ifẹ̀ is a separate regional centre, not marked as Oyo territory.
- No political boundary polygon is supplied. A point marker is not a border.

## Initial research sources

- Robert Smith, “The Alafin in Exile: A Study of the Igboho Period in Oyo History,” *The Journal of African History* 6(1), 1965. [DOI](https://doi.org/10.1017/S0021853700005338)
- B. A. Agiri, “Early Oyo History Reconsidered,” *History in Africa*, 2014. [DOI](https://doi.org/10.1017/S0361541314000063)
- Ayodeji Ogunnaike, “Precolonial Yoruba States,” *Oxford Research Encyclopedia of African History*, 2022. [DOI](https://doi.org/10.1093/acrefore/9780190277734.013.718)
- Babatunde Agbaje-Williams, “Field Report: Oyo Ruins of NW Yorubaland, Nigeria,” *Journal of Field Archaeology*, 1990. [DOI](https://doi.org/10.1179/jfa.1990.17.3.367)

## Validation

Run `flutter test test/historical_world_data_test.dart`.

The validator checks source references, date ranges, coordinate bounds and the explicit absence of an unverified Oyo boundary polygon.

## Next increments

1. Add reviewed Oyo-period settlement records with individual sources and date confidence.
2. Add ruler/dynasty records only where the chronology is defensible.
3. Research neighbouring polities and distinguish influence, tributary relationships and direct control.
4. Digitise territory geometry only from defensible historical or archaeological evidence, with validity dates and uncertainty metadata.
5. Connect this data to the map using separate layers for settlements, polity labels and verified territory polygons.
