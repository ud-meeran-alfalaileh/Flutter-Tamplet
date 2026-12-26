import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/app_colors.dart';

class AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String title;
  final Widget? prefixData;
  final Widget? suffixIcons;
  final bool? enableText;
  final bool? visible;
  final int? maxline;
  final TextDirection? textDirection;

  final int? minLine;
  final double? maxLength;
  final bool? isRequired;
  final List<TextInputFormatter>? inputFormat;
  final TextInputType textInpuType;
  final TextInputAction textInputAction;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?) validator;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.enableText,
    this.maxLength,
    this.inputFormat,
    this.visible,
    this.maxline,
    this.minLine,
    this.isRequired,
    required this.title,
    this.prefixData,
    required this.textInpuType,
    required this.textInputAction,
    this.suffixIcons,
    required this.validator,
    this.onFieldSubmitted,
    this.textDirection,
  });

  Widget _buildRequiredTitle(bool isTablet) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: isTablet ? 20 : 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          '*',
          style: TextStyle(
            color: AppColors.red,
            fontSize: isTablet ? 20 : 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.shortestSide >= 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: 6.h, right: 4.w, left: 4.w),
            child: isRequired == true
                ? _buildRequiredTitle(isTablet)
                : Text(
                    title,
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: InputDecorationTheme(
                fillColor: AppColors.white,
              ),
            ),
            child: TextFormField(
              maxLines: maxline ?? 1,
              textDirection: textDirection ?? TextDirection.ltr,

              minLines: minLine ?? 1,
              inputFormatters: inputFormat,
              style: TextStyle(
                color: AppColors.secondary,
                fontWeight: FontWeight.w600,
                fontSize: isTablet ? 11 : 14,
              ),
              maxLength: maxLength?.toInt(),
              cursorColor: AppColors.primary,
              cursorWidth: 1.5,
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              obscureText: visible ?? false,
              onFieldSubmitted: onFieldSubmitted,
              textInputAction: textInputAction,
              enabled: enableText,
              keyboardType: textInpuType,
              controller: controller,
              decoration: InputDecoration(
                isDense: true,
                constraints: BoxConstraints(minHeight: isTablet ? 56 : 52),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: isTablet ? 18 : 16,
                ),
                errorMaxLines: 3,
                // Fixed: Swapped prefixData and suffixIcons to honor proper RTL/LTR widget positions
                prefixIcon: prefixData,
                suffixIcon: suffixIcons,
                alignLabelWithHint: true,
                filled: true,
                hintText: hintText,
                hintTextDirection: textDirection,

                hintStyle: TextStyle(
                  color: AppColors.secText,
                  fontSize: isTablet ? 12 : 13,
                  fontWeight: FontWeight.w500,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.secondary.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColors.red, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.red,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),

                errorStyle: TextStyle(
                  color: AppColors.red,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
