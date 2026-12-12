import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/permission_gateway.dart';

/// Foreground location permission state, requested only when the user picks an outdoor activity
/// (BR-GM-01, BR-PV-02). Background location is not requested anywhere yet.
class LocationPermissionNotifier extends Notifier<PermissionState?> {
  @override
  PermissionState? build() => null;

  PermissionGateway get _gateway => ref.read(permissionGatewayProvider);

  Future<void> refresh() async {
    state = await _gateway.status(AppPermission.locationWhileInUse);
  }

  Future<void> request() async {
    state = await _gateway.request(AppPermission.locationWhileInUse);
  }

  Future<void> openSettings() => _gateway.openSystemSettings();
}

final locationPermissionProvider =
    NotifierProvider<LocationPermissionNotifier, PermissionState?>(
      LocationPermissionNotifier.new,
    );
