import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/simulation/domain/presidential_state.dart';
import 'package:african_empires/simulation/engine/realtime_simulation.dart';

void main() {
  group('RealtimeSimulation', () {
    test('starts a fictional presidency with a cabinet', () {
      final state = PresidentialState.newRepublic();
      expect(state.countryName, 'Republic of Amani');
      expect(state.ministries, hasLength(8));
      expect(state.minuteOfDay, 480);
    });

    test('advances one game minute per real second at normal speed', () {
      final simulation = RealtimeSimulation(PresidentialState.newRepublic());
      expect(simulation.tick(10), 10);
      expect(simulation.state.minuteOfDay, 490);
    });

    test('pause prevents time from advancing', () {
      final simulation = RealtimeSimulation(PresidentialState.newRepublic());
      simulation.speed = SimulationSpeed.paused;
      expect(simulation.tick(120), 0);
      expect(simulation.state.totalMinutes, 480);
    });

    test('speed multiplier advances time predictably', () {
      final simulation = RealtimeSimulation(PresidentialState.newRepublic());
      simulation.speed = SimulationSpeed.veryFast;
      expect(simulation.tick(10), 40);
      expect(simulation.state.minuteOfDay, 520);
    });

    test('carries time into the next day', () {
      final simulation = RealtimeSimulation(PresidentialState.newRepublic());
      simulation.tick(1000);
      expect(simulation.state.day, 1);
      simulation.tick(0.1);
      expect(simulation.state.day, 2);
      expect(simulation.state.reports.first.title, 'Daily national summary');
    });
  });
}
