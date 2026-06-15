import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_colors.dart';
import 'package:tuduynhi/theme/app_typography.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';

class FloatAnimation extends StatefulWidget {
  const FloatAnimation({
    super.key,
    required this.child,
    this.amplitude = 10,
    this.duration = const Duration(seconds: 3),
    this.rotate = false,
  });

  final Widget child;
  final double amplitude;
  final Duration duration;
  final bool rotate;

  @override
  State<FloatAnimation> createState() => _FloatAnimationState();
}

class _FloatAnimationState extends State<FloatAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        final y = math.sin(t * math.pi) * -widget.amplitude;
        final angle = widget.rotate ? math.sin(t * math.pi) * 0.035 : 0.0;
        return Transform.translate(
          offset: Offset(0, y),
          child: Transform.rotate(angle: angle, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class BounceSlowAnimation extends StatefulWidget {
  const BounceSlowAnimation({super.key, required this.child});

  final Widget child;

  @override
  State<BounceSlowAnimation> createState() => _BounceSlowAnimationState();
}

class _BounceSlowAnimationState extends State<BounceSlowAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        final scale = 1.05 + (t * 0.05);
        final y = -15 * t;
        return Transform.translate(
          offset: Offset(0, y),
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class PopInAnimation extends StatefulWidget {
  const PopInAnimation({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.trigger = 0,
  });

  final Widget child;
  final Duration delay;
  final int trigger;

  @override
  State<PopInAnimation> createState() => _PopInAnimationState();
}

class _PopInAnimationState extends State<PopInAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.8, end: 1.1), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.1, end: 1.0), weight: 40),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);
    _play();
  }

  @override
  void didUpdateWidget(covariant PopInAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger) _play();
  }

  Future<void> _play() async {
    _controller.reset();
    if (widget.delay > Duration.zero) await Future<void>.delayed(widget.delay);
    if (mounted) await _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

class PressableBubble extends StatefulWidget {
  const PressableBubble({
    super.key,
    required this.child,
    required this.onTap,
    this.enabled = true,
  });

  final Widget child;
  final VoidCallback onTap;
  final bool enabled;

  @override
  State<PressableBubble> createState() => _PressableBubbleState();
}

class _PressableBubbleState extends State<PressableBubble> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.enabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: widget.enabled
          ? (_) {
              setState(() => _pressed = false);
              widget.onTap();
            }
          : null,
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        curve: const Cubic(0.34, 1.56, 0.64, 1),
        child: AnimatedSlide(
          offset: _pressed ? const Offset(0, 0.08) : Offset.zero,
          duration: const Duration(milliseconds: 120),
          curve: const Cubic(0.34, 1.56, 0.64, 1),
          child: widget.child,
        ),
      ),
    );
  }
}

enum SpeechTailSide { left, right, bottomRight, bottomLeft }

class SpeechBubble extends StatelessWidget {
  const SpeechBubble({
    super.key,
    required this.text,
    this.textAlign = TextAlign.start,
    this.maxWidth = 220,
    this.tail = SpeechTailSide.left,
  });

  final String text;
  final TextAlign textAlign;
  final double maxWidth;
  final SpeechTailSide tail;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          constraints: BoxConstraints(maxWidth: maxWidth),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.onSurfaceVariant, width: 4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                offset: const Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: Text(
            text,
            textAlign: textAlign,
            style: AppTypography.bodyMain.copyWith(fontSize: 14),
          ),
        ),
        _buildTail(),
      ],
    );
  }

  Widget _buildTail() {
    return switch (tail) {
      SpeechTailSide.left => const Positioned(
          left: -14,
          top: 24,
          child: _TriangleTail(direction: _TailDirection.left),
        ),
      SpeechTailSide.right => const Positioned(
          right: -14,
          top: 24,
          child: _TriangleTail(direction: _TailDirection.right),
        ),
      SpeechTailSide.bottomRight => const Positioned(
          right: 20,
          bottom: -18,
          child: _TriangleTail(direction: _TailDirection.down),
        ),
      SpeechTailSide.bottomLeft => const Positioned(
          left: 12,
          bottom: -10,
          child: _TriangleTail(direction: _TailDirection.downLeft),
        ),
    };
  }
}

enum _TailDirection { left, right, down, downLeft }

class _TriangleTail extends StatelessWidget {
  const _TriangleTail({required this.direction});

  final _TailDirection direction;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(18, 18),
      painter: _TailPainter(direction),
    );
  }
}

class _TailPainter extends CustomPainter {
  _TailPainter(this.direction);

  final _TailDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final border = Paint()..color = AppColors.onSurfaceVariant;
    final fill = Paint()..color = Colors.white;
    final path = Path();

    switch (direction) {
      case _TailDirection.left:
        path.moveTo(0, size.height / 2);
        path.lineTo(size.width, 0);
        path.lineTo(size.width, size.height);
      case _TailDirection.right:
        path.moveTo(size.width, size.height / 2);
        path.lineTo(0, 0);
        path.lineTo(0, size.height);
      case _TailDirection.down:
        path.moveTo(size.width / 2, size.height);
        path.lineTo(0, 0);
        path.lineTo(size.width, 0);
      case _TailDirection.downLeft:
        path.moveTo(0, size.height);
        path.lineTo(size.width, size.height);
        path.lineTo(0, 0);
    }
    path.close();
    canvas.drawPath(path, border);
    canvas.drawPath(path.shift(const Offset(2, -2)), fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CandyStripeProgress extends StatefulWidget {
  const CandyStripeProgress({
    super.key,
    required this.value,
    this.height = 16,
    this.color = AppColors.primary,
    this.backgroundColor = AppColors.surfaceContainerHighest,
  });

  final double value;
  final double height;
  final Color color;
  final Color backgroundColor;

  @override
  State<CandyStripeProgress> createState() => _CandyStripeProgressState();
}

class _CandyStripeProgressState extends State<CandyStripeProgress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: widget.height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: widget.backgroundColor),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: widget.value.clamp(0, 1),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _StripePainter(
                      color: widget.color,
                      offset: _controller.value * 28,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StripePainter extends CustomPainter {
  _StripePainter({required this.color, required this.offset});

  final Color color;
  final double offset;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    canvas.drawRect(Offset.zero & size, paint);
    final stripe = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 10;
    for (var x = -size.height + offset; x < size.width + size.height; x += 20) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), stripe);
    }
  }

  @override
  bool shouldRepaint(covariant _StripePainter oldDelegate) =>
      oldDelegate.offset != offset;
}

class PulseGlow extends StatefulWidget {
  const PulseGlow({super.key, required this.child, this.color});

  final Widget child;
  final Color? color;

  @override
  State<PulseGlow> createState() => _PulseGlowState();
}

class _PulseGlowState extends State<PulseGlow> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final glowColor = widget.color ?? AppColors.secondaryContainer;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_controller.value);
        return Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: glowColor.withValues(alpha: (1 - t) * 0.7),
                blurRadius: 10 + (t * 10),
                spreadRadius: t * 6,
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class MascotGuide extends StatelessWidget {
  const MascotGuide({
    super.key,
    required this.message,
    this.mascotSize = 96,
    this.bubbleOnLeft = false,
    this.floatMascot = true,
    this.popIn = true,
    this.tail = SpeechTailSide.left,
  });

  final String message;
  final double mascotSize;
  final bool bubbleOnLeft;
  final bool floatMascot;
  final bool popIn;
  final SpeechTailSide tail;

  @override
  Widget build(BuildContext context) {
    final bubble = SpeechBubble(text: message, tail: tail);
    final mascot = floatMascot
        ? FloatAnimation(child: MascotImage(size: mascotSize))
        : MascotImage(size: mascotSize);

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: bubbleOnLeft
          ? [bubble, const SizedBox(width: 8), mascot]
          : [mascot, const SizedBox(width: 8), bubble],
    );

    if (!popIn) return row;
    return PopInAnimation(
      delay: const Duration(milliseconds: 500),
      child: row,
    );
  }
}

class GemContainer extends StatelessWidget {
  const GemContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.onSecondaryFixedVariant, width: 4),
        boxShadow: [
          const BoxShadow(
            color: Color(0x26FFFFFF),
            offset: Offset(0, 8),
            blurRadius: 0,
            spreadRadius: -4,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            offset: const Offset(0, 8),
            blurRadius: 16,
          ),
        ],
      ),
      child: child,
    );
  }
}

class BounceBadge extends StatefulWidget {
  const BounceBadge({
    super.key,
    required this.label,
    this.backgroundColor = AppColors.error,
  });

  final String label;
  final Color backgroundColor;

  @override
  State<BounceBadge> createState() => _BounceBadgeState();
}

class _BounceBadgeState extends State<BounceBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final y = -6 * Curves.easeInOut.transform(_controller.value);
        return Transform.translate(offset: Offset(0, y), child: child);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(
          widget.label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
