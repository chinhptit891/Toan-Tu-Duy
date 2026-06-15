import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';

class MascotBubble extends StatelessWidget {
  const MascotBubble({
    super.key,
    required this.message,
    required this.mascotAsset,
    this.mascotSize = 96,
    this.bubbleOnLeft = true,
  });

  final String message;
  final String mascotAsset;
  final double mascotSize;
  final bool bubbleOnLeft;

  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      constraints: const BoxConstraints(maxWidth: 200),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onSurfaceVariant, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            offset: const Offset(0, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Text(
        message,
        style: AppTypography.bodyMain.copyWith(
          color: AppColors.onSurface,
          fontSize: 14,
        ),
      ),
    );

    final mascot = ClipOval(
      child: Image.asset(
        mascotAsset,
        width: mascotSize,
        height: mascotSize,
        fit: BoxFit.cover,
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: bubbleOnLeft
          ? [bubble, const SizedBox(width: 8), mascot]
          : [mascot, const SizedBox(width: 8), bubble],
    );
  }
}
