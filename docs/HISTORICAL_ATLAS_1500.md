# Historical Atlas: Africa, 1500 AD

**Dataset version:** 0.1.0  
**Status:** Initial research scaffold; not a complete continental gazetteer  
**Primary implementation:** `lib/features/world_map/data/historical_atlas_1500.dart`

## What this first data slice contains

- 15 initial polity or polity-network records distributed across North, West, Central, East, the Horn and Southern Africa.
- 10 broad society/community reference markers.
- Selected political centres, ruler/title fields, chronology notes, source identifiers and confidence labels.
- Soft, approximate influence-zone polygons for map orientation.
- Separate display toggles for polities, territory zones and society markers.
- Tap-to-open profiles for polities and societies.

This is a starting layer, not a claim that these are all the societies or states that existed in Africa in 1500. Many smaller kingdoms, city-states, confederations, chiefdoms, pastoral communities, trading communities and decentralised societies remain to be researched and added.

## How to read the map

### Polity marker

A polity marker identifies a political centre or an approximate regional anchor. It is not necessarily the capital in the modern sense. Some courts moved, and some political systems had multiple centres.

### Shaded territory zone

The shaded shapes are **reconstructed influence zones for visual orientation only**. They are not surveyed frontiers, cadastral boundaries or claims of uniform control. In many African political systems, authority could be layered, negotiated, tributary, overlapping or strongest near a court and weaker farther away. A single crisp polygon can therefore misrepresent the historical reality.

For that reason:
- The zone geometry is deliberately labelled reconstructed.
- It must not be used as a province boundary or exact territorial measurement.
- A polity's core, tributary relationships, contested areas and broad influence should eventually be stored as separate relationship/geometry records.
- Empty map space is preferable to invented territory.

### Society marker

Society markers are broad geographic reference points. They do not imply that a cultural or language community was one state, had one ruler, or occupied a fixed bounded territory. Communities, political allegiance, language and identity do not always share the same geography.

## Oyo: first showcase, not later empire projected backwards

The Oyo entry is intentionally conservative.

The initial record identifies Oyo-Ile as the relevant early Oyo centre and includes Onigbogi only as a **provisional traditional ruler attribution** for the early sixteenth century. The chronology is uncertain. Robert Smith's study of the Igboho period discusses traditions placing Onigbogi in the early sixteenth century and proposes a tentative chronology in which Oyo-Ile was abandoned around 1535, Igboho founded around 1555, and Oyo-Ile reoccupied around 1610. B. A. Agiri stresses that early Oyo origins and chronology are imperfectly known. Falola and Heaton describe Oyo-Ile as an established urban centre by the fifteenth century and discuss the early-sixteenth-century relocation of the capital.

The map must **not** show the later seventeenth- and eighteenth-century Oyo imperial expansion as if it existed in 1500. The current small Oyo zone is a provisional visual anchor around the early core, not a defensible border.

The next Oyo research pass must separately validate:
1. Oyo-Ile's location, archaeological identification and settlement chronology.
2. The Onigbogi attribution and alternative regnal chronologies.
3. The political and territorial relationship between Oyo, neighbouring Yoruba polities and Nupe/Borgu communities.
4. The sequence and dating of the Oyo-Ile abandonment, exile and Igboho period.
5. Offices and institutions as they existed in this specific period, rather than projecting later constitutional arrangements backwards.

## Initial ruler policy

A blank ruler field is intentional. It means this first dataset does not yet make a sufficiently verified ruler claim for the exact date. It does not mean the polity had no ruler.

The next research passes will create individual person records and ruler-office tenures with:
- Person identifier and variant names
- Historically appropriate title
- Start/end date with precision metadata
- Polity and office held
- Succession relationship, where known
- Confidence for the identity and chronology separately
- Source references and disagreement notes

A ruler's profile will link to their polity and its territory for the selected date. A change of ruler will not create a new polity. A change in territory will be represented as a new time-bounded geography record.

## Current data coverage and known limitations

- This is a selected first continental sample, not exhaustive.
- The exact 1500 ruler is withheld for several polities where the initial source pass did not establish a reliable name and tenure.
- Some state groupings (Hausa city-states, Mossi states, Swahili city-states and Wolof/Jolof political formations) represent multiple authorities, not one king.
- The current polygons are hand-drawn broad approximations and require specialist review before being treated as historical geography.
- Settlement coverage is not yet a full database. The map currently displays political centres and society reference points.
- No date slider or historical time transition is implemented yet.
- The map basemap still uses online OpenStreetMap tiles; offline map support is not part of this increment.

## Research sources and source registry

The source identifiers in the Dart dataset resolve to the following discovery bibliography. The volume chapters are regional starting points; individual claims must still be checked against the chapter text, cited scholarship and relevant primary/archaeological evidence.

| Source ID | Reference | Relevance |
|---|---|---|
| `unesco1984_maghrib` | UNESCO, *General History of Africa*, Vol. IV, chapters on the Maghrib | North African political context |
| `unesco1984_mali` | UNESCO, *General History of Africa*, Vol. IV, chapters 6–8 | Mali and Songhai |
| `unesco1984_songhay` | UNESCO, *General History of Africa*, Vol. IV, chapter 8, “The Songhay from the 12th to the 16th century” | Songhai |
| `unesco1984_nigerbend` | UNESCO, *General History of Africa*, Vol. IV, chapter 9 | Niger Bend, Volta basin and regional peoples |
| `unesco1984_hausa` | UNESCO, *General History of Africa*, Vol. IV, chapter 11, “The Hausa and their neighbours in the central Sudan” | Hausa states |
| `unesco1984_chad` | UNESCO, *General History of Africa*, Vol. IV, chapter 10, “The kingdoms and peoples of Chad” | Kanem-Bornu |
| `unesco1984_westafrica` | UNESCO, *General History of Africa*, Vol. IV, chapters 9 and 12–14 | West African peoples and political formations |
| `unesco1984_volta_cameroon` | UNESCO, *General History of Africa*, Vol. IV, chapter 14, “From the Volta to Cameroon” | Benin and neighbouring region |
| `unesco1984_egypt_muslim_world` | UNESCO, *General History of Africa*, Vol. IV, chapter 15 | Egypt and the Muslim world |
| `unesco1984_horn` | UNESCO, *General History of Africa*, Vol. IV, chapter 17, “The Horn of Africa” | Ethiopia and Horn states |
| `unesco1984_swahili` | UNESCO, *General History of Africa*, Vol. IV, chapter 18, “The development of Swahili civilization” | Swahili coast |
| `unesco1984_equatorial_angola` | UNESCO, *General History of Africa*, Vol. IV, chapter 22 | Equatorial Africa and Angola, including early state formation |
| `unesco1984_zambezi_limpopo` | UNESCO, *General History of Africa*, Vol. IV, chapter 21 | Zambezi and Limpopo basins to 1500 |
| `smith1965` | Robert Smith, “The Alafin in Exile: A Study of the Igboho Period in Oyo History,” *The Journal of African History* 6(1), 1965, pp. 57–77 | Oyo early-sixteenth-century traditions and tentative chronology |
| `agiri2014` | B. A. Agiri, “Early Oyo History Reconsidered,” *History in Africa*, 2014 | Uncertainty in early Oyo origins and chronology |
| `falolaheaton2008` | Toyin Falola and Matthew M. Heaton, *A History of Nigeria*, 2008, discussion of Oyo and the period c. 1500–1800 | Oyo-Ile, early-sixteenth-century relocation and later expansion |

### Public source links

- UNESCO, *General History of Africa*, Vol. IV: https://unesdoc.unesco.org/ark:/48223/pf0000184287
- UNESCO overview of the General History of Africa: https://www.unesco.org/en/general-history-africa
- Robert Smith, “The Alafin in Exile”: https://doi.org/10.1017/S0021853700005338
- B. A. Agiri, “Early Oyo History Reconsidered”: https://doi.org/10.1017/S0361541300000113

## Next build milestones

1. Replace broad group records with individual polity records where sources support them.
2. Add a proper historical people/ruler database with ruler tenures.
3. Add time-bounded settlement records and multiple historical names.
4. Add separate geometry types for core territory, tributary relationships, contested zones and uncertain influence.
5. Add a year selector and show the correct ruler, settlement affiliations and territory for each selected year.
6. Add source citations and research notes to every selectable historical claim.
7. Commission a second research review for Oyo before calling its 1500 map layer complete.
