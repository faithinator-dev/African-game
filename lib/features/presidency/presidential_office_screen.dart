import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../simulation/domain/presidential_state.dart';
import '../../simulation/engine/realtime_simulation.dart';
import '../../ui/app_theme.dart';

class PresidentialOfficeScreen extends StatefulWidget {
  const PresidentialOfficeScreen({super.key, required this.initialState});

  final PresidentialState initialState;

  @override
  State<PresidentialOfficeScreen> createState() => _PresidentialOfficeScreenState();
}

class _PresidentialOfficeScreenState extends State<PresidentialOfficeScreen> {
  late final RealtimeSimulation simulation;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    simulation = RealtimeSimulation(widget.initialState);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || simulation.isPaused) return;
      simulation.tick(1);
      setState(() {});
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = simulation.state;
    final indicators = state.indicators;
    return Scaffold(
      appBar: AppBar(
        title: const Text('PRESIDENTIAL OFFICE',
            style: TextStyle(fontSize: 12, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: simulation.isPaused ? 'Resume simulation' : 'Pause simulation',
            onPressed: () => setState(() {
              simulation.speed = simulation.isPaused
                  ? SimulationSpeed.normal
                  : SimulationSpeed.paused;
            }),
            icon: Icon(simulation.isPaused ? Icons.play_arrow : Icons.pause),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          Text(state.countryName.toUpperCase(),
              style: const TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w800)),
          const SizedBox(height: 5),
          Text('Welcome, President ${state.presidentName}.',
              style: const TextStyle(color: EmpireColors.ivory, fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 5),
          Text('${state.capitalName} · ${state.timeLabel}',
              style: const TextStyle(color: EmpireColors.muted, fontSize: 12)),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('SIMULATION CONTROL', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                Row(children: [
                  _speedButton('PAUSE', SimulationSpeed.paused),
                  const SizedBox(width: 7),
                  _speedButton('1×', SimulationSpeed.normal),
                  const SizedBox(width: 7),
                  _speedButton('2×', SimulationSpeed.fast),
                  const SizedBox(width: 7),
                  _speedButton('4×', SimulationSpeed.veryFast),
                ]),
                const SizedBox(height: 8),
                Text(simulation.isPaused ? 'Simulation paused' : 'Simulation running',
                    style: const TextStyle(color: EmpireColors.muted, fontSize: 11)),
                const SizedBox(height: 4),
                const Text('At normal speed, one real second advances one in-game minute.',
                    style: TextStyle(color: EmpireColors.goldMuted, fontSize: 10)),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          const Text('NATIONAL OVERVIEW', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 2.05,
            mainAxisSpacing: 9,
            crossAxisSpacing: 9,
            children: [
              _metric('TREASURY', state.treasury.toStringAsFixed(1), state.currencyName),
              _metric('PUBLIC TRUST', '${indicators.publicTrust.toStringAsFixed(0)}%', 'national estimate'),
              _metric('ECONOMIC GROWTH', '${indicators.economicGrowth.toStringAsFixed(1)}%', 'annual rate'),
              _metric('INFLATION', '${indicators.inflation.toStringAsFixed(1)}%', 'annual rate'),
              _metric('EMPLOYMENT', '${indicators.employment.toStringAsFixed(0)}%', 'employment index'),
              _metric('PUBLIC SERVICES', '${indicators.serviceQuality.toStringAsFixed(0)}%', 'service index'),
            ],
          ),
          const SizedBox(height: 18),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('THE CABINET', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
            Text('${state.ministries.length} MINISTRIES', style: const TextStyle(color: EmpireColors.muted, fontSize: 9)),
          ]),
          const SizedBox(height: 8),
          ...state.ministries.map((ministry) => Card(
            child: ListTile(
              dense: true,
              title: Text(ministry.name, style: const TextStyle(color: EmpireColors.ivory, fontWeight: FontWeight.w700, fontSize: 13)),
              subtitle: Text(ministry.minister, style: const TextStyle(color: EmpireColors.muted, fontSize: 11)),
              trailing: Text('${ministry.performance.toStringAsFixed(0)}%', style: const TextStyle(color: EmpireColors.gold, fontWeight: FontWeight.w800)),
            ),
          )),
          const SizedBox(height: 18),
          const Text('PRESIDENTIAL BRIEFING', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...state.reports.take(5).map((report) => Card(
            child: Padding(
              padding: const EdgeInsets.all(13),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(report.title, style: const TextStyle(color: EmpireColors.ivory, fontWeight: FontWeight.w700)),
                const SizedBox(height: 5),
                Text(report.message, style: const TextStyle(color: EmpireColors.muted, fontSize: 12, height: 1.45)),
              ]),
            ),
          )),
          const SizedBox(height: 12),
          const Text('Opening scenario values are fictional placeholders. Government decisions and the full national simulation are being built in the next phases.',
              style: TextStyle(color: EmpireColors.goldMuted, fontSize: 10, height: 1.45)),
        ],
      ),
    );
  }

  Widget _speedButton(String label, SimulationSpeed speed) {
    final selected = simulation.speed == speed;
    return Expanded(
      child: OutlinedButton(
        onPressed: () => setState(() => simulation.speed = speed),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
          backgroundColor: selected ? EmpireColors.gold.withValues(alpha: .16) : null,
          side: BorderSide(color: selected ? EmpireColors.gold : EmpireColors.line),
        ),
        child: Text(label, style: TextStyle(fontSize: 10, color: selected ? EmpireColors.gold : EmpireColors.ivory)),
      ),
    );
  }

  Widget _metric(String label, String value, String note) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: EmpireColors.panel, borderRadius: BorderRadius.circular(14), border: Border.all(color: EmpireColors.line, width: .6)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(label, style: const TextStyle(color: EmpireColors.muted, fontSize: 8, letterSpacing: .8, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(color: EmpireColors.ivory, fontSize: 20, fontWeight: FontWeight.w800)),
      Text(note, style: const TextStyle(color: EmpireColors.goldMuted, fontSize: 8), maxLines: 1, overflow: TextOverflow.ellipsis),
    ]),
  );
}
