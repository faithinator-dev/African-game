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
  if (oyoPolity1500.snapshotYear != 1500) {
    errors.add('Oyo showcase snapshot must be dated 1500');
  }
  if (oyoPolity1500.territoryGeoJsonAsset != null) {
    errors.add('Oyo boundary must not be asserted without reviewed geometry');
  }
  return errors;
}
