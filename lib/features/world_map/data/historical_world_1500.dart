import 'package:latlong2/latlong.dart';

import 'historical_atlas_1500.dart';

/// A person is independent of the office they held. One person may hold
/// multiple offices or rule more than one polity across different periods.
class HistoricalPerson {
  const HistoricalPerson({
    required this.id,
    required this.primaryName,
    required this.nameVariants,
    required this.description,
    required this.confidence,
    required this.sourceIds,
  });

  final String id;
  final String primaryName;
  final List<String> nameVariants;
  final String description;
  final AtlasConfidence confidence;
  final List<String> sourceIds;
}

/// A time-bounded relationship between a person, an office and a polity.
/// Null bounds mean the evidence does not establish a safe bound.
class RulerTenure {
  const RulerTenure({
    required this.id,
    required this.personId,
    required this.polityId,
    required this.title,
    required this.startYear,
    required this.endYear,
    required this.dateNote,
    required this.confidence,
    required this.sourceIds,
  });

  final String id;
  final String personId;
  final String polityId;
  final String title;
  final int? startYear;
  final int? endYear;
  final String dateNote;
  final AtlasConfidence confidence;
  final List<String> sourceIds;

  bool includesYear(int year) =>
      (startYear == null || year >= startYear!) &&
      (endYear == null || year <= endYear!);
}

enum SettlementKind {
  capital,
  royalCentre,
  regionalCentre,
  commercialCentre,
  religiousCentre,
  craftCentre,
  coastalPort,
  village,
  archaeologicalSite,
  uncertain,
}

String settlementKindLabel(SettlementKind kind) => switch (kind) {
  SettlementKind.capital => 'Capital / principal city',
  SettlementKind.royalCentre => 'Royal centre',
  SettlementKind.regionalCentre => 'Regional centre',
  SettlementKind.commercialCentre => 'Commercial centre',
  SettlementKind.religiousCentre => 'Religious centre',
  SettlementKind.craftCentre => 'Craft centre',
  SettlementKind.coastalPort => 'Coastal / port city',
  SettlementKind.village => 'Village / local settlement',
  SettlementKind.archaeologicalSite => 'Archaeological site',
  SettlementKind.uncertain => 'Location uncertain',
};

class HistoricalSettlement {
  const HistoricalSettlement({
    required this.id,
    required this.names,
    required this.kind,
    required this.location,
    required this.activeFrom,
    required this.activeTo,
    required this.polityIds,
    required this.note,
    required this.locationConfidence,
    required this.sourceIds,
  });

  final String id;
  final List<String> names;
  final SettlementKind kind;
  final LatLng location;
  final int? activeFrom;
  final int? activeTo;
  final List<String> polityIds;
  final String note;
  final AtlasConfidence locationConfidence;
  final List<String> sourceIds;

  String get displayName => names.first;
  bool existsInYear(int year) =>
      (activeFrom == null || year >= activeFrom!) &&
      (activeTo == null || year <= activeTo!);
}

/// Geometry is deliberately typed: a core, tributary relationship, contested
/// zone and broad influence area must never be presented as interchangeable.
enum TerritoryKind { core, administered, tributary, contested, influence }

String territoryKindLabel(TerritoryKind kind) => switch (kind) {
  TerritoryKind.core => 'Political core',
  TerritoryKind.administered => 'Administered area',
  TerritoryKind.tributary => 'Tributary relationship',
  TerritoryKind.contested => 'Contested area',
  TerritoryKind.influence => 'Influence zone (approximate)',
};

class HistoricalTerritory {
  const HistoricalTerritory({
    required this.id,
    required this.polityId,
    required this.kind,
    required this.validFrom,
    required this.validTo,
    required this.confidence,
    required this.description,
    required this.sourceIds,
  });

  final String id;
  final String polityId;
  final TerritoryKind kind;
  final int? validFrom;
  final int? validTo;
  final AtlasConfidence confidence;
  final String description;
  final List<String> sourceIds;

  bool appliesTo(int year) =>
      (validFrom == null || year >= validFrom!) &&
      (validTo == null || year <= validTo!);
}

const historicalPeople1500 = <HistoricalPerson>[
  HistoricalPerson(
    id: 'askia_muhammad_i',
    primaryName: 'Askia Muhammad I',
    nameVariants: ['Muhammad Ture', 'Askia the Great'],
    description: 'Songhai ruler whose reign began in 1493. The atlas uses the title Askia.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_songhay'],
  ),
  HistoricalPerson(
    id: 'nzinga_a_nkuwu',
    primaryName: 'Nzinga a Nkuwu',
    nameVariants: ['João I (baptismal name)'],
    description: 'Manikongo whose reign extended into the opening years of the sixteenth century.',
    confidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_equatorial_angola'],
  ),
  HistoricalPerson(
    id: 'naod',
    primaryName: 'Na’od',
    nameVariants: ['Nāʾod'],
    description: 'Emperor of Ethiopia, reigning from 1494 to 1508.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_horn'],
  ),
  HistoricalPerson(
    id: 'muhammad_al_shaykh_wattasid',
    primaryName: 'Muhammad al-Shaykh',
    nameVariants: ['Abu Abd Allah al-Shaykh Muhammad ibn Yahya'],
    description: 'Wattasid ruler of Morocco during the final decades of the fifteenth century and opening years of the sixteenth.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_maghrib'],
  ),
  HistoricalPerson(
    id: 'ozolua',
    primaryName: 'Ozolua',
    nameVariants: ['Ozolua the Conqueror'],
    description: 'Oba of Benin commonly placed around the late fifteenth and early sixteenth centuries; precise regnal dates vary.',
    confidence: AtlasConfidence.disputed,
    sourceIds: ['unesco1984_volta_cameroon'],
  ),
  HistoricalPerson(
    id: 'onigbogi',
    primaryName: 'Onigbogi',
    nameVariants: [],
    description: 'A traditional early Oyo Alaafin. His placement around 1500 is provisional and the early Oyo chronology remains debated.',
    confidence: AtlasConfidence.disputed,
    sourceIds: ['smith1965', 'agiri2014', 'falolaheaton2008'],
  ),
];

const rulerTenures1500 = <RulerTenure>[
  RulerTenure(
    id: 'tenure_songhai_askia_muhammad',
    personId: 'askia_muhammad_i',
    polityId: 'songhai',
    title: 'Askia',
    startYear: 1493,
    endYear: 1528,
    dateNote: 'Reign dates commonly given as 1493–1528.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_songhay'],
  ),
  RulerTenure(
    id: 'tenure_kongo_nzinga_a_nkuwu',
    personId: 'nzinga_a_nkuwu',
    polityId: 'kongo',
    title: 'Manikongo',
    startYear: null,
    endYear: 1509,
    dateNote: 'The reign began before 1500; the exact accession year is not asserted here.',
    confidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_equatorial_angola'],
  ),
  RulerTenure(
    id: 'tenure_ethiopia_naod',
    personId: 'naod',
    polityId: 'ethiopia',
    title: 'Negusä Nägäst',
    startYear: 1494,
    endYear: 1508,
    dateNote: 'Reign dates commonly given as 1494–1508.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_horn'],
  ),
  RulerTenure(
    id: 'tenure_wattasid_muhammad',
    personId: 'muhammad_al_shaykh_wattasid',
    polityId: 'wattasid',
    title: 'Sultan',
    startYear: 1472,
    endYear: 1505,
    dateNote: 'Wattasid ruler from 1472 to 1505.',
    confidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_maghrib'],
  ),
  RulerTenure(
    id: 'tenure_benin_ozolua',
    personId: 'ozolua',
    polityId: 'benin',
    title: 'Oba',
    startYear: null,
    endYear: null,
    dateNote: 'Often associated with the late fifteenth and early sixteenth centuries; exact bounds remain disputed.',
    confidence: AtlasConfidence.disputed,
    sourceIds: ['unesco1984_volta_cameroon'],
  ),
  RulerTenure(
    id: 'tenure_oyo_onigbogi',
    personId: 'onigbogi',
    polityId: 'oyo',
    title: 'Alaafin',
    startYear: null,
    endYear: null,
    dateNote: 'Traditional attribution for the early sixteenth century; inclusion at the exact year 1500 is provisional.',
    confidence: AtlasConfidence.disputed,
    sourceIds: ['smith1965', 'agiri2014', 'falolaheaton2008'],
  ),
];

const historicalSettlements1500 = <HistoricalSettlement>[
  HistoricalSettlement(
    id: 'oyo_ile',
    names: ['Oyo-Ile', 'Old Oyo'],
    kind: SettlementKind.capital,
    location: LatLng(8.05, 3.55),
    activeFrom: null,
    activeTo: null,
    polityIds: ['oyo'],
    note: 'Early Oyo political centre. The identification and precise archaeological chronology should be reviewed against specialist work; the map point is an approximate locator.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['smith1965', 'agiri2014', 'falolaheaton2008'],
  ),
  HistoricalSettlement(
    id: 'gao',
    names: ['Gao', 'Kawkaw (historical name in some sources)'],
    kind: SettlementKind.capital,
    location: LatLng(16.27, -0.04),
    activeFrom: null,
    activeTo: null,
    polityIds: ['songhai'],
    note: 'Major Niger River city and an important Songhai political centre.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_songhay'],
  ),
  HistoricalSettlement(
    id: 'timbuktu',
    names: ['Timbuktu', 'Tombouctou'],
    kind: SettlementKind.commercialCentre,
    location: LatLng(16.77, -3.01),
    activeFrom: null,
    activeTo: null,
    polityIds: ['songhai'],
    note: 'Major centre of scholarship and trans-Saharan and Niger-region commerce; local institutions and populations had agency beyond the imperial court.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_songhay'],
  ),
  HistoricalSettlement(
    id: 'jenne',
    names: ['Djenné', 'Jenne'],
    kind: SettlementKind.commercialCentre,
    location: LatLng(13.91, -4.55),
    activeFrom: null,
    activeTo: null,
    polityIds: ['songhai', 'mali'],
    note: 'Longstanding inland commercial and urban centre. Political affiliation changed over time and should not be treated as exclusive for every date.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_mali', 'unesco1984_songhay'],
  ),
  HistoricalSettlement(
    id: 'benin_city',
    names: ['Benin City', 'Edo'],
    kind: SettlementKind.capital,
    location: LatLng(6.34, 5.62),
    activeFrom: null,
    activeTo: null,
    polityIds: ['benin'],
    note: 'Royal and urban centre of the Kingdom of Benin.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_volta_cameroon'],
  ),
  HistoricalSettlement(
    id: 'mbanza_kongo',
    names: ['Mbanza Kongo', 'São Salvador (later name)'],
    kind: SettlementKind.capital,
    location: LatLng(-5.55, 14.25),
    activeFrom: null,
    activeTo: null,
    polityIds: ['kongo'],
    note: 'Royal capital of the Kingdom of Kongo. The later Portuguese name should not be used as the primary 1500 label.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_equatorial_angola'],
  ),
  HistoricalSettlement(
    id: 'cairo',
    names: ['Cairo', 'al-Qāhira'],
    kind: SettlementKind.capital,
    location: LatLng(30.04, 31.24),
    activeFrom: null,
    activeTo: null,
    polityIds: ['mamluk'],
    note: 'Capital of the Mamluk Sultanate in Egypt.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_egypt_muslim_world'],
  ),
  HistoricalSettlement(
    id: 'fez',
    names: ['Fez', 'Fes'],
    kind: SettlementKind.capital,
    location: LatLng(34.03, -5.0),
    activeFrom: null,
    activeTo: null,
    polityIds: ['wattasid'],
    note: 'Important Moroccan royal and administrative centre under the Wattasid dynasty.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_maghrib'],
  ),
  HistoricalSettlement(
    id: 'zeila',
    names: ['Zeila', 'Saylac'],
    kind: SettlementKind.coastalPort,
    location: LatLng(11.35, 43.47),
    activeFrom: null,
    activeTo: null,
    polityIds: ['adal'],
    note: 'Historic Red Sea / Gulf of Aden coastal trading port. Its relationship to inland authorities varied.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_horn'],
  ),
  HistoricalSettlement(
    id: 'kilwa',
    names: ['Kilwa Kisiwani', 'Kilwa'],
    kind: SettlementKind.coastalPort,
    location: LatLng(-8.96, 39.52),
    activeFrom: null,
    activeTo: null,
    polityIds: ['swahili_city_states'],
    note: 'Prominent Swahili coastal city-state and Indian Ocean trading centre; not a capital of a unified Swahili state.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_swahili'],
  ),
  HistoricalSettlement(
    id: 'harar',
    names: ['Harar'],
    kind: SettlementKind.regionalCentre,
    location: LatLng(9.31, 42.12),
    activeFrom: null,
    activeTo: null,
    polityIds: ['adal'],
    note: 'Important inland urban and religious centre in the eastern Horn. Political relationships varied across the period.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_horn'],
  ),
  HistoricalSettlement(
    id: 'great_zimbabwe',
    names: ['Great Zimbabwe'],
    kind: SettlementKind.archaeologicalSite,
    location: LatLng(-20.27, 30.93),
    activeFrom: null,
    activeTo: null,
    polityIds: ['mutapa'],
    note: 'Major earlier stone-built centre. It is included as a historical/archaeological site, not asserted to be the Mutapa capital in 1500.',
    locationConfidence: AtlasConfidence.documented,
    sourceIds: ['unesco1984_zambezi_limpopo'],
  ),
  HistoricalSettlement(
    id: 'kano',
    names: ['Kano'],
    kind: SettlementKind.regionalCentre,
    location: LatLng(12.00, 8.52),
    activeFrom: null,
    activeTo: null,
    polityIds: ['hausa'],
    note: 'One of the major Hausa city-states. The record intentionally does not imply one ruler over all Hausaland.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_hausa'],
  ),
  HistoricalSettlement(
    id: 'katsina',
    names: ['Katsina'],
    kind: SettlementKind.regionalCentre,
    location: LatLng(12.99, 7.60),
    activeFrom: null,
    activeTo: null,
    polityIds: ['hausa'],
    note: 'A distinct Hausa political and commercial centre, not a subordinate neighbourhood of a unified Hausaland kingdom.',
    locationConfidence: AtlasConfidence.probable,
    sourceIds: ['unesco1984_hausa'],
  ),
  HistoricalSettlement(
    id: 'niani_region',
    names: ['Niani region (identification debated)'],
    kind: SettlementKind.uncertain,
    location: LatLng(13.27, -8.0),
    activeFrom: null,
    activeTo: null,
    polityIds: ['mali'],
    note: 'A cautious regional locator only. The identification of Niani as the capital and the exact site remain debated.',
    locationConfidence: AtlasConfidence.disputed,
    sourceIds: ['unesco1984_mali'],
  ),
];

const historicalTerritories1500 = <HistoricalTerritory>[
  HistoricalTerritory(id: 'oyo_core_1500', polityId: 'oyo', kind: TerritoryKind.core, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.probable, description: 'Oyo-Ile core locator only. The outline shown in the first atlas is not a verified frontier.', sourceIds: ['smith1965', 'agiri2014', 'falolaheaton2008']),
  HistoricalTerritory(id: 'oyo_influence_1500', polityId: 'oyo', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.reconstructed, description: 'Provisional visual context around the early Oyo centre; not the later Oyo imperial territory.', sourceIds: ['smith1965', 'agiri2014']),
  HistoricalTerritory(id: 'songhai_influence_1500', polityId: 'songhai', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.reconstructed, description: 'Broad Niger and Sahelian influence reconstruction; local authority varied.', sourceIds: ['unesco1984_songhay']),
  HistoricalTerritory(id: 'mali_influence_1500', polityId: 'mali', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.disputed, description: 'Reduced and changing late-Mali sphere; deliberately not represented as a fixed border.', sourceIds: ['unesco1984_mali']),
  HistoricalTerritory(id: 'kongo_influence_1500', polityId: 'kongo', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.reconstructed, description: 'Lower Congo-centred sphere mediated through provinces and local authorities.', sourceIds: ['unesco1984_equatorial_angola']),
  HistoricalTerritory(id: 'ethiopia_influence_1500', polityId: 'ethiopia', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.reconstructed, description: 'Highland-centred imperial sphere; frontier control varied by region.', sourceIds: ['unesco1984_horn']),
  HistoricalTerritory(id: 'benin_influence_1500', polityId: 'benin', kind: TerritoryKind.influence, validFrom: 1500, validTo: 1500, confidence: AtlasConfidence.reconstructed, description: 'Benin City core and a broad, non-surveyed influence area.', sourceIds: ['unesco1984_volta_cameroon']),
];

List<RulerTenure> rulerTenuresForPolity(String polityId, int year) =>
    rulerTenures1500
        .where((tenure) =>
            tenure.polityId == polityId && tenure.includesYear(year))
        .toList(growable: false);

HistoricalPerson? personById(String personId) {
  for (final person in historicalPeople1500) {
    if (person.id == personId) return person;
  }
  return null;
}

List<HistoricalSettlement> settlementsForYear(int year) =>
    historicalSettlements1500
        .where((settlement) => settlement.existsInYear(year))
        .toList(growable: false);
