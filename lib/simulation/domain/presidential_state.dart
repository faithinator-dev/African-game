enum SimulationSpeed { paused, normal, fast, veryFast }

class NationalIndicators {
  const NationalIndicators({
    required this.publicTrust,
    required this.economicGrowth,
    required this.inflation,
    required this.employment,
    required this.serviceQuality,
    required this.institutionalIntegrity,
    required this.regionalBalance,
  });

  final double publicTrust;
  final double economicGrowth;
  final double inflation;
  final double employment;
  final double serviceQuality;
  final double institutionalIntegrity;
  final double regionalBalance;

  NationalIndicators copyWith({
    double? publicTrust,
    double? economicGrowth,
    double? inflation,
    double? employment,
    double? serviceQuality,
    double? institutionalIntegrity,
    double? regionalBalance,
  }) => NationalIndicators(
    publicTrust: publicTrust ?? this.publicTrust,
    economicGrowth: economicGrowth ?? this.economicGrowth,
    inflation: inflation ?? this.inflation,
    employment: employment ?? this.employment,
    serviceQuality: serviceQuality ?? this.serviceQuality,
    institutionalIntegrity: institutionalIntegrity ?? this.institutionalIntegrity,
    regionalBalance: regionalBalance ?? this.regionalBalance,
  );
}

class MinistryState {
  const MinistryState({
    required this.id,
    required this.name,
    required this.minister,
    required this.capacity,
    required this.performance,
  });

  final String id;
  final String name;
  final String minister;
  final double capacity;
  final double performance;
}

class PresidentialReport {
  const PresidentialReport({
    required this.minute,
    required this.title,
    required this.message,
    required this.category,
  });

  final int minute;
  final String title;
  final String message;
  final String category;
}

class PresidentialState {
  PresidentialState({
    required this.countryName,
    required this.presidentName,
    required this.capitalName,
    required this.currencyName,
    required this.day,
    required this.minuteOfDay,
    required this.treasury,
    required this.monthlyRevenue,
    required this.monthlySpending,
    required this.indicators,
    required this.ministries,
    required this.reports,
  });

  final String countryName;
  final String presidentName;
  final String capitalName;
  final String currencyName;
  int day;
  int minuteOfDay;
  double treasury;
  double monthlyRevenue;
  double monthlySpending;
  NationalIndicators indicators;
  final List<MinistryState> ministries;
  final List<PresidentialReport> reports;

  int get totalMinutes => (day - 1) * 1440 + minuteOfDay;
  String get timeLabel {
    final hour = (minuteOfDay ~/ 60).toString().padLeft(2, '0');
    final minute = (minuteOfDay % 60).toString().padLeft(2, '0');
    return 'Day $day · $hour:$minute';
  }

  factory PresidentialState.newRepublic({
    String countryName = 'Republic of Amani',
    String presidentName = 'President',
    String capitalName = 'Amani City',
    String currencyName = 'Amani Credit',
  }) => PresidentialState(
    countryName: countryName,
    presidentName: presidentName,
    capitalName: capitalName,
    currencyName: currencyName,
    day: 1,
    minuteOfDay: 8 * 60,
    treasury: 1250,
    monthlyRevenue: 180,
    monthlySpending: 165,
    indicators: const NationalIndicators(
      publicTrust: 62,
      economicGrowth: 2.4,
      inflation: 8.2,
      employment: 58,
      serviceQuality: 51,
      institutionalIntegrity: 64,
      regionalBalance: 46,
    ),
    ministries: const [
      MinistryState(id: 'finance', name: 'Finance', minister: 'Amara Nwosu', capacity: 72, performance: 65),
      MinistryState(id: 'education', name: 'Education', minister: 'Daniel Kato', capacity: 68, performance: 58),
      MinistryState(id: 'health', name: 'Health', minister: 'Dr. Laila Mensah', capacity: 64, performance: 61),
      MinistryState(id: 'agriculture', name: 'Agriculture', minister: 'Musa Diallo', capacity: 70, performance: 63),
      MinistryState(id: 'infrastructure', name: 'Infrastructure', minister: 'Nia Okafor', capacity: 62, performance: 55),
      MinistryState(id: 'interior', name: 'Interior & Administration', minister: 'Samuel Toure', capacity: 66, performance: 60),
      MinistryState(id: 'trade', name: 'Trade & Industry', minister: 'Zuri Kamau', capacity: 71, performance: 67),
      MinistryState(id: 'foreign', name: 'Foreign Affairs', minister: 'Kofi Badu', capacity: 74, performance: 69),
    ],
    reports: [
      PresidentialReport(
        minute: 8 *  60,
        title: 'Your first presidential briefing',
        message: 'The cabinet is assembled. Your administration begins with a modest treasury, uneven public services and different priorities across the regions.',
        category: 'presidency',
      ),
    ],
  );
}
