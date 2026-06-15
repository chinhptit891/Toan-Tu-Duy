import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/widgets/game_toolbar.dart';
import 'package:tuduynhi/widgets/interactive_mascot_guide.dart';

/// Layout chuẩn: toolbar + nội dung + mascot trái + background ảnh.
class GameScreenScaffold extends StatelessWidget {
  const GameScreenScaffold({
    super.key,
    required this.title,
    required this.mascotMessage,
    required this.child,
    this.backgroundAsset,
    this.overlayColor,
    this.backgroundColor,
    this.mascotSize = 64,
    this.mascotRevealTrigger = 0,
    this.mascotAutoHideAfter = const Duration(seconds: 4),
    this.scrollable = false,
    this.bottomBar,
    this.contentPadding = const EdgeInsets.fromLTRB(20, 12, 20, 96),
    this.stackOverlay,
  });

  final String title;
  final String mascotMessage;
  final Widget child;
  final String? backgroundAsset;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double mascotSize;
  final int mascotRevealTrigger;
  final Duration mascotAutoHideAfter;
  final bool scrollable;
  final Widget? bottomBar;
  final EdgeInsets contentPadding;
  final List<Widget>? stackOverlay;

  @override
  Widget build(BuildContext context) {
    final content = scrollable
        ? SingleChildScrollView(padding: contentPadding, child: child)
        : Padding(padding: contentPadding, child: child);

    final body = Column(
      children: [
        GameToolbar(title: title),
        Expanded(
          child: Stack(
            children: [
              content,
              ...?stackOverlay,
              InteractiveMascotGuide(
                message: mascotMessage,
                mascotSize: mascotSize,
                revealTrigger: mascotRevealTrigger,
                autoHideAfter: mascotAutoHideAfter,
              ),
            ],
          ),
        ),
        ?bottomBar,
      ],
    );

    if (backgroundAsset != null) {
      return Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(backgroundAsset!, fit: BoxFit.cover),
            if (overlayColor != null) ColoredBox(color: overlayColor!),
            SafeArea(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? AppColors.background,
      body: SafeArea(child: body),
    );
  }
}
