import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

/// Permissions the app can ask for in phase 1. Background location is deliberately absent: it
/// waits for spike S-01 and the policy review (B3-T10).
enum AppPermission { locationWhileInUse, notifications }

enum PermissionState {
  granted,
  denied,

  /// The system will not show the dialog again; only system settings can change it.
  permanentlyDenied,
}

/// Platform boundary for permissions so UI and tests never touch the plugin directly.
abstract interface class PermissionGateway {
  Future<PermissionState> status(AppPermission permission);

  Future<PermissionState> request(AppPermission permission);

  Future<void> openSystemSettings();
}

class PluginPermissionGateway implements PermissionGateway {
  const PluginPermissionGateway();

  ph.Permission _map(AppPermission p) => switch (p) {
    AppPermission.locationWhileInUse => ph.Permission.locationWhenInUse,
    AppPermission.notifications => ph.Permission.notification,
  };

  PermissionState _convert(ph.PermissionStatus s) {
    if (s.isGranted || s.isLimited || s.isProvisional) {
      return PermissionState.granted;
    }
    if (s.isPermanentlyDenied || s.isRestricted) {
      return PermissionState.permanentlyDenied;
    }
    return PermissionState.denied;
  }

  @override
  Future<PermissionState> status(AppPermission permission) async =>
      _convert(await _map(permission).status);

  @override
  Future<PermissionState> request(AppPermission permission) async =>
      _convert(await _map(permission).request());

  @override
  Future<void> openSystemSettings() async {
    await ph.openAppSettings();
  }
}

/// Scriptable gateway for tests: [states] is what `status` returns, and `request` moves the state
/// to the next value of [onRequest] for that permission (default: granted).
class FakePermissionGateway implements PermissionGateway {
  FakePermissionGateway({
    Map<AppPermission, PermissionState>? states,
    Map<AppPermission, PermissionState>? onRequest,
  }) : states = {
         for (final p in AppPermission.values)
           p: states?[p] ?? PermissionState.denied,
       },
       onRequest = onRequest ?? {};

  final Map<AppPermission, PermissionState> states;
  final Map<AppPermission, PermissionState> onRequest;
  final List<AppPermission> requested = [];
  int openSettingsCalls = 0;

  @override
  Future<PermissionState> status(AppPermission permission) async =>
      states[permission]!;

  @override
  Future<PermissionState> request(AppPermission permission) async {
    requested.add(permission);
    final next = onRequest[permission] ?? PermissionState.granted;
    states[permission] = next;
    return next;
  }

  @override
  Future<void> openSystemSettings() async => openSettingsCalls++;
}

final permissionGatewayProvider = Provider<PermissionGateway>(
  (ref) => const PluginPermissionGateway(),
);
