/// Provenance-aware historical world data for dated campaign snapshots.
///
/// This layer deliberately separates evidence from playable simulation state.
/// A missing boundary or uncertain date must remain unknown, not be guessed.
enum EvidenceConfidence { high, medium, low, disputed }

enum HistoricalRecordKind { polity, settlement, ruler, institution, event }

class HistoricalSource {
  const HistoricalSource({
    required this.id,
    required this.title,
    required this.url,
    required this.sourceType,
    this.author,
    this.publishedYear,
  });

  final String id;
  final String title;
  final String url;
  final String sourceType;
  final String? author;
  final int? publishedYear;
}

class HistoricalClaim {
  const HistoricalClaim({
    required this.id,
    required this.subjectId,
    required this.statement,
    required this.confidence,
    required this.sourceIds,
    this.validFromYear,
    this.validToYear,
    this.dateNote,
    this.geographyNote,
  });

  final String id;
  final String subjectId;
  final String statement;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final int? validFromYear;
  final int? validToYear;
  final String? dateNote;
  final String? geographyNote;
}

class HistoricalSettlementRecord {
  const HistoricalSettlementRecord({
    required this.id,
    required this.name,
    required this.region,
    required this.latitude,
    required this.longitude,
    required this.role,
    required this.confidence,
    required this.sourceIds,
    this.alternativeNames = const [],
    this.populationEstimate,
    this.populationDateNote,
    this.notes,
  });

  final String id;
  final String name;
  final String region;
  final double latitude;
  final double longitude;
  final String role;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final List<String> alternativeNames;
  final int? populationEstimate;
  final String? populationDateNote;
  final String? notes;
}

class HistoricalPolitySnapshot {
  const HistoricalPolitySnapshot({
    required this.id,
    required this.name,
    required this.region,
    required this.snapshotYear,
    required this.statusNote,
    required this.capitalSettlementId,
    required this.confidence,
    required this.sourceIds,
    required this.claimIds,
    this.rulerName,
    this.rulerTitle,
    this.territoryGeoJsonAsset,
    this.boundaryNote,
    this.institutions = const [],
    this.settlementIds = const [],
  });

  final String id;
  final String name;
  final String region;
  final int snapshotYear;
  final String statusNote;
  final String capitalSettlementId;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final List<String> claimIds;
  final String? rulerName;
  final String? rulerTitle;
  final String? territoryGeoJsonAsset;
  final String? boundaryNote;
  final List<String> institutions;
  final List<String> settlementIds;
}



class HistoricalRelationship {
  const HistoricalRelationship({
    required this.id,
    required this.fromPolityId,
    required this.toPolityId,
    required this.kind,
    required this.description,
    required this.confidence,
    required this.sourceIds,
    this.validFromYear,
    this.validToYear,
    this.dateNote,
  });

  final String id;
  final String fromPolityId;
  final String toPolityId;
  final String kind;
  final String description;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final int? validFromYear;
  final int? validToYear;
  final String? dateNote;
}

const historicalSources = <String, HistoricalSource>{
  'smith1965': HistoricalSource(
    id: 'smith1965',
    title: 'The Alafin in Exile: A Study of the Igboho Period in Oyo History',
    author: 'Robert Smith',
    publishedYear: 1965,
    sourceType: 'Peer-reviewed journal article',
    url: 'https://doi.org/10.1017/S0021853700005338',
  ),
  'agiri2014': HistoricalSource(
    id: 'agiri2014',
    title: 'Early Oyo History Reconsidered',
    author: 'B. A. Agiri',
    publishedYear: 2014,
    sourceType: 'Peer-reviewed journal article',
    url: 'https://www.cambridge.org/core/journals/history-in-africa/article/early-oyo-history-reconsidered/C053D1874C73CC6E6A001083F9BD63DA',
  ),
  'ogunnaike2022': HistoricalSource(
    id: 'ogunnaike2022',
    title: 'Precolonial Yoruba States',
    author: 'Ayodeji Ogunnaike',
    publishedYear: 2022,
    sourceType: 'Oxford Research Encyclopedia reference article',
    url: 'https://doi.org/10.1093/acrefore/9780190277734.013.718',
  ),
  'agbajeWilliams1990': HistoricalSource(
    id: 'agbajeWilliams1990',
    title: 'Field Report: Oyo Ruins of NW Yorubaland, Nigeria',
    author: 'Babatunde Agbaje-Williams',
    publishedYear: 1990,
    sourceType: 'Archaeological field report',
    url: 'https://doi.org/10.1179/jfa.1990.17.3.367',
  ),
  'oldOyoArchaeology2023': HistoricalSource(
    id: 'oldOyoArchaeology2023',
    title: 'Cultural heritage tourism as a catalyst for sustainable development: the case of old Oyo town in Nigeria',
    publishedYear: 2023,
    sourceType: 'Peer-reviewed heritage study',
    url: 'https://doi.org/10.1080/13527258.2023.2169332',
  ),
  'artInstituteBenin': HistoricalSource(
    id: 'artInstituteBenin',
    title: 'The Warrior Obas',
    author: 'Art Institute of Chicago',
    sourceType: 'Museum research resource',
    url: 'https://archive.artic.edu/benin/warrior/',
  ),
  'mason2014': HistoricalSource(
    id: 'mason2014',
    title: 'The Tsoede Myth and the Nupe Kinglists: More Political Propaganda?',
    author: 'Michael Mason',
    publishedYear: 2014,
    sourceType: 'Peer-reviewed journal article',
    url: 'https://www.cambridge.org/core/journals/history-in-africa/article/abs/tsoede-myth-and-the-nupe-kinglists-more-political-propaganda/A138E2BF9355AA83AEE1732C79B0B1A7',
  ),
  'usmanFalola2019': HistoricalSource(
    id: 'usmanFalola2019',
    title: 'States and Small-Scale Polities, AD 1400–1600',
    author: 'Aribidesi Usman and Toyin Falola',
    publishedYear: 2019,
    sourceType: 'Academic book chapter',
    url: 'https://doi.org/10.1017/9781107587656.004',
  ),
  'cambridgeBeninMAA': HistoricalSource(
    id: 'cambridgeBeninMAA',
    title: 'Kingdom of Benin',
    author: 'Museum of Archaeology and Anthropology, University of Cambridge',
    sourceType: 'Museum education resource',
    url: 'https://maa.cam.ac.uk/schools/resources/african-collections-schools-resources/kingdom-benin',
  ),
  'beninPortugueseRelations2021': HistoricalSource(
    id: 'beninPortugueseRelations2021',
    title: 'The African Adoption of the Portuguese Crusade during the Fifteenth and Sixteenth Centuries',
    publishedYear: 2021,
    sourceType: 'Peer-reviewed historical journal article',
    url: 'https://doi.org/10.1017/S0018246X21000510',
  ),
};

const historicalClaims = <HistoricalClaim>[
  HistoricalClaim(
    id: 'oyo-northern-savanna-location',
    subjectId: 'oyo-polity',
    statement: 'Early Oyo was located in the savanna north of the main Yoruba forest zone, in the region below the bend of the Niger.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['agiri2014', 'ogunnaike2022'],
    validFromYear: 1400,
    validToYear: 1600,
    geographyNote: 'Regional description only; it is not a surveyed political boundary.',
  ),
  HistoricalClaim(
    id: 'oyo-ile-capital-before-exile',
    subjectId: 'oyo-ile',
    statement: 'Oyo-Ile was an important Oyo royal and political centre before the monarchy moved west during the sixteenth-century exile.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965', 'agbajeWilliams1990'],
    validFromYear: 1400,
    validToYear: 1535,
    dateNote: 'The abandonment date is a scholarly reconstruction, not a precise recorded day or universally settled year.',
  ),
  HistoricalClaim(
    id: 'oyo-ile-abandonment-c1535',
    subjectId: 'oyo-ile',
    statement: 'Robert Smith proposed that Oyo-Ile was abandoned around 1535 during the reign of Alaafin Onigbogi.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965'],
    validFromYear: 1535,
    validToYear: 1535,
    dateNote: 'Smith explicitly presents this chronology as a tentative reconstruction.',
  ),
  HistoricalClaim(
    id: 'igboho-founded-c1555',
    subjectId: 'igboho',
    statement: 'Smith tentatively proposed that the new capital at Igboho was founded around 1555 after the period of exile began.',
    confidence: EvidenceConfidence.low,
    sourceIds: ['smith1965'],
    validFromYear: 1555,
    validToYear: 1555,
    dateNote: 'Do not include Igboho as an established capital in the 1500 snapshot.',
  ),
  HistoricalClaim(
    id: 'oyo-empire-later-rise',
    subjectId: 'oyo-polity',
    statement: 'Oyo achieved its major imperial prominence later, especially in the seventeenth and eighteenth centuries; this should not be projected backwards onto 1500.',
    confidence: EvidenceConfidence.high,
    sourceIds: ['agiri2014', 'ogunnaike2022'],
    validFromYear: 1600,
    validToYear: 1800,
  ),
  HistoricalClaim(
    id: 'benin-ozolua-c1500',
    subjectId: 'benin-polity',
    statement: 'Oba Ozolua was the ruler associated with Benin around 1500. Museum chronologies place his enthronement around 1481 and often date Esigie’s accession to c.1504, while a later peer-reviewed study argues for Ozolua’s death in c.1516 and Esigie’s succession thereafter.',
    confidence: EvidenceConfidence.disputed,
    sourceIds: ['artInstituteBenin', 'cambridgeBeninMAA', 'beninPortugueseRelations2021'],
    validFromYear: 1481,
    validToYear: 1516,
    dateNote: 'Succession chronology is disputed: use c.1504 as one museum chronology and c.1516 as an alternative scholarly reconstruction. Do not force a single exact transition date.',
  ),
  HistoricalClaim(
    id: 'ife-regional-centre-1500',
    subjectId: 'ile-ife-polity',
    statement: 'Ilé-Ifẹ̀ held a major political, economic and religious position in the wider Yoruba region from about 1000 to 1500.',
    confidence: EvidenceConfidence.high,
    sourceIds: ['ogunnaike2022'],
    validFromYear: 1000,
    validToYear: 1500,
  ),
  HistoricalClaim(
    id: 'nupe-tsoede-tradition-contested',
    subjectId: 'nupe-polity',
    statement: 'Nupe political origin traditions associate the Edegi/Tsoede figure with the formation of a central kingdom, but the historicity and political role of Tsoede are disputed by scholars.',
    confidence: EvidenceConfidence.disputed,
    sourceIds: ['mason2014'],
    validFromYear: 1400,
    validToYear: 1600,
    dateNote: 'Represent Tsoede as a contested tradition, not a verified individual ruler with a precise reign.',
  ),
  HistoricalClaim(
    id: 'oyo-nupe-frontier-pressure-c1535',
    subjectId: 'oyo-polity',
    statement: 'Robert Smith links the abandonment of Oyo-Ile during Onigbogi’s reign to Nupe pressure from across the Niger.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965'],
    validFromYear: 1535,
    validToYear: 1535,
    dateNote: 'This is Smith’s tentative reconstruction and belongs after the 1500 start snapshot, not as an active war in 1500.',
  ),
];

const historicalSettlements1500 = <HistoricalSettlementRecord>[
  HistoricalSettlementRecord(
    id: 'oyo-ile',
    name: 'Oyo-Ile',
    region: 'Northern Yorubaland',
    latitude: 8.99,
    longitude: 3.93,
    role: 'Oyo royal and political centre',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965', 'agbajeWilliams1990'],
    alternativeNames: ['Old Oyo', 'Katunga'],
    notes: 'Coordinate is a map locator for the archaeological site, not a surveyed ancient city-centre point. Its status around 1500 precedes the tentatively dated abandonment.',
  ),
  HistoricalSettlementRecord(
    id: 'benin-city',
    name: 'Benin City',
    region: 'Edo region · West Africa',
    latitude: 6.34,
    longitude: 5.62,
    role: 'Royal capital of the Kingdom of Benin',
    confidence: EvidenceConfidence.high,
    sourceIds: ['artInstituteBenin'],
    notes: 'Modern city coordinate used as a regional locator; not a surveyed palace or 1500 city-centre coordinate.',
  ),
  HistoricalSettlementRecord(
    id: 'ile-ife',
    name: 'Ilé-Ifẹ̀',
    region: 'Central Yorubaland',
    latitude: 7.49,
    longitude: 4.56,
    role: 'Major sacred, artistic and political centre',
    confidence: EvidenceConfidence.high,
    sourceIds: ['ogunnaike2022'],
    notes: 'Included as a regional centre; this record does not imply Oyo controlled it.',
  ),

];

const oyoPolity1500 = HistoricalPolitySnapshot(
  id: 'oyo-polity',
  name: 'Oyo polity',
  region: 'Northern Yorubaland · West Africa',
  snapshotYear: 1500,
  statusNote: 'Early Oyo polity. Do not portray it as the later, fully expanded Oyo Empire at this date.',
  capitalSettlementId: 'oyo-ile',
  confidence: EvidenceConfidence.medium,
  sourceIds: ['smith1965', 'agiri2014', 'ogunnaike2022'],
  claimIds: [
    'oyo-northern-savanna-location',
    'oyo-ile-capital-before-exile',
    'oyo-empire-later-rise',
  ],
  rulerName: 'Onigbogi',
  rulerTitle: 'Alaafin',
  boundaryNote: 'No verified 1500 political polygon is included. Display this polity as an approximate locator until a defensible boundary source is digitised.',
  settlementIds: ['oyo-ile'],
);



const beninPolity1500 = HistoricalPolitySnapshot(
  id: 'benin-polity',
  name: 'Kingdom of Benin',
  region: 'Edo region · West Africa',
  snapshotYear: 1500,
  statusNote: 'A powerful Edo kingdom with an established royal court and flourishing artistic production.',
  capitalSettlementId: 'benin-city',
  confidence: EvidenceConfidence.medium,
  sourceIds: ['artInstituteBenin'],
  claimIds: ['benin-ozolua-c1500'],
  rulerName: 'Ozolua',
  rulerTitle: 'Oba',
  boundaryNote: 'No reviewed 1500 political polygon is included. The point marks the capital region only.',
  institutions: [
    'Oba-centred hereditary kingship and royal court',
    'Specialist occupational guild traditions serving palace and city life',
    'Royal patronage of court arts and skilled craft production',
  ],
  settlementIds: ['benin-city'],
);

const ileIfePolity1500 = HistoricalPolitySnapshot(
  id: 'ile-ife-polity',
  name: 'Ilé-Ifẹ̀ regional centre',
  region: 'Central Yorubaland · West Africa',
  snapshotYear: 1500,
  statusNote: 'A major sacred, artistic and political centre in the Yoruba region. This entry does not imply Oyo sovereignty.',
  capitalSettlementId: 'ile-ife',
  confidence: EvidenceConfidence.high,
  sourceIds: ['ogunnaike2022'],
  claimIds: ['ife-regional-centre-1500'],
  rulerTitle: 'Ooni (period ruler not asserted)',
  boundaryNote: 'No reviewed 1500 political polygon is included; this is a city locator.',
  settlementIds: ['ile-ife'],
);

const nupePolity1500 = HistoricalPolitySnapshot(
  id: 'nupe-polity',
  name: 'Nupe political communities',
  region: 'Middle Niger · West Africa',
  snapshotYear: 1500,
  statusNote: 'The Nupe region is represented as connected political communities. The degree and shape of centralised kingship around 1500 remain uncertain; no single capital or named ruler is asserted.',
  capitalSettlementId: 'not-established',
  confidence: EvidenceConfidence.disputed,
  sourceIds: ['mason2014', 'usmanFalola2019'],
  claimIds: ['nupe-tsoede-tradition-contested'],
  rulerTitle: 'Etsu (period ruler not asserted)',
  boundaryNote: 'No verified 1500 boundary or capital point is supplied for this record.',
  settlementIds: [],
);

const historicalRelationships1500 = <HistoricalRelationship>[
  HistoricalRelationship(
    id: 'oyo-yoruba-regional-network',
    fromPolityId: 'oyo-polity',
    toPolityId: 'ile-ife-polity',
    kind: 'shared-cultural-region',
    description: 'Oyo and Ilé-Ifẹ̀ belong to the wider Yoruba historical and cultural landscape; this does not establish direct rule or a specific diplomatic treaty in 1500.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['ogunnaike2022', 'usmanFalola2019'],
    validFromYear: 1400,
    validToYear: 1600,
  ),
  HistoricalRelationship(
    id: 'oyo-nupe-frontier-contact',
    fromPolityId: 'oyo-polity',
    toPolityId: 'nupe-polity',
    kind: 'frontier-contact',
    description: 'Oyo and Nupe were neighbouring political communities across the Niger frontier; Smith associates Nupe pressure with the later sixteenth-century abandonment of Oyo-Ile.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965', 'mason2014'],
    validFromYear: 1500,
    validToYear: 1600,
    dateNote: 'The specific Oyo-Ile abandonment episode is dated tentatively around 1535 by Smith; do not simulate it as already completed in 1500.',
  ),
  HistoricalRelationship(
    id: 'benin-independent-neighbour',
    fromPolityId: 'benin-polity',
    toPolityId: 'ile-ife-polity',
    kind: 'regional-neighbourhood',
    description: 'Benin and Yoruba-speaking polities formed part of the connected forest and savanna worlds of the wider region; no specific 1500 alliance or subordination is asserted here.',
    confidence: EvidenceConfidence.low,
    sourceIds: ['artInstituteBenin', 'ogunnaike2022'],
    validFromYear: 1400,
    validToYear: 1600,
  ),
];

/// Basic integrity checks used by tests and future content import tooling.
List<String> validateHistoricalWorldData() {
  final errors = <String>[];
  for (final claim in historicalClaims) {
    if (claim.sourceIds.isEmpty) errors.add('Claim ${claim.id} has no sources');
    for (final sourceId in claim.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) {
        errors.add('Claim ${claim.id} references missing source $sourceId');
      }
    }
    if (claim.validFromYear != null &&
        claim.validToYear != null &&
        claim.validFromYear! > claim.validToYear!) {
      errors.add('Claim ${claim.id} has an inverted date range');
    }
  }
  for (final settlement in historicalSettlements1500) {
    if (settlement.latitude < -90 || settlement.latitude > 90 ||
        settlement.longitude < -180 || settlement.longitude > 180) {
      errors.add('Settlement ${settlement.id} has invalid coordinates');
    }
    for (final sourceId in settlement.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) {
        errors.add('Settlement ${settlement.id} references missing source $sourceId');
      }
    }
  }
  for (final settlementId in oyoPolity1500.settlementIds) {
    if (!historicalSettlements1500.any((settlement) => settlement.id == settlementId)) {
      errors.add('Polity ${oyoPolity1500.id} references missing settlement $settlementId');
    }
  }
  for (final claimId in oyoPolity1500.claimIds) {
    if (!historicalClaims.any((claim) => claim.id == claimId)) {
      errors.add('Polity ${oyoPolity1500.id} references missing claim $claimId');
    }
  }
  for (final sourceId in oyoPolity1500.sourceIds) {
    if (!historicalSources.containsKey(sourceId)) {
      errors.add('Polity ${oyoPolity1500.id} references missing source $sourceId');
    }
  }
  for (final polity in [beninPolity1500, ileIfePolity1500, nupePolity1500]) {
    if (polity.snapshotYear != 1500) errors.add('Polity ${polity.id} must be dated 1500');
    for (final sourceId in polity.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) errors.add('Polity ${polity.id} references missing source $sourceId');
    }
    for (final claimId in polity.claimIds) {
      if (!historicalClaims.any((claim) => claim.id == claimId)) errors.add('Polity ${polity.id} references missing claim $claimId');
    }
    for (final settlementId in polity.settlementIds) {
      if (!historicalSettlements1500.any((settlement) => settlement.id == settlementId)) errors.add('Polity ${polity.id} references missing settlement $settlementId');
    }
  }
  for (final relationship in historicalRelationships1500) {
    for (final sourceId in relationship.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) errors.add('Relationship ${relationship.id} references missing source $sourceId');
    }
    if (relationship.validFromYear != null && relationship.validToYear != null && relationship.validFromYear! > relationship.validToYear!) {
      errors.add('Relationship ${relationship.id} has an inverted date range');
    }
  }
  if (oyoPolity1500.snapshotYear != 1500) {
    errors.add('Oyo showcase snapshot must be dated 1500');
  }
  if (oyoPolity1500.territoryGeoJsonAsset != null) {
    errors.add('Oyo boundary must not be asserted without reviewed geometry');
  }
  return errors;
}


/// A documented historical individual. Dates are deliberately represented as
/// approximate ranges where the evidence does not support exact reign years.
class HistoricalPersonRecord {
  const HistoricalPersonRecord({
    required this.id,
    required this.name,
    required this.title,
    required this.polityId,
    required this.periodLabel,
    required this.biography,
    required this.confidence,
    required this.sourceIds,
    this.activeFromYear,
    this.activeToYear,
    this.relationshipNote,
    this.uncertaintyNote,
  });

  final String id;
  final String name;
  final String title;
  final String polityId;
  final String periodLabel;
  final String biography;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final int? activeFromYear;
  final int? activeToYear;
  final String? relationshipNote;
  final String? uncertaintyNote;
}

/// Dynastic institutions are kept separate from the list of individuals.
/// A dynasty record does not imply that every link in its family tree is known.
class HistoricalDynastyRecord {
  const HistoricalDynastyRecord({
    required this.id,
    required this.name,
    required this.polityId,
    required this.summary,
    required this.successionNote,
    required this.confidence,
    required this.sourceIds,
    this.memberPersonIds = const [],
  });

  final String id;
  final String name;
  final String polityId;
  final String summary;
  final String successionNote;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final List<String> memberPersonIds;
}

class HistoricalSuccessionRecord {
  const HistoricalSuccessionRecord({
    required this.id,
    required this.predecessorPersonId,
    required this.successorPersonId,
    required this.relationship,
    required this.dateLabel,
    required this.confidence,
    required this.sourceIds,
    required this.note,
  });

  final String id;
  final String predecessorPersonId;
  final String successorPersonId;
  final String relationship;
  final String dateLabel;
  final EvidenceConfidence confidence;
  final List<String> sourceIds;
  final String note;
}

/// Source-backed people available to the 1500 start-date directory.
/// Onigbogi's date window is a historical context window, not a precise reign.
const historicalPeople1500 = <HistoricalPersonRecord>[
  HistoricalPersonRecord(
    id: 'oyo-onigbogi',
    name: 'Onigbogi',
    title: 'Alaafin of Oyo',
    polityId: 'oyo-polity',
    periodLabel: 'Early 16th century · exact reign dates uncertain',
    activeFromYear: 1500,
    activeToYear: 1535,
    biography: 'Onigbogi is identified by Robert Smith as the Alaafin during the early-sixteenth-century period associated with Oyo-Ile’s later abandonment. Smith’s chronology is tentative and based substantially on Yoruba oral traditions. The record therefore identifies the ruler without assigning a precise accession year or a complete reign.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965'],
    uncertaintyNote: 'The year 1535 is Smith’s proposed date for the abandonment of Oyo-Ile, not a securely established death or end-of-reign date for Onigbogi.',
  ),
  HistoricalPersonRecord(
    id: 'benin-ozolua',
    name: 'Ozolua',
    title: 'Oba of Benin',
    polityId: 'benin-polity',
    periodLabel: 'Reign began c. 1481; end date disputed (c. 1504 or c. 1516)',
    activeFromYear: 1481,
    activeToYear: 1516,
    biography: 'Ozolua was a major Oba associated with Benin’s political expansion and was the ruler around the 1500 campaign start. Museum chronologies place his reign at approximately 1481–1504. A later peer-reviewed study instead argues that he died around 1516, after which Esigie succeeded him.',
    confidence: EvidenceConfidence.disputed,
    sourceIds: ['artInstituteBenin', 'cambridgeBeninMAA', 'beninPortugueseRelations2021'],
    relationshipNote: 'Father of Esigie. The date of Esigie’s succession is disputed.',
    uncertaintyNote: 'Do not remove Ozolua from the 1500 start. The two competing end-date chronologies, c. 1504 or c. 1516, should remain visible in historical notes and campaign events.',
  ),
  HistoricalPersonRecord(
    id: 'benin-esigie',
    name: 'Esigie',
    title: 'Oba of Benin',
    polityId: 'benin-polity',
    periodLabel: 'Succeeded Ozolua c. 1504 or c. 1516 (disputed)',
    activeFromYear: 1504,
    activeToYear: 1550,
    biography: 'Esigie was the son and successor of Ozolua. Museum chronologies commonly place his accession around 1504; a later peer-reviewed study instead places the succession around 1516. His reign is associated with diplomatic relations with the Portuguese and major developments in court art and institutions.',
    confidence: EvidenceConfidence.disputed,
    sourceIds: ['cambridgeBeninMAA', 'artInstituteBenin', 'beninPortugueseRelations2021'],
    relationshipNote: 'Son and successor of Ozolua; exact accession date disputed.',
    uncertaintyNote: 'A year-based snapshot should not treat 1504 as certain. Use the alternative 1516 chronology in the campaign timeline where appropriate.',
  ),
];

const historicalDynasties1500 = <HistoricalDynastyRecord>[
  HistoricalDynastyRecord(
    id: 'oyo-royal-house',
    name: 'Oyo royal house',
    polityId: 'oyo-polity',
    summary: 'The Alaafin institution and its royal lineages formed the ruling house of Oyo. Robert Smith discusses two branches of the royal house in the later Igboho-period traditions.',
    successionNote: 'The early succession sequence is not complete or securely dated. This record does not invent a parent-child tree or assign unverified predecessors and heirs to Onigbogi.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['smith1965'],
    memberPersonIds: ['oyo-onigbogi'],
  ),
  HistoricalDynastyRecord(
    id: 'benin-oba-line',
    name: 'Benin Oba royal line',
    polityId: 'benin-polity',
    summary: 'The Oba institution was the hereditary kingship at the centre of the Kingdom of Benin. Ozolua and his son Esigie are included here because the University of Cambridge museum resource explicitly records their father-son succession.',
    successionNote: 'Only the documented Ozolua → Esigie link is shown in this initial dataset. Other family links and the wider genealogy are not inferred.',
    confidence: EvidenceConfidence.medium,
    sourceIds: ['cambridgeBeninMAA', 'artInstituteBenin'],
    memberPersonIds: ['benin-ozolua', 'benin-esigie'],
  ),
];

const historicalSuccessions1500 = <HistoricalSuccessionRecord>[
  HistoricalSuccessionRecord(
    id: 'benin-ozolua-to-esigie',
    predecessorPersonId: 'benin-ozolua',
    successorPersonId: 'benin-esigie',
    relationship: 'Father and son; royal succession',
    dateLabel: 'c. 1504 or c. 1516 (disputed)',
    confidence: EvidenceConfidence.disputed,
    sourceIds: ['cambridgeBeninMAA', 'artInstituteBenin', 'beninPortugueseRelations2021'],
    note: 'The father-son relationship is documented. The accession date is disputed: Cambridge and the Art Institute use c.1504, while a 2021 peer-reviewed study argues that Ozolua died in c.1516 and was then succeeded by Esigie. The campaign must preserve both chronologies.',
  ),
];

List<HistoricalPersonRecord> historicalPeopleAtYear(int year) =>
    historicalPeople1500.where((person) =>
      (person.activeFromYear == null || person.activeFromYear! <= year) &&
      (person.activeToYear == null || person.activeToYear! >= year)
    ).toList(growable: false);

/// Integrity checks for source-backed people, dynasties and succession links.
List<String> validateHistoricalPeopleAndDynasties() {
  final errors = <String>[];
  final personIds = historicalPeople1500.map((person) => person.id).toSet();
  final dynastyIds = historicalDynasties1500.map((dynasty) => dynasty.id).toSet();

  if (personIds.length != historicalPeople1500.length) {
    errors.add('Historical people contain duplicate IDs');
  }
  if (dynastyIds.length != historicalDynasties1500.length) {
    errors.add('Historical dynasties contain duplicate IDs');
  }
  for (final person in historicalPeople1500) {
    if (person.sourceIds.isEmpty) errors.add('Person ${person.id} has no sources');
    for (final sourceId in person.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) {
        errors.add('Person ${person.id} references missing source $sourceId');
      }
    }
    if (person.activeFromYear != null && person.activeToYear != null &&
        person.activeFromYear! > person.activeToYear!) {
      errors.add('Person ${person.id} has an inverted date range');
    }
  }
  for (final dynasty in historicalDynasties1500) {
    if (dynasty.sourceIds.isEmpty) errors.add('Dynasty ${dynasty.id} has no sources');
    for (final sourceId in dynasty.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) {
        errors.add('Dynasty ${dynasty.id} references missing source $sourceId');
      }
    }
    for (final personId in dynasty.memberPersonIds) {
      if (!personIds.contains(personId)) {
        errors.add('Dynasty ${dynasty.id} references missing person $personId');
      }
    }
  }
  for (final succession in historicalSuccessions1500) {
    if (!personIds.contains(succession.predecessorPersonId)) {
      errors.add('Succession ${succession.id} references missing predecessor');
    }
    if (!personIds.contains(succession.successorPersonId)) {
      errors.add('Succession ${succession.id} references missing successor');
    }
    if (succession.sourceIds.isEmpty) {
      errors.add('Succession ${succession.id} has no sources');
    }
    for (final sourceId in succession.sourceIds) {
      if (!historicalSources.containsKey(sourceId)) {
        errors.add('Succession ${succession.id} references missing source $sourceId');
      }
    }
  }
  return errors;
}
