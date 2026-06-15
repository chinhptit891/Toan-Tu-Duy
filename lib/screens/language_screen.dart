import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/screens/onboarding_screen.dart';
import 'package:tuduynhi/services/app_settings_service.dart';
import 'package:tuduynhi/theme/app_assets.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/language_option_card.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';
import 'package:tuduynhi/widgets/onboarding_cta_button.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selected = 'vi';

  Future<void> _onNext() async {
    await AppSettingsService.instance.setLocale(Locale(_selected));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(Locale(_selected));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Bubble chào — Container + Text thường
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.onSurfaceVariant,
                    width: 3,
                  ),
                ),
                child: Text(
                  s.languageBubble,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMain.copyWith(fontSize: 15),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const MascotImage(size: 160),
            const SizedBox(height: 16),
            Text(
              s.languageTitle,
              textAlign: TextAlign.center,
              style: AppTypography.headlineLgMobile.copyWith(
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.languageSubtitle,
              style: AppTypography.bodyMain.copyWith(
                fontSize: 16,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    LanguageOptionCard(
                      flagAsset: AppAssets.flagVn,
                      label: s.languageVietnamese,
                      selected: _selected == 'vi',
                      onTap: () => setState(() => _selected = 'vi'),
                    ),
                    const SizedBox(height: 12),
                    LanguageOptionCard(
                      flagAsset: AppAssets.flagEn,
                      label: s.languageEnglish,
                      selected: _selected == 'en',
                      onTap: () => setState(() => _selected = 'en'),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: OnboardingCtaButton(
                label: s.next,
                onPressed: _onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
