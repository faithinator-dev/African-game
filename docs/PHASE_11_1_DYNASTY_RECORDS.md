# Phase 11.1 — Individual Dynasty Records

**Status:** Source and tests updated; Flutter analysis and test execution remain to be verified locally.

## Implemented
- Persistent `DynastyMember` records separate from court-office `WorldPerson` records.
- A player-created ruler is recorded as the founder of the campaign dynasty.
- Family identity includes relationship label, culture, origin, optional age and birth year, biography, traits, parent IDs, spouse IDs, life status, heir designation and historical-record provenance.
- Member creation validates unique IDs, required identity fields, age range and existing parent/spouse references.
- Palace module displays the dynasty register and opens member profiles.
- Save/load persists the register. Older saves without the new field retain only the campaign ruler record.

## Historical integrity
The player ruler is marked as a campaign-created character, not a documented historical biography. No spouse, child, parent, heir or succession tradition is fabricated. Relationship labels remain flexible because family structures and succession rules differ between societies.

## Not included yet
Marriage negotiations, childbirth lifecycle, education, heir designation workflows, succession, regency, inheritance rules and a graphical family-tree layout are later Phase 11 stages. Older marriage and pregnancy counters remain temporarily for compatibility and are not treated as the new dynasty system.

## Verification
Tests cover initial ruler records, member creation, invalid/duplicate IDs, parent references, save/load round-trip and legacy-save compatibility. Run `flutter analyze` and `flutter test` locally before considering the stage verified.
