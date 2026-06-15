import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tuduynhi/bootstrap/app_startup.dart';
import 'package:tuduynhi/screens/language_screen.dart';
import 'package:tuduynhi/screens/main_shell_screen.dart';
import 'package:tuduynhi/services/app_settings_service.dart';
import 'package:tuduynhi/theme/app_colors.dart';

class AppGateScreen extends StatefulWidget {
  const AppGateScreen({super.key});

  @override
  State<AppGateScreen> createState() => _AppGateScreenState();
}

class _AppGateScreenState extends State<AppGateScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(_bootstrap());
  }

  Future<void> _bootstrap() async {
    await Future.wait([
      AppSettingsService.instance.ensureLoaded(),
    ]);
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(AppStartup.precacheShellAssets(context));
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsService.instance;

    if (!settings.isLoaded) {
      return const Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primaryFixed, AppColors.background],
            ),
          ),
          child: SizedBox.expand(),
        ),
      );
    }

    if (!settings.isOnboardingComplete) {
      return const LanguageScreen();
    }

    return const MainShellScreen();
  }
}
