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

    test('settlement coordinates are within valid geographic ranges', () {
      for (final settlement in historicalSettlements1500) {
        expect(settlement.latitude, inInclusiveRange(-90, 90));
        expect(settlement.longitude, inInclusiveRange(-180, 180));
      }
    });
  });
}
