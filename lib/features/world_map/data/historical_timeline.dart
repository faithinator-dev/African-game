/// Timeline primitives for historical atlas snapshots.
/// Unknown date bounds are not treated as proof of continuous existence.
class HistoricalYearRange {
  const HistoricalYearRange({required this.startYear, required this.endYear});
  final int? startYear;
  final int? endYear;

  bool contains(int year) =>
      (startYear == null || year >= startYear!) &&
      (endYear == null || year <= endYear!);

  bool get isBounded => startYear != null && endYear != null;
}

class HistoricalSnapshotCoverage {
  const HistoricalSnapshotCoverage({
    required this.year,
    required this.region,
    required this.description,
    required this.recordCount,
  });
  final int year;
  final String region;
  final String description;
  final int recordCount;
}

/// The first release deliberately advertises only the researched 1500 snapshot.
/// The UI can scrub a wider chronology, but must not imply missing years are
/// historically complete.
class HistoricalTimeline {
  const HistoricalTimeline({
    this.minimumYear = 1000,
    this.maximumYear = 1800,
    this.initialYear = 1500,
    this.coverage = const [
      HistoricalSnapshotCoverage(
        year: 1500,
        region: 'Africa',
        description: 'Curated starter atlas; coverage is selective and uneven.',
        recordCount: 15,
      ),
    ],
  });

  final int minimumYear;
  final int maximumYear;
  final int initialYear;
  final List<HistoricalSnapshotCoverage> coverage;

  int clampYear(int year) => year.clamp(minimumYear, maximumYear);
  HistoricalSnapshotCoverage? coverageFor(int year) {
    for (final snapshot in coverage) {
      if (snapshot.year == year) return snapshot;
    }
    return null;
  }

  bool hasVerifiedSnapshot(int year) => coverageFor(year) != null;
}
