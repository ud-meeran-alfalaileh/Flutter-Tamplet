import 'package:material_ui/material_ui.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.onTap,
    required this.hintText,
    this.onSubmitted,
    this.color,
    this.enabled = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback? onTap;
  final bool enabled;
  final String hintText;
  final ValueChanged<String>? onSubmitted;
  final Color? color;
  final EdgeInsetsGeometry padding;

  // Use the same value as your _beige
  static const _beige = Color(0xFFEEE7DD);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        enabled: enabled,
        onTap: onTap,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: color ?? _beige,
          contentPadding: const EdgeInsets.all(15),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
