import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/screens/main_shell_screen.dart';
import 'package:tuduynhi/services/app_settings_service.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';
import 'package:tuduynhi/widgets/onboarding_cta_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _onStart(BuildContext context) async {
    await AppSettingsService.instance.completeOnboarding();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const MainShellScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Column(
                  children: [
                    // Vùng mascot — nền tròn đơn giản
                    Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryContainer.withValues(alpha: 0.25),
                        border: Border.all(
                          color: AppColors.primary,
                          width: 3,
                        ),
                      ),
                      child: const Center(
                        child: MascotImage(size: 180),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _chip('1+1=2'),
                        const SizedBox(width: 12),
                        _chip('π'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Card nội dung — Container trắng + Text
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: AppColors.onBackground,
                          width: 4,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            s.onboardingTitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.headlineLgMobile.copyWith(
                              fontSize: 24,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            s.onboardingBody,
                            textAlign: TextAlign.center,
                            style: AppTypography.bodyMain.copyWith(
                              fontSize: 17,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: OnboardingCtaButton(
                label: s.getStarted,
                onPressed: () => _onStart(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.onSecondaryContainer, width: 2),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF544600),
        ),
      ),
    );
  }
}
