# Phase 2 — African Atlas Foundation

## Delivered in this increment

- Added an interactive, zoomable and pannable Africa map to the in-game Atlas tab.
- Added broad geographic reference labels for North Africa, West Africa, the Sahel, Central Africa, the Horn of Africa, East Africa and Great Lakes, Southern Africa, and Madagascar.
- Added map reset and zoom controls, selectable regional labels, and a contextual information panel.
- Added a layer control that distinguishes the current geographic view from historical layers that are not yet available.
- Added visible OpenStreetMap attribution.

## Important data integrity boundary

The current map is a modern geographic basemap used for orientation. The regional labels are broad geographic guides, not historical polities, borders, provinces, or settlement claims. The coordinates are approximate label anchors only.

No historical territory polygons, settlement markers, political affiliations, trade routes, or period-specific borders are included in this increment. Those require time-bounded, source-backed historical records following the Historical Data Standard. The interface intentionally labels historical layers as unavailable until such records are validated.

## Technical notes

- Map renderer: flutter_map 8.3.2 with latlong2.
- Current tile source: OpenStreetMap standard raster tiles, with visible attribution.
- This online basemap requires an internet connection. It is a development foundation, not an offline map solution.
- Before public release, select a tile provider or self-hosted vector-tile service whose usage terms and capacity fit the app. Do not bulk-download or prefetch the public OpenStreetMap tile service.
- Offline map support is a separate milestone requiring licensed, packaged or self-hosted regional data and a local tile strategy.

## Local verification

After syncing the repository, run:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

The map has not yet been compiled or device-tested in the maintainer's local Android environment.