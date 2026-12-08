import 'package:latlong2/latlong.dart';

import 'historical_atlas_1500.dart';

class HistoricalYearRange {
  const HistoricalYearRange({required this.startYear, required this.endYear});
  final int? startYear;
  final int? endYear;
  bool contains(int year) => (startYear == null || year >= startYear!) && (endYear == null || year <= endYear!);
  bool get isBounded => startYear != null && endYear != null;
}

class HistoricalSnapshotCoverage {
  const HistoricalSnapshotCoverage({required this.year, required this.region, required this.description, required this.recordCount});
  final int year;
  final String region;
  final String description;
  final int recordCount;
}

class HistoricalGeometryRecord {
  const HistoricalGeometryRecord({required this.id, required this.polityId, required this.validity, required this.kind, required this.points, required this.confidence, required this.sourceIds, required this.note});
  final String id;
  final String polityId;
  final HistoricalYearRange validity;
  final String kind;
  final List<LatLng> points;
  final AtlasConfidence confidence;
  final List<String> sourceIds;
  final String note;
  bool appliesTo(int year) => validity.contains(year);
}

/// Existing 1500 polygons are broad influence reconstructions, not surveyed borders.
/// Each geometry is versioned and only published for the researched snapshot.
List<HistoricalGeometryRecord> historicalGeometryForYear(int year) {
  if (year != 1500) return const [];
  return atlas1500Polities.map((polity) => HistoricalGeometryRecord(
    id: '\u0024{polity.id}_influence_1500',
    polityId: polity.id,
    validity: const HistoricalYearRange(startYear: 1500, endYear: 1500),
    kind: 'influence',
    points: polity.zone,
    confidence: polity.confidence,
    sourceIds: polity.sourceIds,
    note: 'Approximate influence zone for map orientation; not a surveyed or legally bounded frontier.',
  )).toList(growable: false);
}

class HistoricalTimeline {
  const HistoricalTimeline({this.minimumYear = 1000, this.maximumYear = 1800, this.initialYear = 1500, this.coverage = const [
    HistoricalSnapshotCoverage(year: 1500, region: 'Africa', description: 'Curated starter atlas; coverage is selective and uneven.', recordCount: 15),
  ]});
  final int minimumYear;
  final int maximumYear;
  final int initialYear;
  final List<HistoricalSnapshotCoverage> coverage;
  int clampYear(int year) => year.clamp(minimumYear, maximumYear);
  HistoricalSnapshotCoverage? coverageFor(int year) {
    for (final snapshot in coverage) { if (snapshot.year == year) return snapshot; }
    return null;
  }
  bool hasVerifiedSnapshot(int year) => coverageFor(year) != null;
}
