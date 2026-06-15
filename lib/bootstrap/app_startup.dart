import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tuduynhi/services/game_progress_service.dart';
import 'package:tuduynhi/theme/app_assets.dart';

/// Khởi tạo nền sau frame đầu — không chặn UI.
abstract final class AppStartup {
  static bool _started = false;

  static void warmUp() {
    if (_started) return;
    _started = true;
    unawaited(_warmUp());
  }

  static Future<void> _warmUp() async {
    await Future.wait([
      GameProgressService.instance.ensureLoaded(),
      _preloadFonts(),
    ]);
  }

  static Future<void> precacheShellAssets(BuildContext context) async {
    await Future.wait([
      precacheImage(const AssetImage(AppAssets.mapBackground), context),
      precacheImage(const AssetImage(AppAssets.mascot), context),
      precacheImage(const AssetImage(AppAssets.flagVn), context),
      precacheImage(const AssetImage(AppAssets.flagEn), context),
    ]);
  }

  static Future<void> _preloadFonts() async {
    try {
      await GoogleFonts.pendingFonts([
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800),
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
        GoogleFonts.quicksand(fontWeight: FontWeight.w700),
        GoogleFonts.quicksand(fontWeight: FontWeight.w600),
      ]);
    } on Object {
      // Font tải runtime thất bại → fallback font hệ thống.
    }
  }
}
