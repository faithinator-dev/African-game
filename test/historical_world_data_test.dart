import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/data/historical_world_data.dart';

void main() {
  group('Historical world data provenance', () {
    test('all claims and settlements resolve their source references', () {
      expect(validateHistoricalWorldData(), isEmpty);
    });

    test('Oyo snapshot is explicitly dated 1500 and does not invent borders', () {
      expect(oyoPolity1500.snapshotYear, 1500);
      expect(oyoPolity1500.territoryGeoJsonAsset, isNull);
      expect(oyoPolity1500.boundaryNote, contains('No verified 1500'));
    });

    test('later Igboho capital is not incorrectly included in the 1500 settlement list', () {
      expect(historicalSettlements1500.any((s) => s.id == 'igboho'), isFalse);
      expect(historicalClaims.singleWhere((c) => c.id == 'igboho-founded-c1555').validFromYear, 1555);
    });

    test('the later imperial peak is not projected backwards to 1500', () {
      expect(oyoPolity1500.statusNote, contains('Do not portray it as the later'));
      expect(historicalClaims.singleWhere((c) => c.id == 'oyo-empire-later-rise').validFromYear, 1600);
    });

    test('regional 1500 records include Benin and Ile-Ife without invented borders', () {
      expect(beninPolity1500.snapshotYear, 1500);
      expect(beninPolity1500.rulerName, 'Ozolua');
      expect(beninPolity1500.territoryGeoJsonAsset, isNull);
      expect(ileIfePolity1500.statusNote, contains('does not imply Oyo sovereignty'));
    });

    test('Nupe origin tradition remains explicitly contested', () {
      final claim = historicalClaims.singleWhere((c) => c.id == 'nupe-tsoede-tradition-contested');
      expect(claim.confidence, EvidenceConfidence.disputed);
      expect(claim.dateNote, contains('contested tradition'));
      expect(nupePolity1500.confidence, EvidenceConfidence.disputed);
      expect(nupePolity1500.capitalSettlementId, 'not-established');
    });

    test('regional relationships carry provenance and time limits', () {
      expect(historicalRelationships1500, isNotEmpty);
      expect(historicalRelationships1500.every((r) => r.sourceIds.isNotEmpty), isTrue);
      expect(historicalRelationships1500.any((r) => r.id == 'oyo-nupe-frontier-contact'), isTrue);
    });

    test('settlement coordinates are within valid geographic ranges', () {
      for (final settlement in historicalSettlements1500) {
        expect(settlement.latitude, inInclusiveRange(-90, 90));
        expect(settlement.longitude, inInclusiveRange(-180, 180));
      }
    });

    test('historical people and dynasties resolve every source and relationship', () {
      expect(validateHistoricalPeopleAndDynasties(), isEmpty);
      expect(historicalPeople1500.map((person) => person.id).toSet().length,
          historicalPeople1500.length);
      expect(historicalDynasties1500.every((dynasty) =>
          dynasty.memberPersonIds.every((id) =>
              historicalPeople1500.any((person) => person.id == id))), isTrue);
    });

    test('Oyo Onigbogi profile preserves uncertainty around the chronology', () {
      final onigbogi = historicalPeople1500.singleWhere(
          (person) => person.id == 'oyo-onigbogi');
      expect(onigbogi.name, 'Onigbogi');
      expect(onigbogi.title, contains('Alaafin'));
      expect(onigbogi.uncertaintyNote, contains('not a securely established'));
      expect(onigbogi.confidence, EvidenceConfidence.medium);
    });

    test('Benin succession records Ozolua as Esigies father and predecessor', () {
      final succession = historicalSuccessions1500.single;
      expect(succession.predecessorPersonId, 'benin-ozolua');
      expect(succession.successorPersonId, 'benin-esigie');
      expect(succession.dateLabel, contains('c. 1504'));
      expect(succession.dateLabel, contains('c. 1516'));
      expect(succession.confidence, EvidenceConfidence.disputed);
      expect(succession.sourceIds, contains('beninPortugueseRelations2021'));
    });


    test('Benin 1500 snapshot identifies its court and guild institutions', () {
      expect(beninPolity1500.institutions, contains('Oba-centred hereditary kingship and royal court'));
      expect(beninPolity1500.institutions, contains('Specialist occupational guild traditions serving palace and city life'));
      expect(beninPolity1500.territoryGeoJsonAsset, isNull);
    });

    test('Benin succession chronology preserves competing scholarly dates', () {
      final claim = historicalClaims.singleWhere((c) => c.id == 'benin-ozolua-c1500');
      expect(claim.confidence, EvidenceConfidence.disputed);
      expect(claim.validFromYear, 1481);
      expect(claim.validToYear, 1516);
      expect(claim.sourceIds, contains('beninPortugueseRelations2021'));
      final ozolua = historicalPeople1500.singleWhere((p) => p.id == 'benin-ozolua');
      expect(ozolua.activeToYear, 1516);
      expect(ozolua.uncertaintyNote, contains('c. 1504 or c. 1516'));
      final esigie = historicalPeople1500.singleWhere((p) => p.id == 'benin-esigie');
      expect(esigie.activeFromYear, 1504);
      expect(esigie.confidence, EvidenceConfidence.disputed);
    });
    test('year filter excludes Esigie from the 1500 reigning-person snapshot', () {
      final people = historicalPeopleAtYear(1500);
      expect(people.any((person) => person.id == 'benin-ozolua'), isTrue);
      expect(people.any((person) => person.id == 'oyo-onigbogi'), isTrue);
      expect(people.any((person) => person.id == 'benin-esigie'), isFalse);
      expect(historicalPeopleAtYear(1510)
          .any((person) => person.id == 'benin-esigie'), isTrue);
    });
  });
}
