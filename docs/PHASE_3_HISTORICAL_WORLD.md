# Phase 3 — Historical People, Settlements and Territories

**Dataset:** Africa, 1500 AD  
**Implementation status:** First reusable data layer and map integration  
**Scope:** Starter dataset; not a complete continental gazetteer

## Delivered in this increment

- A reusable person record, separate from a ruler's office or tenure.
- Date-bounded ruler tenure records, including historically appropriate titles, source IDs, confidence and chronology notes.
- Settlement records with historical/variant names, coordinates, category, date range, polity links, provenance and location confidence.
- Typed territory records distinguishing political core, administered area, tributary relationship, contested area and broad influence zone.
- Date-query helpers for ruler tenures and settlements.
- Settlement markers and tap-to-open settlement profiles in the 1500 AD atlas.
- A main-menu entry that opens the historical atlas directly.
- Automated tests for identifiers, links, source provenance, date filtering and the Oyo uncertainty policy.

## Data model rules

### People and offices are separate

A historical person is not a polity and is not a territory. A ruler tenure connects a person to a polity and a historically appropriate title over a bounded period. One polity can have a succession of tenures; a person can have more than one office or tenure.

A missing tenure means the current research slice does not safely establish a ruler for that polity and date. It must not be interpreted as proof that the polity had no ruler.

### Settlements are independent historical entities

Each settlement has:
- A stable identifier.
- A preferred historical display name and alternative/variant names.
- A category such as capital, royal centre, commercial centre, port or archaeological site.
- A coordinate and confidence label.
- Optional date bounds.
- One or more polity relationship IDs, which do not imply uniform control of all nearby land.
- A note and source identifiers.

The initial 1500 layer includes Oyo-Ile, Gao, Timbuktu, Djenné, Benin City, Mbanza Kongo, Cairo, Fez, Zeila, Kilwa, Harar, Great Zimbabwe, Kano, Katsina and a cautious Niani-region locator. This is a curated first pass, not a full settlement census.

### Territory is not one generic polygon

Territory records have an explicit type. A core settlement area, administered district, tributary relationship, contested zone and broad influence area have different historical meanings. The first map still uses approximate influence polygons from the initial atlas. The new typed records provide the data contract needed to replace those broad shapes with separately sourced geometries.

## Initial ruler coverage

The initial tenure layer includes:
- Askia Muhammad I — Songhai, commonly dated 1493–1528.
- Na’od — Ethiopia, commonly dated 1494–1508.
- Muhammad al-Shaykh — Wattasid Morocco, 1472–1505.
- Nzinga a Nkuwu — Kongo, with an end date around 1509 and no asserted exact accession year.
- Ozolua — Benin, with uncertain regnal bounds.
- Onigbogi — Oyo, provisional traditional attribution only; no fabricated exact accession or end date.

No single ruler is assigned to the Hausa city-state network or Swahili city-state network. The late-Mali ruler is left unassigned in this starter slice until the exact 1500 succession chronology is reviewed.

## Oyo research guardrails

Oyo-Ile is represented as the early political centre. Onigbogi is included as a disputed traditional attribution, not a settled fact. The early Oyo chronology remains debated. The small map zone is not the later Oyo Empire and is not a surveyed frontier. This data layer does not yet claim to reconstruct all Oyo towns, provincial authorities, neighbouring Yoruba polities or the full sequence of the Oyo-Ile / Igboho period.

## Known limitations — do not mistake the increment for completion

- The ruler and settlement coverage is selective and uneven across regions.
- Several locations are map anchors, not surveyed archaeological coordinates.
- Some settlement-to-polity links represent broad historical association and need date-specific review.
- Historical name variants need language and orthography review.
- Existing map influence polygons are approximate and have not been replaced by fully sourced time-varying geometry.
- The atlas currently selects 1500 AD; the UI does not yet expose a year slider.
- The map uses online OpenStreetMap tiles and therefore is not yet an offline atlas.
- Source IDs point to the research bibliography in `HISTORICAL_ATLAS_1500.md`; every claim still needs a claim-level citation and page/section reference before a research-complete release.

## Next engineering milestones

1. Add a date selector and make every map layer query the selected year.
2. Replace approximate influence polygons with versioned geometry records and distinct visual treatments.
3. Add individual Hausa city-state and Swahili city-state polity records where the evidence supports them.
4. Expand settlement coverage across all African regions, including Madagascar, without implying that the current sample is exhaustive.
5. Add claim-level source citations and a source registry with publication details, page/section references and review status.
6. Build linked person, polity, institution and settlement profile pages.
7. Add historical-data validation tooling so broken links, impossible dates and unsupported confidence labels fail tests.
8. Add offline map/data packaging and versioned save compatibility.
