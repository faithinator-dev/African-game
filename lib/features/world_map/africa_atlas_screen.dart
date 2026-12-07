import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../ui/app_theme.dart';

class AfricaAtlasScreen extends StatefulWidget {
  const AfricaAtlasScreen({super.key});
  @override
  State<AfricaAtlasScreen> createState() => _AfricaAtlasScreenState();
}

class _AfricaAtlasScreenState extends State<AfricaAtlasScreen> {
  final MapController _mapController = MapController();
  String _selectedRegion = 'African continent';
  String _selectedDescription =
      'A continent-wide geographic view. Pan and zoom to explore its major regions.';
  bool _showRegions = true;

  static const _regions = <_AtlasRegion>[
    _AtlasRegion('North Africa',
        'Mediterranean coast, Sahara and the Nile corridor.', LatLng(27, 12)),
    _AtlasRegion(
        'West Africa',
        'Atlantic-facing regions, forest zones and the western Sahel.',
        LatLng(8, -5)),
    _AtlasRegion('The Sahel', 'The broad transition belt south of the Sahara.',
        LatLng(15, 1)),
    _AtlasRegion('Central Africa',
        'Congo Basin and surrounding central regions.', LatLng(0, 21)),
    _AtlasRegion('Horn of Africa',
        'The northeastern peninsula and adjoining highlands.', LatLng(9, 43)),
    _AtlasRegion(
        'East Africa & Great Lakes',
        'The eastern highlands, lake systems and coastal hinterlands.',
        LatLng(-3, 34)),
    _AtlasRegion(
        'Southern Africa',
        'The southern portion of the continent and its varied landscapes.',
        LatLng(-24, 24)),
    _AtlasRegion(
        'Madagascar',
        'The large island off the southeastern African coast.',
        LatLng(-19, 47)),
  ];

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('THE AFRICAN ATLAS',
                        style: TextStyle(
                            color: EmpireColors.gold,
                            fontSize: 10,
                            letterSpacing: 1.8,
                            fontWeight: FontWeight.w800)),
                    SizedBox(height: 4),
                    Text('Explore the continent',
                        style: TextStyle(
                            color: EmpireColors.ivory,
                            fontSize: 21,
                            fontWeight: FontWeight.w800)),
                  ])),
              IconButton(
                tooltip: 'Reset to Africa',
                onPressed: () {
                  _mapController.move(const LatLng(2, 20), 3.1);
                  setState(() {
                    _selectedRegion = 'African continent';
                    _selectedDescription =
                        'A continent-wide geographic view. Pan and zoom to explore its major regions.';
                  });
                },
                icon: const Icon(Icons.center_focus_strong,
                    color: EmpireColors.gold),
              ),
            ]),
            const SizedBox(height: 11),
            Wrap(spacing: 8, runSpacing: 7, children: [
              _LayerChip(label: 'Geography', selected: true, onTap: () {}),
              _LayerChip(
                  label: 'Regions',
                  selected: _showRegions,
                  onTap: () => setState(() => _showRegions = !_showRegions)),
              _LayerChip(
                  label: 'Historical layers',
                  selected: false,
                  locked: true,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text(
                          'Historical layers will appear when verified period-specific data is ready.'),
                    ));
                  }),
            ]),
          ]),
        ),
        Expanded(
            child: Stack(children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(2, 20),
              initialZoom: 3.1,
              minZoom: 2.4,
              maxZoom: 9.5,
              onTap: (_, point) => setState(() {
                _selectedRegion = 'Map location';
                _selectedDescription =
                    'Approximate coordinates: ${point.latitude.toStringAsFixed(2)}°, ${point.longitude.toStringAsFixed(2)}°. Geographic orientation only, not a historical record.';
              }),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.african_empires',
                maxZoom: 19,
              ),
              if (_showRegions)
                MarkerLayer(
                    markers: _regions
                        .map((region) => Marker(
                              point: region.position,
                              width: 116,
                              height: 42,
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  _selectedRegion = region.name;
                                  _selectedDescription = region.description;
                                }),
                                child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: const Color(0xE91B241F),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                              color: EmpireColors.gold,
                                              width: .8),
                                          boxShadow: const [
                                            BoxShadow(
                                                color: Colors.black45,
                                                blurRadius: 8,
                                                offset: Offset(0, 2))
                                          ],
                                        ),
                                        child: Text(region.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                color: EmpireColors.ivory,
                                                fontSize: 9,
                                                fontWeight: FontWeight.w700)),
                                      ),
                                      Container(
                                          width: 7,
                                          height: 7,
                                          decoration: BoxDecoration(
                                            color: EmpireColors.gold,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                                color: EmpireColors.ink,
                                                width: 1),
                                          )),
                                    ]),
                              ),
                            ))
                        .toList()),
              const RichAttributionWidget(
                alignment: AttributionAlignment.bottomRight,
                attributions: [
                  TextSourceAttribution('© OpenStreetMap contributors')
                ],
              ),
            ],
          ),
          Positioned(
              right: 12,
              top: 12,
              child: Column(children: [
                _MapControl(
                    icon: Icons.add,
                    onTap: () => _mapController.move(
                        _mapController.camera.center,
                        (_mapController.camera.zoom + .7)
                            .clamp(2.4, 9.5)
                            .toDouble())),
                const SizedBox(height: 7),
                _MapControl(
                    icon: Icons.remove,
                    onTap: () => _mapController.move(
                        _mapController.camera.center,
                        (_mapController.camera.zoom - .7)
                            .clamp(2.4, 9.5)
                            .toDouble())),
              ])),
          Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.fromLTRB(15, 13, 15, 14),
                decoration: BoxDecoration(
                  color: const Color(0xF21B211B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: EmpireColors.goldMuted.withValues(alpha: .65)),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black45,
                        blurRadius: 16,
                        offset: Offset(0, 5))
                  ],
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(children: [
                        const Icon(Icons.place_outlined,
                            color: EmpireColors.gold, size: 17),
                        const SizedBox(width: 7),
                        Expanded(
                            child: Text(_selectedRegion.toUpperCase(),
                                style: const TextStyle(
                                    color: EmpireColors.gold,
                                    fontSize: 10,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w800))),
                        const Text('ATLAS NOTE',
                            style: TextStyle(
                                color: EmpireColors.muted,
                                fontSize: 8,
                                letterSpacing: 1)),
                      ]),
                      const SizedBox(height: 6),
                      Text(_selectedDescription,
                          style: const TextStyle(
                              color: EmpireColors.ivory,
                              fontSize: 11,
                              height: 1.4)),
                      const SizedBox(height: 8),
                      const Text(
                          'Regional labels are geographic guides only — not historical borders or claims.',
                          style: TextStyle(
                              color: EmpireColors.goldMuted,
                              fontSize: 9,
                              height: 1.35)),
                    ]),
              )),
        ])),
      ]);
}

class _AtlasRegion {
  const _AtlasRegion(this.name, this.description, this.position);
  final String name;
  final String description;
  final LatLng position;
}

class _LayerChip extends StatelessWidget {
  const _LayerChip(
      {required this.label,
      required this.selected,
      required this.onTap,
      this.locked = false});
  final String label;
  final bool selected;
  final bool locked;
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
            if (locked)
              const Icon(Icons.lock_outline,
                  size: 11, color: EmpireColors.goldMuted)
            else if (selected)
              const Icon(Icons.check, size: 11, color: EmpireColors.gold),
            if (locked || selected) const SizedBox(width: 5),
            Text(label,
                style: TextStyle(
                    color: selected ? EmpireColors.ivory : EmpireColors.muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

class _MapControl extends StatelessWidget {
  const _MapControl({required this.icon, required this.onTap});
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
              child: Icon(icon, color: EmpireColors.ivory, size: 19)),
        ),
      );
}
