import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/features/world_map/data/historical_atlas_1500.dart';
import 'package:african_empires/features/world_map/data/historical_world_1500.dart';

void main() {
  group('Historical world data for 1500 AD', () {
    test('person identifiers and tenure identifiers are unique', () {
      expect(historicalPeople1500.map((p) => p.id).toSet().length,
          historicalPeople1500.length);
      expect(rulerTenures1500.map((t) => t.id).toSet().length,
          rulerTenures1500.length);
    });

    test('every ruler tenure points to an existing person and polity', () {
      final people = historicalPeople1500.map((p) => p.id).toSet();
      final polities = atlas1500Polities.map((p) => p.id).toSet();
      for (final tenure in rulerTenures1500) {
        expect(people, contains(tenure.personId));
        expect(polities, contains(tenure.polityId));
        expect(tenure.title, isNotEmpty);
        expect(tenure.dateNote, isNotEmpty);
        expect(tenure.sourceIds, isNotEmpty);
      }
    });

    test('date query returns the expected verified and provisional rulers', () {
      final songhai = rulerTenuresForPolity('songhai', 1500);
      expect(songhai, hasLength(1));
      expect(personById(songhai.single.personId)?.primaryName,
          'Askia Muhammad I');

      final oyo = rulerTenuresForPolity('oyo', 1500);
      expect(oyo, hasLength(1));
      expect(oyo.single.confidence, AtlasConfidence.disputed);
      expect(personById(oyo.single.personId)?.primaryName, 'Onigbogi');
    });

    test('no ruler is fabricated for polities with unverified chronology', () {
      expect(rulerTenuresForPolity('mali', 1500), isEmpty);
      expect(rulerTenuresForPolity('hausa', 1500), isEmpty);
      expect(rulerTenuresForPolity('swahili_city_states', 1500), isEmpty);
    });

    test('settlement IDs are unique and all records have provenance', () {
      expect(historicalSettlements1500.map((s) => s.id).toSet().length,
          historicalSettlements1500.length);
      for (final settlement in historicalSettlements1500) {
        expect(settlement.names, isNotEmpty);
        expect(settlement.location.latitude, inInclusiveRange(-90, 90));
        expect(settlement.location.longitude, inInclusiveRange(-180, 180));
        expect(settlement.note, isNotEmpty);
        expect(settlement.sourceIds, isNotEmpty);
        expect(settlement.polityIds, isNotEmpty);
      }
    });

    test('settlement polity links resolve to known polity records', () {
      final polityIds = atlas1500Polities.map((p) => p.id).toSet();
      for (final settlement in historicalSettlements1500) {
        for (final polityId in settlement.polityIds) {
          expect(polityIds, contains(polityId));
        }
      }
    });

    test('settlements can be filtered by historical year', () {
      expect(settlementsForYear(1500), isNotEmpty);
      expect(settlementsForYear(1500).length,
          historicalSettlements1500.length);
    });

    test('territory types and date ranges are explicit', () {
      expect(historicalTerritories1500, isNotEmpty);
      for (final territory in historicalTerritories1500) {
        expect(atlas1500Polities.map((p) => p.id), contains(territory.polityId));
        expect(territory.description, isNotEmpty);
        expect(territory.sourceIds, isNotEmpty);
        expect(territory.appliesTo(1500), isTrue);
      }
      final oyo = historicalTerritories1500
          .where((t) => t.polityId == 'oyo')
          .toList();
      expect(oyo.any((t) => t.kind == TerritoryKind.core), isTrue);
      expect(oyo.any((t) => t.kind == TerritoryKind.influence), isTrue);
    });

    test('Oyo remains a provisional early kingdom in 1500', () {
      final oyo = historicalSettlements1500.singleWhere(
          (settlement) => settlement.id == 'oyo_ile');
      expect(oyo.displayName, 'Oyo-Ile');
      expect(oyo.locationConfidence, AtlasConfidence.probable);
      final tenure = rulerTenuresForPolity('oyo', 1500).single;
      expect(tenure.confidence, AtlasConfidence.disputed);
      expect(tenure.startYear, isNull);
      expect(tenure.endYear, isNull);
    });
  });
}
