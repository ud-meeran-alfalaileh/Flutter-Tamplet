import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

part 'permission_state.dart';

class PermissionCubit extends Cubit<PermissionState> {
  PermissionCubit() : super(PermissionState.initial());
  static PermissionCubit get(BuildContext context) => BlocProvider.of(context);

  // Request permissions
  Future<void> requestPermissions(BuildContext context) async {
    await requestStoragePermission();
    await requestCameraPermission(context);
    await requestNotificationPermission(context);
  }

  Future<void> requestStoragePermission() async {
    PermissionStatus status;

    if (Platform.isAndroid) {
      final sdkInt =
          (await MethodChannel('flutter/platform')
              .invokeMethod<int>('getSdkInt')) ??
          0;
      if (sdkInt >= 33) {
        // For Android 13+ use photos permission
        status = await Permission.photos.request();
      } else {
        status = await Permission.storage.request();
      }
    } else {
      // iOS or other platforms
      status = await Permission.photos.request();
    }

    if (status.isDenied) {
      // You can optionally show a dialog here explaining why the permission is needed
      await Permission.storage.request();
    } else if (status.isPermanentlyDenied) {
      // Show dialog to open app settings
      openAppSettings();
    }

    emit(
      PermissionState(
        storageAllowed: status.isGranted,
        cameraAllowed: state.cameraAllowed,
        locationAllowed: state.locationAllowed,
        notificationAllowed: state.notificationAllowed,
      ),
    );
  }

  // Handle camera permission
  Future<void> requestCameraPermission(BuildContext context) async {
    var status = await Permission.camera.status;

    if (status.isDenied) {
      await Permission.camera.request();
    }

    emit(
      PermissionState(
        storageAllowed: state.storageAllowed,
        cameraAllowed: status.isGranted,
        locationAllowed: state.locationAllowed,
        notificationAllowed: state.notificationAllowed,
      ),
    );
  }

  // Handle location permission

  // Handle notification permission
  Future<void> requestNotificationPermission(BuildContext context) async {
    final status = await Permission.notification.request();

    if (status.isPermanentlyDenied || status.isDenied) {}

    emit(
      PermissionState(
        storageAllowed: state.storageAllowed,
        cameraAllowed: state.cameraAllowed,
        locationAllowed: state.locationAllowed,
        notificationAllowed: status.isGranted,
      ),
    );
  }

  // Show a dialog when permission is permanently denied
}
