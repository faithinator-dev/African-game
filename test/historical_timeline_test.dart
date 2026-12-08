import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/features/world_map/data/historical_timeline.dart';

void main() {
  group('Historical timeline', () {
    const timeline = HistoricalTimeline();
    test('starts at the first researched snapshot', () {
      expect(timeline.initialYear, 1500);
      expect(timeline.hasVerifiedSnapshot(1500), isTrue);
      expect(timeline.hasVerifiedSnapshot(1499), isFalse);
    });
    test('unsupported years are not advertised as verified', () {
      expect(timeline.coverageFor(1600), isNull);
      expect(timeline.hasVerifiedSnapshot(1600), isFalse);
    });
    test('requested years are clamped to the supported range', () {
      expect(timeline.clampYear(900), timeline.minimumYear);
      expect(timeline.clampYear(1900), timeline.maximumYear);
      expect(timeline.clampYear(1500), 1500);
    });
    test('unknown bounds do not invent date precision', () {
      const uncertain = HistoricalYearRange(startYear: null, endYear: null);
      expect(uncertain.contains(1500), isFalse);
      expect(uncertain.isBounded, isFalse);
    });
    test('political geometry is versioned by year', () {
      final geometry = historicalGeometryForYear(1500);
      expect(geometry, isNotEmpty);
      expect(geometry.every((item) => item.validity.isBounded), isTrue);
      expect(geometry.every((item) => item.appliesTo(1500)), isTrue);
      expect(geometry.every((item) => item.points.length >= 3), isTrue);
      expect(historicalGeometryForYear(1499), isEmpty);
      expect(historicalGeometryForYear(1501), isEmpty);
    });
  });
}
