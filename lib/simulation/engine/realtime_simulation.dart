import '../domain/presidential_state.dart';

/// A deterministic simulation clock. The UI supplies elapsed real seconds;
/// this engine never reads the device clock or creates timers.
class RealtimeSimulation {
  RealtimeSimulation(this.state);

  final PresidentialState state;
  SimulationSpeed speed = SimulationSpeed.normal;
  double _fractionalGameMinutes = 0;

  bool get isPaused => speed == SimulationSpeed.paused;

  double get _multiplier => switch (speed) {
    SimulationSpeed.paused => 0,
    SimulationSpeed.normal => 1,
    SimulationSpeed.fast => 2,
    SimulationSpeed.veryFast => 4,
  };

  /// At 1x, one real second advances one in-game minute.
  /// Returns the number of whole in-game minutes advanced.
  int tick(double elapsedRealSeconds) {
    if (elapsedRealSeconds <= 0 || isPaused) return 0;
    _fractionalGameMinutes += elapsedRealSeconds * 1 * _multiplier;
    final wholeMinutes = _fractionalGameMinutes.floor();
    if (wholeMinutes == 0) return 0;
    _fractionalGameMinutes -= wholeMinutes;
    _advanceMinutes(wholeMinutes);
    return wholeMinutes;
  }

  void _advanceMinutes(int minutes) {
    final previousDay = state.day;
    final absolute = state.minuteOfDay + minutes;
    state.day += absolute ~/ 1440;
    state.minuteOfDay = absolute % 1440;

    if (state.day != previousDay) {
      state.reports.insert(0, PresidentialReport(
        minute: state.totalMinutes,
        title: 'Daily national summary',
        message: 'A new day has begun. Review ministry updates and regional reports.',
        category: 'briefing',
      ));
    }

    // A small, deterministic daily fiscal update. Detailed budget rules
    // will replace this placeholder in the economy phase.
    if (state.minuteOfDay < minutes && state.day > previousDay) {
      state.treasury += (state.monthlyRevenue - state.monthlySpending) / 30;
    }
  }
}
