import 'package:flutter_templet/src/config/sizes/size_box_extension.dart';
import 'package:flutter_templet/src/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String title;
  final T? selectedValue;
  final List<T> items;
  final String Function(T) itemLabel;
  final String? type;
  final GlobalKey<FormState>? formKey;
  final String? Function(T?)? validator;
  final Function(T?) onChanged;
  final bool? isRequired;

  const CustomDropdown({
    super.key,
    required this.title,
    required this.selectedValue,
    required this.items,
    required this.validator,
    required this.itemLabel,
    required this.onChanged,
    this.type,
    this.formKey,
    this.isRequired,
  });

  Widget _buildRequiredTitle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 4),
        Text(
          '*',
          style: TextStyle(
            color: AppColors.red,
            fontSize: 14,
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
            padding: EdgeInsets.only(bottom: 6, right: 4, left: 4),
            child: isRequired == true
                ? _buildRequiredTitle()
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
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(8),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: DropdownButtonFormField<T>(
            dropdownColor: AppColors.white,
            iconEnabledColor: AppColors.primary,
            iconDisabledColor: Colors.grey,
            key: formKey,
            initialValue: selectedValue,
            validator: validator,
            isExpanded: true,
            style: TextStyle(
              color: AppColors.secondary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              isDense: true,
              alignLabelWithHint: true,
              filled: true,
              fillColor: AppColors.white,
              hintText: title,
              hintStyle: TextStyle(
                color: AppColors.secText,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: isTablet ? 20 : 15,
                horizontal: isTablet ? 20 : 15,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                  width: 1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color(0xFF6236FF),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.red, width: 1),
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.red, width: 1.5),
                borderRadius: BorderRadius.all(Radius.circular(10.r)),
              ),
              errorStyle: TextStyle(
                color: AppColors.red,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
            onChanged: onChanged,
            items: items.map<DropdownMenuItem<T>>((T item) {
              return DropdownMenuItem<T>(
                value: item,
                child: Text(
                  itemLabel(item),
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class BottomSheetSelectorFormField<T> extends FormField<T> {
  BottomSheetSelectorFormField({
    super.key,
    required String title,
    required List<T>? selectedValue,
    required double width,
    required String Function(T) label,
    required void Function(FormFieldState<T>) onTap,
    required bool isReq,
    EdgeInsets? padding,
    super.validator,
  }) : super(
         autovalidateMode: AutovalidateMode.onUserInteraction,
         builder: (FormFieldState<T> field) {
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               if (title.isNotEmpty)
                 Padding(
                   padding: EdgeInsets.only(bottom: 6, right: 4, left: 4),
                   child: isReq
                       ? Row(
                           mainAxisSize: MainAxisSize.min,
                           children: [
                             Text(
                               title,
                               style: TextStyle(
                                 color: AppColors.secondary,
                                 fontSize: 13,
                                 fontWeight: FontWeight.w600,
                               ),
                             ),
                             SizedBox(width: 4),
                             Text(
                               '*',
                               style: TextStyle(
                                 color: AppColors.red,
                                 fontSize: 14,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                           ],
                         )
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
                   borderRadius: BorderRadius.all(Radius.circular(10.r)),
                   boxShadow: [
                     BoxShadow(
                       color: Colors.black.withAlpha(8),
                       blurRadius: 14,
                       offset: const Offset(0, 4),
                     ),
                   ],
                 ),
                 child: GestureDetector(
                   onTap: () => onTap(field),
                   child: Container(
                     padding:
                         padding ??
                         EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                     decoration: BoxDecoration(
                       color: AppColors.white,
                       borderRadius: BorderRadius.all(Radius.circular(10.r)),
                       border: Border.all(
                         color: field.hasError
                             ? AppColors.red
                             : const Color.fromARGB(255, 201, 203, 207),
                         width: 1,
                       ),
                     ),
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         selectedValue == null || selectedValue.isEmpty
                             ? Expanded(
                                 child: Text(
                                   title,
                                   style: TextStyle(
                                     color: AppColors.secText,
                                     fontSize: 13,
                                     fontWeight: FontWeight.w600,
                                   ),
                                 ),
                               )
                             : SizedBox(
                                 width: width,
                                 child: SingleChildScrollView(
                                   scrollDirection: Axis.horizontal,
                                   child: Wrap(
                                     children: List.generate(
                                       selectedValue.length,
                                       (index) => Container(
                                         padding: EdgeInsets.symmetric(
                                           horizontal: 12,
                                           vertical: 6,
                                         ),
                                         margin: EdgeInsets.only(right: 8),
                                         decoration: BoxDecoration(
                                           borderRadius: BorderRadius.circular(
                                             8.r,
                                           ),
                                           color: AppColors.background,
                                         ),
                                         child: Text(
                                           label(selectedValue[index]),
                                           style: TextStyle(
                                             color: AppColors.primary,
                                             fontWeight: FontWeight.w600,
                                             fontSize: 12,
                                           ),
                                         ),
                                       ),
                                     ),
                                   ),
                                 ),
                               ),
                         Icon(
                           Icons.keyboard_arrow_down_rounded,
                           color: AppColors.primary,
                           size: 22,
                         ),
                       ],
                     ),
                   ),
                 ),
               ),
               if (field.hasError)
                 Padding(
                   padding: EdgeInsets.only(top: 6, right: 4, left: 4),
                   child: Text(
                     field.errorText!,
                     style: TextStyle(
                       color: AppColors.red,
                       fontSize: 11,
                       fontWeight: FontWeight.w500,
                     ),
                   ),
                 ),
             ],
           );
         },
       );
}

Future<void> showBlocBottomSheet({
  required BuildContext context,
  required Widget Function(ScrollController) builder,
}) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.white,
    isScrollControlled: true,
    // Modern bottom sheet layout to match the curve styling from your app snapshot
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.6,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                // Premium visual drag handle indicator
                Container(
                  height: 5,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(child: builder(ScrollController())),
              ],
            ),
          );
        },
      );
    },
  );
}

Widget globalBlocListSelector<T>({
  required List<T> items,
  required List<T> selectedItem,
  required String Function(T) label,
  required Function(T) onSelect,
  required bool isLoadingMore,
  required ScrollController controller,
  required VoidCallback onLoadMore,
  required BuildContext context,
  required String title,
}) {
  controller.addListener(() {
    if (controller.position.pixels == controller.position.maxScrollExtent) {
      onLoadMore();
    }
  });

  return SingleChildScrollView(
    controller: controller,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Color(0xFF1D0E49),
          ),
        ),
        const SizedBox(height: 16),
        selectedItem.isEmpty
            ? SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: emptyWidget(context, "", AppColors.darkGrey),
                ),
              )
            : ListView.builder(
                itemCount: items.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = items[index];
                  final isSelected = selectedItem.any(
                    (e) => (e as dynamic).id == (item as dynamic).id,
                  );

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isSelected
                              ? AppColors.primary.withValues(alpha: 0.1)
                              : AppColors.white,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              label(item),
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.black,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                      onTap: () => onSelect(item),
                    ),
                  );
                },
              ),
        if (isLoadingMore)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: CircularProgressIndicator(color: Color(0xFF6236FF)),
          ),
      ],
    ),
  );
}

Column emptyWidget(BuildContext context, String title, Color? color) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      // Image.asset(AppImages.logoV, width: context.screenWidth * .3),
      20.0.kH,
      Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.grey,
        ),
      ),
    ],
  );
}
