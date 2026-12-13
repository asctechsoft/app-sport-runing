import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'map_view.dart';

/// Google Maps implementation of the route map (ADR-010, temporary per PO decision 2026-12-13).
/// Only this file may import the Google Maps package. Recording never depends on it; it only
/// draws data that is already stored. Gaps stay gaps: each segment is its own polyline.
class GoogleRouteView extends StatefulWidget {
  const GoogleRouteView({super.key, required this.data, this.height = 220});

  final MapViewData data;
  final double height;

  @override
  State<GoogleRouteView> createState() => _GoogleRouteViewState();
}

class _GoogleRouteViewState extends State<GoogleRouteView> {
  GoogleMapController? _controller;

  List<LatLng> _line(List<(double, double)> s) => [
    for (final p in s) LatLng(p.$1, p.$2),
  ];

  LatLngBounds? _bounds() {
    final all = [for (final s in widget.data.segments) ..._line(s)];
    if (all.length < 2) return null;
    var minLat = all.first.latitude, maxLat = minLat;
    var minLon = all.first.longitude, maxLon = minLon;
    for (final p in all) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLon) minLon = p.longitude;
      if (p.longitude > maxLon) maxLon = p.longitude;
    }
    return LatLngBounds(
      southwest: LatLng(minLat, minLon),
      northeast: LatLng(maxLat, maxLon),
    );
  }

  static int _size(MapViewData d) => d.segments.fold(0, (n, s) => n + s.length);

  Future<void> _fit() async {
    final c = _controller;
    final b = _bounds();
    if (c == null || b == null || !mounted) return;
    try {
      await c.animateCamera(CameraUpdate.newLatLngBounds(b, 40));
    } on Object {
      // Camera moves are cosmetic (map not ready, or already disposed): never affect recording.
    }
  }

  @override
  void didUpdateWidget(GoogleRouteView old) {
    super.didUpdateWidget(old);
    if (_size(old.data) != _size(widget.data)) _fit();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final cur = widget.data.current;
    final start = cur == null ? const LatLng(0, 0) : LatLng(cur.$1, cur.$2);
    return SizedBox(
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(target: start, zoom: 16),
          polylines: {
            for (var i = 0; i < widget.data.segments.length; i++)
              Polyline(
                polylineId: PolylineId('seg$i'),
                points: _line(widget.data.segments[i]),
                color: color,
                width: 5,
              ),
          },
          markers: {
            if (cur != null)
              Marker(
                markerId: const MarkerId('current'),
                position: LatLng(cur.$1, cur.$2),
              ),
          },
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
          onMapCreated: (c) {
            _controller = c;
            _fit();
          },
        ),
      ),
    );
  }
}
