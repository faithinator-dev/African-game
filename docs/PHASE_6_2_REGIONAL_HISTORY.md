# Phase 6.2 — Historical Oyo and Regional World

## Scope

This increment adds a provenance-aware 1500 AD regional layer around the Oyo showcase. It is a historical reference layer, not a claim that every polity had surveyed borders or a modern-style central state.

## Included records

- **Oyo polity:** retains the existing early Oyo snapshot and Onigbogi identification as a provisional historical reconstruction.
- **Kingdom of Benin:** adds Benin City as a locator and Oba Ozolua as the ruler associated with the 1500 snapshot. The date range is approximate; it is not a precise succession chronology.
- **Ilé-Ifẹ̀:** adds a major Yoruba sacred, artistic and political centre. The record explicitly does not imply Oyo sovereignty.
- **Nupe political communities:** records the Middle Niger regional context while marking the degree of centralisation and the Tsoede/Edegi origin tradition as disputed. No capital or period ruler is invented.

## Relationships

The data layer records:
- Oyo and Ilé-Ifẹ̀ within a wider Yoruba cultural region, without asserting direct rule or a treaty.
- Oyo–Nupe frontier contact, with the Oyo-Ile abandonment episode kept in the later, tentative c.1535 chronology rather than simulated as a completed event in 1500.
- Benin and Yoruba regional neighbourhood without inventing an alliance or vassal relationship.

Each relationship has a confidence level, source references and date range.

## Map integrity

The map uses locator points only. No 1500 political polygon has been created. Benin's map detail panel now displays its historical research note. The existing Oyo panel remains. Ilé-Ifẹ̀ is available as a settlement record; a dedicated selectable map marker is a follow-up task.

## Research references

- Robert Smith, “The Alafin in Exile: A Study of the Igboho Period in Oyo History,” *Journal of African History* 6(1), 1965. https://doi.org/10.1017/S0021853700005338
- B. A. Agiri, “Early Oyo History Reconsidered,” *History in Africa*. https://www.cambridge.org/core/journals/history-in-africa/article/abs/early-oyo-history-reconsidered/C053D1874C73CC6E6A001083F9BD63DA
- Ayodeji Ogunnaike, “Precolonial Yoruba States,” Oxford Research Encyclopedia, 2022. https://doi.org/10.1093/acrefore/9780190277734.013.718
- Art Institute of Chicago, “The Warrior Obas.” https://archive.artic.edu/benin/warrior/
- Michael Mason, “The Tsoede Myth and the Nupe Kinglists: More Political Propaganda?” *History in Africa*. https://www.cambridge.org/core/journals/history-in-africa/article/abs/tsoede-myth-and-the-nupe-kinglists-more-political-propaganda/A138E2BF9355AA83AEE1732C79B0B1A7
- Aribidesi Usman and Toyin Falola, “States and Small-Scale Polities, AD 1400–1600,” *The Yoruba from Prehistory to the Present*, 2019. https://doi.org/10.1017/9781107587656.004

## Verification

The historical data tests validate source references, chronology, confidence labels, locator coordinates, and the absence of unsupported border geometry. Run locally:

```powershell
flutter analyze
flutter test
```
