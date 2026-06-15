import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/theme/app_colors.dart';

/// Đóng màn game, quay về bản đồ (main shell).
void exitGameToMap(BuildContext context) {
  final navigator = Navigator.of(context);
  if (!navigator.canPop()) return;
  navigator.pop();
}

/// Đóng dialog hoàn thành rồi quay về bản đồ.
void exitGameToMapAfterDialog(BuildContext context) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) navigator.pop();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;
    final nav = Navigator.of(context);
    if (nav.canPop()) nav.pop();
  });
}

/// Dialog khi hoàn thành 10/10 câu — nút quay về bản đồ (main).
Future<void> showGameCompleteDialog({
  required BuildContext context,
  required int gameId,
}) {
  final s = context.s;
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black54,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.onSurfaceVariant, width: 3),
      ),
      title: Text(
        s.dialogCompleteTitle,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22,
          color: AppColors.onBackground,
        ),
      ),
      content: Text(
        s.gameCompleteDialog(gameId),
        style: const TextStyle(
          fontSize: 16,
          height: 1.4,
          color: AppColors.onBackground,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => exitGameToMapAfterDialog(context),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.secondaryContainer,
            foregroundColor: AppColors.onSecondaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xFF544600), width: 2),
            ),
          ),
          child: Text(
            s.dialogBackToMap,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Hiện dialog sau khi xong câu 10 — delay nhẹ để tránh xung đột SnackBar/rebuild.
Future<void> presentGameCompleteDialog({
  required BuildContext context,
  required int gameId,
}) async {
  await Future<void>.delayed(const Duration(milliseconds: 100));
  if (!context.mounted) return;
  await showGameCompleteDialog(context: context, gameId: gameId);
}

/// Nút dự phòng trên keypad khi đã xong — quay thẳng về bản đồ.
void onGameFinishedAction({required BuildContext context}) {
  exitGameToMap(context);
}
