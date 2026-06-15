import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/theme/app_colors.dart';import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';

/// Toolbar chung cho màn Bản Đồ và Cúp (theo Figma màn Cúp).
class MainAppToolbar extends StatelessWidget {
  const MainAppToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        border: Border(
          bottom: BorderSide(color: AppColors.onSurfaceVariant, width: 4),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 6),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.onSecondaryFixedVariant,
                width: 4,
              ),
            ),
            child: const ClipOval(child: MascotImage(size: 48)),
          ),
          const SizedBox(width: 12),
          Text(
            context.s.toolbarTitle,            style: AppTypography.displayHero.copyWith(
              fontSize: 24,
              height: 1.1,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
