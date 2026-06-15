import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/services/game_progress_service.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/effects.dart';
import 'package:tuduynhi/widgets/main_app_toolbar.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';

class TrophyScreen extends StatefulWidget {
  const TrophyScreen({super.key});

  @override
  State<TrophyScreen> createState() => _TrophyScreenState();
}

class _TrophyScreenState extends State<TrophyScreen> {
  @override
  void initState() {
    super.initState();
    GameProgressService.instance.addListener(_onProgress);
  }

  @override
  void dispose() {
    GameProgressService.instance.removeListener(_onProgress);
    super.dispose();
  }

  void _onProgress() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final progress = GameProgressService.instance;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryFixed, AppColors.background],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const MainAppToolbar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 72 + bottomInset),
                child: Column(
                  children: [
                    _buildAvatar(),
                    const SizedBox(height: 32),
                    _buildProgressCard(progress),
                    const SizedBox(height: 32),
                    _buildAchievements(progress),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    final s = context.s;
    return Column(
      children: [
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.secondaryFixed,
            border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
            boxShadow: const [
              BoxShadow(
                color: AppColors.secondaryFixedDim,
                offset: Offset(0, 8),
                blurRadius: 0,
              ),
            ],
          ),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryContainer,
              border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
            ),
            child: const ClipOval(child: MascotImage(size: 136)),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          s.trophyAvatarName,
          style: AppTypography.headlineLgMobile.copyWith(
            fontSize: 28,
            color: AppColors.onBackground,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(GameProgressService progress) {
    final s = context.s;
    final percent = progress.completionPercent;
    final perQuestion = GameProgressService.percentPerQuestion;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(48),
            border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
            boxShadow: const [
              BoxShadow(
                color: AppColors.outlineVariant,
                offset: Offset(0, 6),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.trophyCompletionLabel,
                    style: AppTypography.bodyLarge.copyWith(
                      fontSize: 18,
                      color: AppColors.onBackground,
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                s.trophyProgressDetail(
                  progress.totalCompleted,
                  GameProgressService.totalQuestions,
                  perQuestion.toStringAsFixed(1),
                ),
                style: AppTypography.bodyMain.copyWith(
                  fontSize: 13,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: CandyStripeProgress(
                  value: percent / 100,
                  height: 24,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.onPrimaryContainer,
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Text(
              s.trophyProgressPill,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.onPrimary,
                letterSpacing: 0.7,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievements(GameProgressService progress) {
    final s = context.s;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
        boxShadow: const [
          BoxShadow(
            color: AppColors.outlineVariant,
            offset: Offset(0, 6),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            s.trophyAchievementsTitle,
            textAlign: TextAlign.center,
            style: AppTypography.headlineLgMobile.copyWith(
              fontSize: 28,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            s.trophyAchievementsHint,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMain.copyWith(
              fontSize: 13,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          ...kGameAchievements.map((a) => _achievementTile(a, progress)),
        ],
      ),
    );
  }

  Widget _achievementTile(GameAchievement a, GameProgressService progress) {
    final s = context.s;
    final unlocked = progress.isGameComplete(a.gameId);
    final done = progress.completedPerGame[a.gameId - 1];
    final title = s.achievementTitle(a.gameId);
    final desc = s.achievementDesc(a.gameId);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: unlocked
            ? AppColors.surfaceContainer
            : AppColors.surfaceContainerHigh.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: unlocked
              ? AppColors.onSecondaryFixedVariant
              : AppColors.outlineVariant,
          width: 4,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: unlocked ? a.iconBg : AppColors.outlineVariant,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.onSecondaryFixedVariant,
                width: 4,
              ),
              boxShadow: unlocked
                  ? [
                      BoxShadow(
                        color: a.iconFg.withValues(alpha: 0.4),
                        offset: const Offset(0, 4),
                        blurRadius: 0,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              unlocked ? a.icon : Icons.lock,
              color: unlocked ? a.iconFg : AppColors.outline,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: unlocked
                        ? AppColors.onBackground
                        : AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  unlocked ? desc : s.trophyLockedAchievement(done, desc),
                  style: AppTypography.bodyMain.copyWith(
                    fontSize: 14,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
