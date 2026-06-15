import 'package:flutter/material.dart';
import 'package:tuduynhi/bootstrap/app_startup.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/screens/app_gate_screen.dart';
import 'package:tuduynhi/services/app_settings_service.dart';
import 'package:tuduynhi/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppStartup.warmUp();
  runApp(const ToanTuDuyNhiApp());
}

class ToanTuDuyNhiApp extends StatelessWidget {
  const ToanTuDuyNhiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSettingsService.instance,
      builder: (context, _) {
        final settings = AppSettingsService.instance;
        final strings = AppStrings.of(settings.locale);

        return AppStringsScope(
          strings: strings,
          child: MaterialApp(
            title: strings.appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            locale: settings.locale,
            supportedLocales: const [
              Locale('vi'),
              Locale('en'),
            ],
            home: const AppGateScreen(),
          ),
        );
      },
    );
  }
}
