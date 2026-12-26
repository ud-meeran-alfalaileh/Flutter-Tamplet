import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_templet/src/config/sizes/sizes.dart';
import 'package:flutter_templet/src/core/utils/app_colors.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onTap,
    required this.title,
    this.icon,
    this.color,
    this.borderColor,
    this.textColor,
    this.iconColors,
    this.isloading = false,
    this.width,
    this.padding,
    this.size,
    this.fontWeight,
  });

  final VoidCallback? onTap;
  final String title;
  final String? icon;
  final Color? color;
  final Color? borderColor;
  final Color? textColor;
  final bool? iconColors;
  final bool isloading;
  final double? width;
  final double? size;
  final EdgeInsetsGeometry? padding;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null || isloading;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDisabled ? 0.6 : 1.0,
      child: Container(
        width: width ?? context.screenWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),

          color: color ?? AppColors.primary,
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 1.5)
              : null,
        ),
        child: ElevatedButton(
          onPressed: isDisabled
              ? null
              : () {
                  HapticFeedback.lightImpact();
                  onTap?.call();
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding:
                padding ??
                const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: isloading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : icon != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      icon!,
                      height: 20,
                      color: iconColors != null
                          ? null
                          : (textColor ?? Colors.white),
                    ),
                    const SizedBox(width: 10),

                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: AppStrings.fontFamily,
                        fontSize: size ?? 15,
                        color: textColor ?? Colors.white,
                        fontWeight: fontWeight ?? FontWeight.w700,
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppStrings.fontFamily,
                      fontSize: size ?? 15,
                      color: textColor ?? Colors.white,
                      fontWeight: fontWeight ?? FontWeight.w700,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class SmallAppButton extends StatelessWidget {
  const SmallAppButton({
    super.key,
    required this.onTap,
    required this.title,
    this.icon,
    this.color,
    this.isloading = false,
    this.padding,
    this.size,
    this.fontWeight,
  });

  final VoidCallback? onTap;
  final String title;
  final String? icon;
  final Color? color;
  final bool isloading;
  final EdgeInsetsGeometry? padding;
  final double? size;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null || isloading;
    // Light lavender/purple accent color taken directly from your UI elements
    final themeAccentColor = color ?? AppColors.primary.withValues(alpha: 0.1);
    final themeTextColor = AppColors.primary;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: isDisabled ? 0.5 : 1.0,
      child: ElevatedButton(
        onPressed: isDisabled
            ? null
            : () {
                HapticFeedback.lightImpact();
                onTap?.call();
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: themeAccentColor,
          elevation: 0,
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: isloading
            ? SizedBox(
                height: 14,
                width: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(themeTextColor),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Image.asset(icon!, height: 16, color: themeTextColor),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: AppStrings.fontFamily,
                      fontSize: size ?? 13,
                      color: themeTextColor,
                      fontWeight: fontWeight ?? FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
