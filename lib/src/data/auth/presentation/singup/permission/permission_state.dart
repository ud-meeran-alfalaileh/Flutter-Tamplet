part of 'permission_cubit.dart';

class PermissionState {
  final bool storageAllowed;
  final bool cameraAllowed;
  final bool locationAllowed;
  final bool notificationAllowed;

  PermissionState({
    required this.storageAllowed,
    required this.cameraAllowed,
    required this.locationAllowed,
    required this.notificationAllowed,
  });

  PermissionState.initial()
      : storageAllowed = false,
        cameraAllowed = false,
        locationAllowed = false,
        notificationAllowed = false;
}
