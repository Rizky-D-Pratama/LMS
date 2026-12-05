import 'package:flutter/material.dart';
import '../theme/app_typography.dart';

enum AppBadgeVariant { neutral, blue, green, orange, red, purple }

class AppBadge extends StatelessWidget {
  final String label;
  final AppBadgeVariant variant;
  final IconData? icon;

  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.neutral,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (variant) {
      case AppBadgeVariant.blue:
        bg = const Color(0xFF233959);
        fg = const Color(0xFF8DB8FF);
        break;
      case AppBadgeVariant.green:
        bg = const Color(0xFF1C3830);
        fg = const Color(0xFF80D3A9);
        break;
      case AppBadgeVariant.orange:
        bg = const Color(0xFF3B3020);
        fg = const Color(0xFFE9B564);
        break;
      case AppBadgeVariant.red:
        bg = const Color(0xFF432A31);
        fg = const Color(0xFFFB8B94);
        break;
      case AppBadgeVariant.purple:
        bg = const Color(0xFF302744);
        fg = const Color(0xFFB491ED);
        break;
      case AppBadgeVariant.neutral:
        bg = const Color(0xFF292E40);
        fg = const Color(0xFFB9C4D9);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTypography.caption.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
