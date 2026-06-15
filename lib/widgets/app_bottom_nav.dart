import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/theme/app_colors.dart';import 'package:tuduynhi/theme/app_typography.dart';

enum AppTab { map, trophy }

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.current,
    required this.onChanged,
    this.overlay = false,
  });

  final AppTab current;
  final ValueChanged<AppTab> onChanged;
  /// true khi tab Bản Đồ: thanh nav nổi trên map, không bo góc gây hở nền.
  final bool overlay;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final s = context.s;

    return Container(
      decoration: BoxDecoration(
        color: overlay
            ? Colors.white.withValues(alpha: 0.96)
            : Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.onSurfaceVariant.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            offset: Offset(0, -4),
            blurRadius: 12,
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(12, 10, 12, 12 + bottomInset),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            icon: Icons.map,
            label: s.tabMap,
            active: current == AppTab.map,
            onTap: () => onChanged(AppTab.map),
          ),
          _navItem(
            icon: Icons.workspace_premium,
            label: s.tabTrophy,
            active: current == AppTab.trophy,
            onTap: () => onChanged(AppTab.trophy),
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    final color =
        active ? AppColors.onSecondaryContainer : AppColors.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTypography.labelBold.copyWith(
                  fontSize: 14,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
