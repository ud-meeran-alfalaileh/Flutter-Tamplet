import 'dart:ui';

import 'package:flutter_templet/src/config/sizes/size_box_extension.dart';
import 'package:flutter_templet/src/config/sizes/sizes.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class Constants {
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();
  static bool isVideoFile(String file) {
    return file.endsWith('.mp4') ||
        file.toLowerCase().endsWith('.mov') ||
        file.toLowerCase().endsWith('.temp') ||
        file.toLowerCase().endsWith('.mp4') ||
        file.toLowerCase().endsWith('.MOV') ||
        file.toLowerCase().endsWith('.m3u8') ||
        file.toLowerCase().endsWith('.avi') ||
        file.toLowerCase().endsWith('.wmv') ||
        file.toLowerCase().endsWith('.webm');
  }

  static void showErrorDialog({
    required BuildContext context,
    required String msg,
    String? buttonTitle,
    Color? textColor,
  }) {
    showDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(
          msg,
          style: TextStyle(color: textColor ?? Colors.black, fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            child: Text(buttonTitle ?? 'Ok'),
          ),
        ],
      ),
    );
  }

  static void showToast({
    required String msg,
    Color? color,
    ToastGravity? gravity,
    Color? textColor,
  }) {
    Fluttertoast.showToast(
      toastLength: Toast.LENGTH_LONG,
      msg: msg,
      textColor: textColor ?? AppColors.white,
      backgroundColor: color ?? AppColors.primary,
      gravity: gravity ?? ToastGravity.BOTTOM,
    );
  }

  static void showErrorToast({
    required String msg,
    Color? color,
    ToastGravity? gravity,
    Color? textColor,
  }) {
    Fluttertoast.showToast(
      toastLength: Toast.LENGTH_LONG,
      msg: msg,

      textColor: textColor ?? AppColors.white,
      backgroundColor: color ?? AppColors.red,
      gravity: gravity ?? ToastGravity.BOTTOM,
    );
  }

  static void showSuccessToast({
    required BuildContext context,
    required String msg,
    Color? color,
    ToastGravity? gravity,
    Color? textColor,
  }) {
    final fToast = FToast()..init(context);
    fToast.removeCustomToast(); // replace any toast already showing

    fToast.showToast(
      gravity: gravity ?? ToastGravity.BOTTOM,
      toastDuration: const Duration(milliseconds: 3500),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        // A plain colour box has square corners
        color: color ?? Colors.black,
        child: Text(
          msg,
          textAlign: TextAlign.center,

          style: TextStyle(
            color: textColor ?? AppColors.white,
            fontSize: 20,
            fontFamily: 'BarlowCondensed',
          ),
        ),
      ),
    );
  }

  static SizedBox loadingWidget(BuildContext context) {
    return SizedBox(
      width: context.screenWidth,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: context.screenHeight,
          padding: const EdgeInsets.symmetric(vertical: 20),
          color: Colors.white.withValues(alpha: .1),
          child: Center(
            child: SizedBox(
              width: context.screenWidth * .2,
              height: context.screenWidth * .2,
              child: CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 4,
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Center emptyWidget({
    required BuildContext context,
    required String title,
    double fontSize = 20,
    Color? imageColor,
    String? image,
    IconData? icon,
    String? subTitle,
    double? imgWidth,
    double? imgHeight,
    required double width,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 24.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Layered Visual Container with Icon
                  image == null
                      ? Icon(
                          icon ?? Icons.receipt_long_outlined,
                          size: 48,
                          color: AppColors.primary,
                        )
                      : Center(
                          child: Image.asset(
                            image,
                            width: imgWidth ?? 48,
                            height: imgHeight ?? 48,
                            fit: BoxFit.contain,
                          ),
                        ),
                  24.0.kH,
                  // Title
                  if (title != '')
                    Text(
                      title,
                      overflow: TextOverflow.clip,
                      style: TextStyle(
                        fontSize: fontSize,
                        fontFamily: 'BarlowCondensed',

                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.2,
                      ),
                    ),
                  // Subtitle
                  if (subTitle != null && subTitle != '') ...[
                    8.0.kH,

                    Text(
                      subTitle,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.clip,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        // fontFamily: 'BarlowCondensed',
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                    ),
                    40.0.kH,
                  ],
                  // Action Button
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
