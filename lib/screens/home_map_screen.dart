import 'package:flutter/material.dart';
import 'package:tuduynhi/l10n/app_strings.dart';
import 'package:tuduynhi/navigation/level_screen_factory.dart';
import 'package:tuduynhi/theme/app_assets.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/effects.dart';
import 'package:tuduynhi/widgets/interactive_mascot_guide.dart';
import 'package:tuduynhi/widgets/main_app_toolbar.dart';

class HomeMapScreen extends StatefulWidget {
  const HomeMapScreen({super.key});

  @override
  State<HomeMapScreen> createState() => _HomeMapScreenState();
}

class _HomeMapScreenState extends State<HomeMapScreen> {
  final _scrollController = ScrollController();

  static const _levels = [
    _LevelNode(
      number: 1,
      top: 0.80,
      left: 0.22,
      status: _LevelStatus.completed,
    ),
    _LevelNode(
      number: 2,
      top: 0.68,
      left: 0.58,
      status: _LevelStatus.active,
    ),
    _LevelNode(
      number: 3,
      top: 0.56,
      left: 0.32,
      status: _LevelStatus.active,
    ),
    _LevelNode(
      number: 4,
      top: 0.44,
      left: 0.68,
      status: _LevelStatus.active,
    ),
    _LevelNode(
      number: 5,
      top: 0.32,
      left: 0.26,
      status: _LevelStatus.active,
    ),
    _LevelNode(
      number: 6,
      top: 0.20,
      left: 0.62,
      status: _LevelStatus.active,
    ),
    _LevelNode(
      number: 7,
      top: 0.08,
      left: 0.50,
      status: _LevelStatus.boss,
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToActiveLevel());
  }

  void _scrollToActiveLevel() {
    if (!_scrollController.hasClients) return;
    final mapHeight = MediaQuery.sizeOf(context).height * 2.2;
    final viewport = _scrollController.position.viewportDimension;
    // Cuộn để thấy cả mức 1 (0.80) và mức 2 (0.68)
    const focusTop = 0.74;
    final target = (mapHeight * focusTop - viewport * 0.5).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
    _scrollController.jumpTo(target);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _openLevel(_LevelNode level) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => buildLevelScreen(level.number),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final mapCacheWidth =
        (MediaQuery.sizeOf(context).width *
                MediaQuery.devicePixelRatioOf(context))
            .round();

    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: Color(0xFF8BC34A)),
        Positioned.fill(
          child: Image.asset(
            AppAssets.mapBackground,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            filterQuality: FilterQuality.medium,
            cacheWidth: mapCacheWidth,
          ),
        ),
        Column(
          children: [
            const SafeArea(
              bottom: false,
              child: MainAppToolbar(),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.only(bottom: 72 + bottomInset),
                child: SizedBox(
                  height: MediaQuery.sizeOf(context).height * 2.2,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _MapPathPainter(),
                        ),
                      ),
                      ..._levels.map(_buildLevelNode),
                      InteractiveMascotGuide(
                        message: context.s.mapWelcome,
                        padding: const EdgeInsets.only(left: 12, bottom: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLevelNode(_LevelNode level) {
    final size = level.status == _LevelStatus.boss
        ? 128.0
        : level.status == _LevelStatus.active
            ? 96.0
            : 80.0;

    return Positioned(
      top: level.top * MediaQuery.sizeOf(context).height * 2.2,
      left: level.left * MediaQuery.sizeOf(context).width - size / 2,
      child: PressableBubble(
        enabled: level.status != _LevelStatus.locked,
        onTap: () => _openLevel(level),
        child: _wrapLevelEffects(
          level.status,
          Column(
            children: [
            if (level.status == _LevelStatus.completed)
              const Row(
                children: [
                  Icon(Icons.star, color: Color(0xFFFFC107), size: 24),
                  Icon(Icons.star, color: Color(0xFFFFC107), size: 24),
                  Icon(Icons.star, color: Color(0xFFFFC107), size: 24),
                ],
              ),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  _levelBubble(level, size),
                  if (level.status == _LevelStatus.active)
                    Positioned(
                      top: -8,
                      right: -8,
                      child: BounceBadge(label: context.s.mapNowBadge),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              _levelLabel(level),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wrapLevelEffects(_LevelStatus status, Widget child) {
    if (status == _LevelStatus.locked) {
      return Opacity(
        opacity: 0.7,
        child: ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0, 0, 0, 1, 0,
          ]),
          child: child,
        ),
      );
    }
    if (status == _LevelStatus.active) {
      return BounceSlowAnimation(child: child);
    }
    return child;
  }

  Widget _levelBubble(_LevelNode level, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _nodeColor(level.status),
        shape: level.status == _LevelStatus.boss ? BoxShape.rectangle : BoxShape.circle,
        borderRadius:
            level.status == _LevelStatus.boss ? BorderRadius.circular(32) : null,
        border: Border.all(
          color: _nodeBorder(level.status),
          width: level.status == _LevelStatus.boss ? 8 : 4,
        ),
        boxShadow: [
          BoxShadow(
            color: level.status == _LevelStatus.active
                ? AppColors.secondaryContainer.withValues(alpha: 0.4)
                : Colors.black.withValues(alpha: 0.2),
            offset: Offset(0, level.status == _LevelStatus.active ? 12 : 6),
            blurRadius: level.status == _LevelStatus.active ? 15 : 0,
          ),
        ],
      ),
      child: level.status == _LevelStatus.locked
          ? const Icon(Icons.lock, color: AppColors.outline, size: 36)
          : level.status == _LevelStatus.boss
              ? const Icon(
                  Icons.workspace_premium,
                  color: AppColors.tertiaryFixedDim,
                  size: 48,
                )
              : Center(
                  child: Text(
                    '${level.number}',
                    style: AppTypography.displayHero.copyWith(
                      fontSize: level.status == _LevelStatus.active ? 42 : 28,
                      color: level.status == _LevelStatus.active
                          ? AppColors.onSecondaryContainer
                          : Colors.white,
                    ),
                  ),
                ),
    );
  }

  Widget _levelLabel(_LevelNode level) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: level.status == _LevelStatus.active
            ? AppColors.secondaryContainer
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: level.status == _LevelStatus.active
              ? AppColors.onSecondaryContainer
              : AppColors.primary,
          width: level.status == _LevelStatus.active ? 4 : 2,
        ),
      ),
      child: Text(
        level.label(context),
        style: AppTypography.labelBold.copyWith(
          fontSize: 12,
          color: level.status == _LevelStatus.active
              ? AppColors.onSecondaryContainer
              : AppColors.primary,
        ),
      ),
    );
  }

  Color _nodeColor(_LevelStatus status) {
    return switch (status) {
      _LevelStatus.completed => AppColors.primaryContainer,
      _LevelStatus.active => AppColors.secondaryContainer,
      _LevelStatus.locked => AppColors.outlineVariant,
      _LevelStatus.boss => AppColors.inverseSurface,
    };
  }

  Color _nodeBorder(_LevelStatus status) {
    return switch (status) {
      _LevelStatus.completed => AppColors.primary,
      _LevelStatus.active => AppColors.onSecondaryContainer,
      _LevelStatus.locked => AppColors.outline,
      _LevelStatus.boss => AppColors.tertiary,
    };
  }
}

enum _LevelStatus { completed, active, locked, boss }

class _LevelNode {
  const _LevelNode({
    required this.number,
    required this.top,
    required this.left,
    required this.status,
  });

  final int number;
  final double top;
  final double left;
  final _LevelStatus status;

  String label(BuildContext context) =>
      context.s.mapLevelLabels[number - 1];
}

class _MapPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x666E5C00)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.88)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.82,
        size.width * 0.6,
        size.height * 0.75,
      )
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.68,
        size.width * 0.3,
        size.height * 0.62,
      )
      ..quadraticBezierTo(
        size.width * 0.65,
        size.height * 0.52,
        size.width * 0.7,
        size.height * 0.49,
      )
      ..quadraticBezierTo(
        size.width * 0.3,
        size.height * 0.38,
        size.width * 0.25,
        size.height * 0.36,
      )
      ..quadraticBezierTo(
        size.width * 0.6,
        size.height * 0.24,
        size.width * 0.5,
        size.height * 0.06,
      );

    canvas.drawPath(
      _dashPath(path, dashArray: [16, 16]),
      paint,
    );
  }

  Path _dashPath(Path source, {required List<double> dashArray}) {
    final dashed = Path();
    for (final metric in source.computeMetrics()) {
      var distance = 0.0;
      var draw = true;
      while (distance < metric.length) {
        final length = dashArray[draw ? 0 : 1];
        final end = distance + length;
        if (draw) {
          dashed.addPath(
            metric.extractPath(distance, end.clamp(0, metric.length)),
            Offset.zero,
          );
        }
        distance = end;
        draw = !draw;
      }
    }
    return dashed;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
