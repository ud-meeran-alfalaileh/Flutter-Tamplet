import 'package:flutter_templet/src/config/localization/language/languages.dart';
import 'package:flutter_templet/src/core/utils/app_colors.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:material_ui/material_ui.dart';

enum _NavIcon { home, menu, orders, account }

class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final loc = Languages.of(context)!;
    final labels = [loc.home, loc.menu, loc.orders, loc.account];

    return Material(
      color: AppColors.background,
      shape: const Border(
        top: BorderSide(color: AppColors.lightGrey, width: 1),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            // Stops the items spreading too far apart on tablets.
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  for (final icon in _NavIcon.values)
                    Expanded(
                      child: _item(
                        icon: icon,
                        label: labels[icon.index],
                        selected: icon.index == selectedIndex,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _item({
    required _NavIcon icon,
    required String label,
    required bool selected,
  }) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: () => onSelected(icon.index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPaint(
                size: const Size.square(22),
                painter: _NavIconPainter(
                  icon: icon,
                  filled: selected,
                  color: selected ? AppColors.primary : AppColors.secText,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppStrings.fontFamily,
                  fontFamilyFallback: const ['Tajawal'],
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.primaryDark : AppColors.secText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIconPainter extends CustomPainter {
  const _NavIconPainter({
    required this.icon,
    required this.filled,
    required this.color,
  });

  final _NavIcon icon;
  final bool filled;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // All shapes are drawn on a 22 x 22 grid.
    canvas.scale(size.width / 22);

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final fill = Paint()..color = color;

    // The border is always drawn; selecting a tab only adds the fill.
    void draw(Path path) {
      if (filled) canvas.drawPath(path, fill);
      canvas.drawPath(path, line);
    }

    switch (icon) {
      case _NavIcon.home:
        draw(
          Path()
            ..moveTo(11, 2.5)
            ..lineTo(19, 9.5)
            ..lineTo(19, 19.5)
            ..lineTo(13.5, 19.5)
            ..lineTo(13.5, 13)
            ..lineTo(8.5, 13)
            ..lineTo(8.5, 19.5)
            ..lineTo(3, 19.5)
            ..lineTo(3, 9.5)
            ..close(),
        );
      case _NavIcon.menu:
        draw(Path()..addRect(const Rect.fromLTRB(4, 3.5, 18, 8)));
        canvas.drawLine(const Offset(3, 11), const Offset(19, 11), line);
        draw(Path()..addRect(const Rect.fromLTRB(4, 14, 18, 18.5)));
      case _NavIcon.orders:
        draw(Path()..addRect(const Rect.fromLTRB(4, 7, 18, 20)));
        canvas.drawPath(
          Path()
            ..moveTo(8, 7)
            ..lineTo(8, 3)
            ..lineTo(14, 3)
            ..lineTo(14, 7),
          line,
        );
      case _NavIcon.account:
        draw(Path()..addRect(const Rect.fromLTRB(7, 3, 15, 10.5)));
        // Stays open at the bottom; the fill closes it by itself.
        draw(
          Path()
            ..moveTo(4, 20)
            ..lineTo(4, 14.5)
            ..lineTo(18, 14.5)
            ..lineTo(18, 20),
        );
    }
  }

  @override
  bool shouldRepaint(_NavIconPainter oldDelegate) =>
      oldDelegate.filled != filled || oldDelegate.color != color;
}
