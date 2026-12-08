import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../ui/app_theme.dart';
import 'data/historical_atlas_1500.dart';
import 'data/historical_world_1500.dart';

class AfricaAtlasScreen extends StatefulWidget {
  const AfricaAtlasScreen({super.key});

  @override
  State<AfricaAtlasScreen> createState() => _AfricaAtlasScreenState();
}

class _AfricaAtlasScreenState extends State<AfricaAtlasScreen> {
  final MapController _mapController = MapController();
  AtlasPolity? _selectedPolity;
  AtlasSociety? _selectedSociety;
  bool _showPolities = true;
  bool _showSocieties = true;
  bool _showTerritories = true;
  bool _showSettlements = true;
  int _selectedYear = 1500;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _selectPolity(AtlasPolity polity) {
    setState(() {
      _selectedPolity = polity;
      _selectedSociety = null;
    });
  }

  void _showPolityDetails(AtlasPolity polity) {
    _selectPolity(polity);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: EmpireColors.panel,
      builder: (context) => _PolityDetails(polity: polity),
    );
  }

  void _showSocietyDetails(AtlasSociety society) {
    setState(() {
      _selectedSociety = society;
      _selectedPolity = null;
    });
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: EmpireColors.panel,
      builder: (context) => _SocietyDetails(society: society),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Back to main menu',
                      onPressed: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: const Icon(Icons.arrow_back,
                          color: EmpireColors.ivory),
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('GLOBAL HISTORICAL ATLAS',
                              style: TextStyle(
                                  color: EmpireColors.gold,
                                  fontSize: 10,
                                  letterSpacing: 1.7,
                                  fontWeight: FontWeight.w800)),
                          SizedBox(height: 4),
                          Text('World view · Africa research layer',
                              style: TextStyle(
                                  color: EmpireColors.ivory,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Reset world view',
                      onPressed: () {
                        _mapController.move(const LatLng(18, 8), 1.55);
                        setState(() {
                          _selectedPolity = null;
                          _selectedSociety = null;
                        });
                      },
                      icon: const Icon(Icons.center_focus_strong,
                          color: EmpireColors.gold),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Row(children: [
                  const Text('YEAR', style: TextStyle(color: EmpireColors.gold, fontSize: 9, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
                  const SizedBox(width: 10),
                  Expanded(child: Slider(
                    value: _selectedYear.toDouble(), min: 1450, max: 1550, divisions: 100,
                    label: '$_selectedYear AD',
                    onChanged: (value) => setState(() => _selectedYear = value.round()),
                  )),
                  SizedBox(width: 66, child: Text('$_selectedYear AD', textAlign: TextAlign.end, style: const TextStyle(color: EmpireColors.ivory, fontSize: 10, fontWeight: FontWeight.bold))),
                ]),
                Text(_selectedYear == 1500 ? 'Verified starter snapshot: 1500 AD · Research coverage is currently concentrated in Africa.' : 'No verified political snapshot for $_selectedYear AD yet. Return to 1500 AD to inspect the researched records.', style: const TextStyle(color: EmpireColors.goldMuted, fontSize: 9, height: 1.3)),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    _AtlasChip(
                        label: 'Polities',
                        selected: _showPolities,
                        onTap: () =>
                            setState(() => _showPolities = !_showPolities)),
                    _AtlasChip(
                        label: 'Territory zones',
                        selected: _showTerritories,
                        onTap: () => setState(
                            () => _showTerritories = !_showTerritories)),
                    _AtlasChip(
                        label: 'Settlements',
                        selected: _showSettlements,
                        onTap: () => setState(
                            () => _showSettlements = !_showSettlements)),
                    _AtlasChip(
                        label: 'Societies',
                        selected: _showSocieties,
                        onTap: () =>
                            setState(() => _showSocieties = !_showSocieties)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: const MapOptions(
                    initialCenter: LatLng(18, 8),
                    initialZoom: 1.55,
                    minZoom: 1.2,
                    maxZoom: 9.5,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.african_empires',
                      maxZoom: 19,
                    ),
                    if (_selectedYear == 1500 && _showTerritories)
                      PolygonLayer(
                        polygons: atlas1500Polities
                            .map((polity) => Polygon(
                                  points: polity.zone,
                                  color: polity.color.withOpacity(0.20),
                                  borderColor: polity.color.withOpacity(0.92),
                                  borderStrokeWidth: 1.6,
                                ))
                            .toList(),
                      ),
                    if (_selectedYear == 1500 && _showPolities)
                      MarkerLayer(
                        markers: atlas1500Polities
                            .map((polity) => Marker(
                                  point: polity.centre,
                                  width: 122,
                                  height: 53,
                                  child: GestureDetector(
                                    onTap: () =>
                                        _showPolityDetails(polity),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          constraints: const BoxConstraints(
                                              maxWidth: 120),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: const Color(0xF01A211C),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: polity.color,
                                                width: 1),
                                          ),
                                          child: Text(
                                            polity.name,
                                            maxLines: 2,
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                color: EmpireColors.ivory,
                                                fontSize: 8,
                                                fontWeight: FontWeight.w800),
                                          ),
                                        ),
                                        Container(
                                          width: 9,
                                          height: 9,
                                          decoration: BoxDecoration(
                                            color: polity.color,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color: Colors.black87,
                                                width: 1.2),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    if (_selectedYear == 1500 && _showSettlements)
                      MarkerLayer(
                        markers: settlementsForYear(_selectedYear)
                            .map((settlement) => Marker(
                                  point: settlement.location,
                                  width: 112,
                                  height: 34,
                                  child: GestureDetector(
                                    onTap: () => showModalBottomSheet<void>(
                                      context: context,
                                      isScrollControlled: true,
                                      backgroundColor: EmpireColors.panel,
                                      builder: (context) => _SettlementDetails(
                                        settlement: settlement,
                                      ),
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xF01D241E),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: const Color(0xFFD9B66F),
                                          width: .8,
                                        ),
                                      ),
                                      child: Text(
                                        settlement.displayName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: EmpireColors.ivory,
                                          fontSize: 7,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    if (_selectedYear == 1500 && _showSocieties)
                      MarkerLayer(
                        markers: atlas1500Societies
                            .map((society) => Marker(
                                  point: society.location,
                                  width: 108,
                                  height: 30,
                                  child: GestureDetector(
                                    onTap: () =>
                                        _showSocietyDetails(society),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xE51B302C),
                                        borderRadius:
                                            BorderRadius.circular(6),
                                        border: Border.all(
                                            color: const Color(0xFF76A99B),
                                            width: .8),
                                      ),
                                      child: Text(
                                        society.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 7,
                                            fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    const RichAttributionWidget(
                      alignment: AttributionAlignment.bottomRight,
                      attributions: [
                        TextSourceAttribution('© OpenStreetMap contributors')
                      ],
                    ),
                  ],
                ),
                Positioned(
                  right: 11,
                  top: 11,
                  child: Column(
                    children: [
                      _MapButton(
                        icon: Icons.add,
                        onTap: () => _mapController.move(
                            _mapController.camera.center,
                            (_mapController.camera.zoom + .65)
                                .clamp(1.2, 9.5)
                                .toDouble()),
                      ),
                      const SizedBox(height: 6),
                      _MapButton(
                        icon: Icons.remove,
                        onTap: () => _mapController.move(
                            _mapController.camera.center,
                            (_mapController.camera.zoom - .65)
                                .clamp(1.2, 9.5)
                                .toDouble()),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: _AtlasLegend(
                    selectedYear: _selectedYear,
                    selectedPolity: _selectedPolity,
                    selectedSociety: _selectedSociety,
                    onClear: () => setState(() {
                      _selectedPolity = null;
                      _selectedSociety = null;
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
}

class _AtlasLegend extends StatelessWidget {
  const _AtlasLegend(
      {required this.selectedYear,
      required this.selectedPolity,
      required this.selectedSociety,
      required this.onClear});
  final int selectedYear;
  final AtlasPolity? selectedPolity;
  final AtlasSociety? selectedSociety;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final polity = selectedPolity;
    final society = selectedSociety;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xF21B211B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: EmpireColors.goldMuted.withOpacity(.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.layers_outlined,
                  color: EmpireColors.gold, size: 16),
              const SizedBox(width: 7),
              const Expanded(
                child: Text('$selectedYear AD · MAP KEY',
                    style: TextStyle(
                        color: EmpireColors.gold,
                        fontSize: 9,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w800)),
              ),
              if (polity != null || society != null)
                InkWell(
                  onTap: onClear,
                  child: const Text('CLEAR',
                      style: TextStyle(
                          color: EmpireColors.muted,
                          fontSize: 9,
                          fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            polity != null
                ? '${polity.name} · ${polity.ruler ?? 'Ruler not verified'}'
                : society != null
                    ? '${society.name} · Society / community marker'
                    : 'Tap a kingdom, sultanate, city-state group or society label to inspect its record.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                color: EmpireColors.ivory, fontSize: 10, height: 1.35),
          ),
          const SizedBox(height: 5),
          const Text(
            selectedYear == 1500 ? 'Shaded zones are approximate historical influence reconstructions, not surveyed borders. Some authorities overlapped.' : 'No validated map geometry is currently published for this year.',
            style: TextStyle(
                color: EmpireColors.goldMuted, fontSize: 8, height: 1.3),
          ),
        ],
      ),
    );
  }
}

String rulerPersonSummary(String polityId) {
  final tenures = rulerTenuresForPolity(polityId, 1500);
  if (tenures.isEmpty) return 'No verified person record for this date';
  final person = personById(tenures.first.personId);
  if (person == null) return 'Person record awaiting validation';
  return '${person.primaryName} · ${person.description}';
}

class _PolityDetails extends StatelessWidget {
  const _PolityDetails({required this.polity});
  final AtlasPolity polity;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 42,
                    decoration: BoxDecoration(
                        color: polity.color,
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(polity.region.toUpperCase(),
                            style: const TextStyle(
                                color: EmpireColors.gold,
                                fontSize: 9,
                                letterSpacing: 1.2)),
                        const SizedBox(height: 3),
                        Text(polity.name,
                            style: const TextStyle(
                                color: EmpireColors.ivory,
                                fontSize: 21,
                                fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _DetailRow(label: 'POLITY TYPE', value: polity.polityType),
              _DetailRow(label: 'CENTRE', value: polity.centreName),
              _DetailRow(
                  label: 'RULING TITLE',
                  value: polity.rulerTitle),
              _DetailRow(
                  label: 'RULER',
                  value: polity.ruler ?? 'Not yet verified for 1500'),
              _DetailRow(
                  label: 'PERSON RECORD',
                  value: rulerPersonSummary(polity.id)),
              _DetailRow(
                  label: 'RULER CONFIDENCE',
                  value: confidenceLabel(polity.rulerConfidence)),
              const SizedBox(height: 10),
              const Text('RULER / CHRONOLOGY NOTE',
                  style: TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 10,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(polity.rulerNote,
                  style: const TextStyle(
                      color: EmpireColors.ivory, height: 1.45)),
              const SizedBox(height: 13),
              const Text('TERRITORY & AUTHORITY',
                  style: TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 10,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(polity.territoryNote,
                  style: const TextStyle(
                      color: EmpireColors.ivory, height: 1.45)),
              const SizedBox(height: 8),
              _DetailRow(
                  label: 'TERRITORY CONFIDENCE',
                  value: confidenceLabel(polity.confidence)),
              const SizedBox(height: 10),
              const Text('SOURCE RECORD IDS',
                  style: TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 10,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(polity.sourceIds.join(' · '),
                  style: const TextStyle(
                      color: EmpireColors.muted, fontSize: 11)),
              const SizedBox(height: 16),
              const Text(
                  'This is an initial research dataset. A missing ruler is intentionally left unassigned rather than guessed. Each polity will receive its own ruler timeline, settlements, institutions and changing territory records.',
                  style: TextStyle(
                      color: EmpireColors.muted,
                      fontSize: 11,
                      height: 1.45)),
            ],
          ),
        ),
      );
}

class _SettlementDetails extends StatelessWidget {
  const _SettlementDetails({required this.settlement});
  final HistoricalSettlement settlement;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(settlementKindLabel(settlement.kind).toUpperCase(),
                  style: const TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 9,
                      letterSpacing: 1.2)),
              const SizedBox(height: 5),
              Text(settlement.displayName,
                  style: const TextStyle(
                      color: EmpireColors.ivory,
                      fontSize: 21,
                      fontWeight: FontWeight.w800)),
              if (settlement.names.length > 1) ...[
                const SizedBox(height: 5),
                Text('Also known as: ${settlement.names.skip(1).join(', ')}',
                    style: const TextStyle(color: EmpireColors.muted, fontSize: 11)),
              ],
              const SizedBox(height: 13),
              Text(settlement.note,
                  style: const TextStyle(color: EmpireColors.ivory, height: 1.5)),
              const SizedBox(height: 12),
              _DetailRow(
                  label: 'LOCATION CONFIDENCE',
                  value: confidenceLabel(settlement.locationConfidence)),
              _DetailRow(
                  label: 'POLITY LINKS',
                  value: settlement.polityIds.join(', ')),
              const SizedBox(height: 8),
              const Text(
                'Settlement markers are historical locators. A polity link does not by itself prove uniform control of the surrounding countryside.',
                style: TextStyle(color: EmpireColors.muted, fontSize: 11, height: 1.4),
              ),
            ],
          ),
        ),
      );
}

class _SocietyDetails extends StatelessWidget {
  const _SocietyDetails({required this.society});
  final AtlasSociety society;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(society.region.toUpperCase(),
                  style: const TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 9,
                      letterSpacing: 1.2)),
              const SizedBox(height: 5),
              Text(society.name,
                  style: const TextStyle(
                      color: EmpireColors.ivory,
                      fontSize: 20,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              Text(society.note,
                  style: const TextStyle(
                      color: EmpireColors.ivory, height: 1.5)),
              const SizedBox(height: 10),
              _DetailRow(
                  label: 'RESEARCH CONFIDENCE',
                  value: confidenceLabel(society.confidence)),
              const SizedBox(height: 10),
              const Text(
                  'A society marker identifies a broad cultural or social reference area. It is not a political border, and it does not imply that all communities shared one ruler or identity.',
                  style: TextStyle(
                      color: EmpireColors.muted,
                      fontSize: 11,
                      height: 1.4)),
            ],
          ),
        ),
      );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 118,
              child: Text(label,
                  style: const TextStyle(
                      color: EmpireColors.muted,
                      fontSize: 9,
                      letterSpacing: .6,
                      fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: Text(value,
                  style: const TextStyle(
                      color: EmpireColors.ivory,
                      fontSize: 11,
                      height: 1.35,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      );
}

class _AtlasChip extends StatelessWidget {
  const _AtlasChip(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF344338) : EmpireColors.panel,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: selected ? EmpireColors.goldMuted : EmpireColors.line,
                width: .7),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(selected ? Icons.visibility : Icons.visibility_off,
                size: 11,
                color:
                    selected ? EmpireColors.gold : EmpireColors.goldMuted),
            const SizedBox(width: 5),
            Text(label,
                style: TextStyle(
                    color:
                        selected ? EmpireColors.ivory : EmpireColors.muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

class _MapButton extends StatelessWidget {
  const _MapButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: const Color(0xED1B211B),
        borderRadius: BorderRadius.circular(11),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(11),
          child: Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: EmpireColors.line)),
            child: Icon(icon, color: EmpireColors.ivory, size: 19),
          ),
        ),
      );
}
