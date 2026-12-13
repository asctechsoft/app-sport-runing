import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/tracking/domain/tracking_types.dart';
import '../../l10n/app_localizations.dart';
import 'google_route_view.dart';

/// What a map needs to draw: route segments (a gap starts a new segment, so no line is drawn
/// across missing data) and the latest position.
class MapViewData {
  const MapViewData({required this.segments, this.current});

  factory MapViewData.fromPoints(List<TrackPoint> points) {
    final segments = <int, List<(double, double)>>{};
    for (final p in points) {
      if (p.isRejected) continue;
      segments.putIfAbsent(p.segmentId, () => []).add((
        p.sample.lat,
        p.sample.lon,
      ));
    }
    final list = segments.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final segs = [for (final e in list) e.value];
    return MapViewData(
      segments: segs,
      current: segs.isEmpty ? null : segs.last.last,
    );
  }

  final List<List<(double lat, double lon)>> segments;
  final (double lat, double lon)? current;

  bool get isEmpty => segments.every((s) => s.length < 2) && current == null;
}

/// Map abstraction (ADR-010). Screens ask for a map through [mapViewBuilderProvider] and never
/// touch a map SDK. The offline schematic view below is the default; Google Maps is a temporary
/// opt-in (PO decision 2026-12-13). Terms and SKU still need PO verification before release.
typedef MapViewBuilder = Widget Function(
  BuildContext context,
  MapViewData data,
);

/// Turn the Google map on with `--dart-define=GOOGLE_MAPS=true` AND a key in
/// android/local.properties (MAPS_API_KEY). Off by default (offline view), including in tests.
/// Dart cannot see the key: pass the flag only for builds that have one, or the map is blank.
const bool googleMapsEnabled = bool.fromEnvironment('GOOGLE_MAPS');

final mapViewBuilderProvider = Provider<MapViewBuilder>(
  (ref) =>
      (context, data) => googleMapsEnabled
      ? GoogleRouteView(data: data)
      : SchematicRouteView(data: data),
);

/// Draws the route on a plain background. Needs no network and no API key.
class SchematicRouteView extends StatelessWidget {
  const SchematicRouteView({super.key, required this.data, this.height = 220});

  final MapViewData data;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.mapSimulatedLabel,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: data.isEmpty
            ? Center(
                child: Text(
                  l10n.noRoutePoints,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            : CustomPaint(
                painter: _RoutePainter(
                  data: data,
                  line: scheme.primary,
                  dot: scheme.tertiary,
                ),
                size: Size.infinite,
              ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter({required this.data, required this.line, required this.dot});

  final MapViewData data;
  final Color line;
  final Color dot;

  @override
  void paint(Canvas canvas, Size size) {
    final all = [for (final s in data.segments) ...s];
    if (all.isEmpty) return;
    var minLat = all.first.$1, maxLat = all.first.$1;
    var minLon = all.first.$2, maxLon = all.first.$2;
    for (final p in all) {
      minLat = p.$1 < minLat ? p.$1 : minLat;
      maxLat = p.$1 > maxLat ? p.$1 : maxLat;
      minLon = p.$2 < minLon ? p.$2 : minLon;
      maxLon = p.$2 > maxLon ? p.$2 : maxLon;
    }
    const pad = 24.0;
    final w = size.width - 2 * pad;
    final h = size.height - 2 * pad;
    final spanLat = (maxLat - minLat).abs() < 1e-9 ? 1e-5 : maxLat - minLat;
    final spanLon = (maxLon - minLon).abs() < 1e-9 ? 1e-5 : maxLon - minLon;
    // One scale for both axes so the shape is not stretched (longitude spans are not corrected
    // for latitude; fine for a schematic preview).
    final scale = (w / spanLon) < (h / spanLat) ? w / spanLon : h / spanLat;
    final offX = pad + (w - spanLon * scale) / 2;
    final offY = pad + (h - spanLat * scale) / 2;
    Offset map((double, double) p) => Offset(
      offX + (p.$2 - minLon) * scale,
      size.height - (offY + (p.$1 - minLat) * scale),
    );

    final paint = Paint()
      ..color = line
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final seg in data.segments) {
      if (seg.length < 2) continue;
      final path = Path()..moveTo(map(seg.first).dx, map(seg.first).dy);
      for (final p in seg.skip(1)) {
        final o = map(p);
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(path, paint);
    }
    final cur = data.current;
    if (cur != null) {
      canvas.drawCircle(map(cur), 7, Paint()..color = dot);
    }
  }

  @override
  bool shouldRepaint(_RoutePainter old) => old.data != data;
}
