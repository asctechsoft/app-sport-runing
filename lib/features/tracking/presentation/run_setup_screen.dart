import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/platform/location_service.dart';
import '../../../core/platform/permission_gateway.dart';
import '../../../l10n/app_localizations.dart';
import '../../permissions/presentation/location_permission.dart';
import '../application/tracking_controller.dart';
import '../domain/tracking_types.dart';
import 'labels.dart';

/// SCR-06/07: pick the activity and environment, explain and request location in context, start.
class RunSetupScreen extends ConsumerStatefulWidget {
  const RunSetupScreen({super.key});

  @override
  ConsumerState<RunSetupScreen> createState() => _RunSetupScreenState();
}

class _RunSetupScreenState extends ConsumerState<RunSetupScreen>
    with WidgetsBindingObserver {
  ActivityType _type = ActivityType.run;
  ActivityEnvironment _env = ActivityEnvironment.outdoor;
  LocationAvailability? _availability;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Coming back from system settings: pick up a changed permission.
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    final availability = await ref
        .read(locationServiceProvider)
        .checkAvailability();
    await ref.read(locationPermissionProvider.notifier).refresh();
    if (mounted) setState(() => _availability = availability);
  }

  void _start() {
    final c = ref.read(trackingControllerProvider.notifier);
    if (c.hasOpenSession) return; // a second tap while navigating
    c.prepare(_type, _env);
    context.go('/tracking/countdown');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tracking = ref.watch(trackingControllerProvider);
    final permission = ref.watch(locationPermissionProvider);
    final service = ref.watch(locationServiceProvider);
    final scheme = Theme.of(context).colorScheme;

    final outdoor = _env == ActivityEnvironment.outdoor;
    final sourceReady = _availability == LocationAvailability.ready;
    final needsPermission = outdoor && !service.isSimulated && sourceReady;
    final permissionOk =
        !needsPermission || permission == PermissionState.granted;
    final canStart =
        !_hasOpenSession(tracking) &&
        _availability != null &&
        (!outdoor || (sourceReady && permissionOk));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.runTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_hasOpenSession(tracking))
            Card(
              child: ListTile(
                leading: const Icon(Icons.timer_outlined),
                title: Text(l10n.statusRecording),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go(
                  tracking.status == SessionStatus.saving
                      ? '/tracking/result'
                      : '/tracking',
                ),
              ),
            ),
          const SizedBox(height: 8),
          SegmentedButton<ActivityType>(
            segments: [
              for (final t in ActivityType.values)
                ButtonSegment(
                  value: t,
                  label: Text(activityTypeLabel(l10n, t)),
                ),
            ],
            selected: {_type},
            onSelectionChanged: (s) => setState(() => _type = s.first),
          ),
          const SizedBox(height: 16),
          SegmentedButton<ActivityEnvironment>(
            segments: [
              for (final e in ActivityEnvironment.values)
                ButtonSegment(value: e, label: Text(environmentLabel(l10n, e))),
            ],
            selected: {_env},
            onSelectionChanged: (s) => setState(() => _env = s.first),
          ),
          const SizedBox(height: 8),
          Text(
            outdoor ? l10n.envOutdoorHint : l10n.envIndoorHint,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          if (outdoor && _availability != null) ...[
            if (!sourceReady)
              _InfoCard(icon: Icons.gps_off, text: l10n.gpsUnavailableBody)
            else if (service.isSimulated)
              _InfoCard(
                icon: Icons.science_outlined,
                text: l10n.simulatedBanner,
                color: scheme.tertiaryContainer,
              )
            else if (!permissionOk)
              _PermissionCard(permission: permission),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: canStart ? _start : null,
            child: Text(l10n.startActivity),
          ),
        ],
      ),
    );
  }

  bool _hasOpenSession(TrackingState s) =>
      s.status.isActive || s.status == SessionStatus.saving;
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 12),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}

/// Rationale first, then the system dialog; handles denied and permanently denied.
class _PermissionCard extends ConsumerWidget {
  const _PermissionCard({required this.permission});

  final PermissionState? permission;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(locationPermissionProvider.notifier);
    final blocked = permission == PermissionState.permanentlyDenied;
    final denied = permission == PermissionState.denied;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.permLocationTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(l10n.permLocationBody),
            if (blocked) ...[
              const SizedBox(height: 8),
              Text(l10n.permBlockedBody),
            ] else if (denied && permission != null) ...[
              const SizedBox(height: 8),
              Text(l10n.permDeniedBody),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: blocked
                  ? OutlinedButton(
                      onPressed: notifier.openSettings,
                      child: Text(l10n.permOpenSettings),
                    )
                  : FilledButton.tonal(
                      onPressed: notifier.request,
                      child: Text(l10n.permAllow),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
