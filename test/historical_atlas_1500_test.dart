import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/features/world_map/data/historical_atlas_1500.dart';

void main() {
  group('1500 historical atlas seed data', () {
    test('contains a continent-wide starter set of polity records', () {
      expect(atlas1500Polities.length, greaterThanOrEqualTo(10));
      expect(atlas1500Polities.map((p) => p.id).toSet().length,
          atlas1500Polities.length);
    });

    test('every polity has a centre, territory note and source identifiers', () {
      for (final polity in atlas1500Polities) {
        expect(polity.centre.latitude, inInclusiveRange(-90, 90));
        expect(polity.centre.longitude, inInclusiveRange(-180, 180));
        expect(polity.zone.length, greaterThanOrEqualTo(3));
        expect(polity.territoryNote, isNotEmpty);
        expect(polity.sourceIds, isNotEmpty);
      }
    });

    test('Oyo is represented as an early kingdom, not the later empire', () {
      final oyo = atlas1500Polities.singleWhere((p) => p.id == 'oyo');
      expect(oyo.name, 'Oyo Kingdom');
      expect(oyo.ruler, 'Onigbogi');
      expect(oyo.rulerConfidence, AtlasConfidence.disputed);
      expect(oyo.territoryNote, contains('later seventeenth'));
    });

    test('multi-polity societies are not assigned one fictional monarch', () {
      final hausa = atlas1500Polities.singleWhere((p) => p.id == 'hausa');
      final swahili =
          atlas1500Polities.singleWhere((p) => p.id == 'swahili_city_states');
      expect(hausa.ruler, isNull);
      expect(swahili.ruler, isNull);
    });

    test('society markers are separate from political entities', () {
      expect(atlas1500Societies, isNotEmpty);
      expect(
        atlas1500Societies.map((s) => s.name).toSet().length,
        atlas1500Societies.length,
      );
    });
  });
}
