import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tuduynhi/bootstrap/app_startup.dart';
import 'package:tuduynhi/screens/home_map_screen.dart';
import 'package:tuduynhi/screens/trophy_screen.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/widgets/app_bottom_nav.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  AppTab _tab = AppTab.map;
  Widget? _trophyScreen;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(AppStartup.precacheShellAssets(context));
    });
  }

  void _onTabChanged(AppTab tab) {
    if (tab == AppTab.trophy) {
      _trophyScreen ??= const TrophyScreen();
    }
    setState(() => _tab = tab);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFF8BC34A),
      body: IndexedStack(
        index: _tab == AppTab.map ? 0 : 1,
        children: [
          const HomeMapScreen(),
          _trophyScreen ?? const _TrophyPlaceholder(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        current: _tab,
        onChanged: _onTabChanged,
        overlay: _tab == AppTab.map,
      ),
    );
  }
}

/// Giữ gradient Cúp khi chưa mở tab lần đầu — tránh build nặng lúc startup.
class _TrophyPlaceholder extends StatelessWidget {
  const _TrophyPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryFixed, AppColors.background],
        ),
      ),
      child: SizedBox.expand(),
    );
  }
}
