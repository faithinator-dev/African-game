# Historical Data & Research Standard
## African Empires

**Status:** Required content standard  
**Version:** 0.1

---

## 1. Purpose

The game depends on historical credibility. This document defines how historical claims, map features, dates, political entities, settlements, people, and events are researched and represented.

A visually complete map is not worth inventing locations, borders, rulers, or dates. Unknown information must remain unknown until credible evidence supports a better conclusion.

## 2. Evidence and confidence labels

Use a consistent confidence vocabulary:

- **Well documented:** supported by strong, mutually reinforcing evidence.
- **Documented but disputed:** evidence exists, but chronology, interpretation, identity, or extent is contested.
- **Probable:** supported by credible evidence, but not firmly established.
- **Reconstructed:** a reasoned scholarly reconstruction from incomplete evidence.
- **Unknown:** evidence is currently insufficient for a responsible claim.

Confidence applies to individual claims, not necessarily an entire record. A settlement's existence may be well documented while its exact coordinates or founding date remain uncertain.

## 3. Source registry

Every substantive historical record should reference one or more source entries. A source entry should capture:
- Stable source identifier
- Author/editor or institution
- Full title
- Publication date and edition
- Publisher, journal, archive, museum, or repository
- URL or catalogue identifier where available
- Relevant page, chapter, figure, catalogue entry, or archival reference
- Source type
- Access date for online resources
- Notes about limitations or perspective

Prefer peer-reviewed scholarship, university publications, archaeological reports, museum catalogues, primary documents, manuscripts, historical atlases, and reputable archives. General reference websites may help discover sources but should not be the sole basis for consequential historical claims.

## 4. Provenance and disagreement

Do not hide scholarly disagreement. Store competing claims separately where necessary, including the source and confidence for each. A game-facing summary may present a concise explanation while retaining detailed research notes.

Do not treat colonial-era descriptions as neutral by default. Record authorship, context, terminology, and known limitations. Use local-language and African-authored scholarship where available.

## 5. Time ranges and chronology

Historical records should support:
- Exact date when well established
- Year or range when only approximate
- Open-ended or unknown start/end
- Calendar or dating convention notes where relevant
- Alternative chronologies when scholarship differs

Do not force every historical process into a precise year. Use date precision metadata and display approximate dates honestly.

## 6. Geography and map claims

Each geographic feature should include:
- Stable identifier
- Geometry or coordinates
- Coordinate reference system
- Location precision
- Valid time range
- Feature type
- Historical name(s)
- Confidence
- Source references
- Research notes

For political territories, distinguish a documented administrative boundary from a broad sphere of influence, tributary relationship, claimed territory, contested frontier, or modern reconstruction. Do not draw a crisp border when evidence only supports a broad zone.

Modern national boundaries must be an optional modern-reference layer, never a substitute for historical geography.

## 7. Settlement classification

Distinguish:
- Inhabited settlement during the campaign period
- Archaeological site
- Abandoned or relocated settlement
- Modern settlement associated with a historical predecessor
- Hypothesised or reconstructed location
- Uncertain identification

Do not populate the map with invented towns to fill empty regions. A blank or uncertain area is acceptable and historically honest.

## 8. Political entity records

A polity record should include:
- Stable identifier and historical names
- Polity type, with a source-backed description
- Valid time range
- Centre(s) of authority where known
- Political institutions and offices
- Leadership records
- Relationships and affiliations
- Geographic extent with confidence
- Sources and research notes

Do not assume that a modern concept such as a nation-state, fixed border, or centralised bureaucracy applies to every historical society.

## 9. Rulers, offices, and institutions

For historical people, distinguish documented individuals from fictional characters created for gameplay. Record names, titles, date ranges, relationships, roles, and confidence.

Institution records should explain:
- Name and terminology
- Period of operation
- Responsibilities and authority
- Selection or succession process
- Relationship to other institutions
- Geographic reach
- Source references
- Known changes over time

Avoid presenting later institutional arrangements as if they existed unchanged in earlier periods.

## 10. Cultural and social records

Cultural records should avoid treating a language, religion, ethnic label, or social category as timeless or uniform. Record local and temporal variation. Use historically appropriate terminology and explain contested or externally imposed labels.

Religious practice and political allegiance must not be assumed to map directly onto one another.

## 11. Example JSON structures

### Settlement

```json
{
  "id": "oyo_ile",
  "names": [
    {
      "name": "Oyo-Ile",
      "language": "Yoruba",
      "valid_from": null,
      "valid_until": null,
      "source_ids": []
    }
  ],
  "region_id": "west_africa",
  "coordinates": {
    "latitude": null,
    "longitude": null,
    "precision": "to_be_researched"
  },
  "settlement_type": "royal_capital",
  "valid_from": null,
  "valid_until": null,
  "political_affiliations": [],
  "confidence": "documented_but_disputed",
  "source_ids": [],
  "research_notes": []
}
```

Nulls are intentional placeholders. They must be replaced only after research; they are not permission to guess.

### Historical event

```json
{
  "id": "event_example",
  "title": "Event title",
  "date": {
    "start": null,
    "end": null,
    "precision": "unknown"
  },
  "location_ids": [],
  "participant_ids": [],
  "summary": "",
  "significance": "",
  "confidence": "unknown",
  "source_ids": [],
  "disagreement_notes": []
}
```

### Source

```json
{
  "id": "source_example",
  "authors": [],
  "title": "",
  "publication_year": null,
  "publisher_or_journal": "",
  "source_type": "scholarly_publication",
  "url": null,
  "pages_or_sections": [],
  "accessed_at": null,
  "notes": ""
}
```

## 12. Research workflow

1. Define the exact historical question.
2. Identify relevant scholarship and primary/archaeological evidence.
3. Record the source metadata.
4. Extract claims separately rather than copying a broad narrative as one fact.
5. Assign date precision and confidence.
6. Record disagreement and limitations.
7. Review names, geography, and period-specific terminology.
8. Add the structured record.
9. Have another reviewer validate high-impact records.
10. Revisit records when new research or corrections become available.

## 13. Minimum acceptance criteria

A historical record is not ready for production if it has no stable identifier, no time validity, no provenance for substantive claims, or unsupported precision. High-impact records—campaign start conditions, rulers, institutions, major boundaries, and key events—require stronger review than decorative or low-impact content.

## 14. Reference discovery starting points

The following are discovery tools and data resources, not substitutes for historical scholarship:
- GeoNames and OpenStreetMap for modern geographic reference and place-name discovery
- Natural Earth for modern-scale geographic base layers
- Library of Congress and other national/university libraries for catalogues and digitised materials
- Museum and archaeological institution catalogues
- University presses, peer-reviewed journals, and specialist African history scholarship

Check each dataset's licence, attribution requirements, coverage, and suitability before shipping it in the game.
