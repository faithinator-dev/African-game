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

    test('does not mistake an unsupported year for a verified snapshot', () {
      expect(timeline.coverageFor(1600), isNull);
      expect(timeline.hasVerifiedSnapshot(1600), isFalse);
    });

    test('clamps requested years to the supported timeline range', () {
      expect(timeline.clampYear(900), timeline.minimumYear);
      expect(timeline.clampYear(1900), timeline.maximumYear);
      expect(timeline.clampYear(1500), 1500);
    });

    test('unknown range bounds remain open without inventing precision', () {
      const uncertain = HistoricalYearRange(startYear: null, endYear: null);
      expect(uncertain.contains(1500), isTrue);
      expect(uncertain.isBounded, isFalse);
    });
  });
}
