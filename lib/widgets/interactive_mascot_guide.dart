import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tuduynhi/widgets/effects.dart';
import 'package:tuduynhi/widgets/mascot_image.dart';

/// Mascot cố định góc trái; bubble bên phải; đuôi nhọn trỏ về mascot.
/// Bubble tự ẩn sau [autoHideAfter], bấm mascot để bật/tắt lại.
class InteractiveMascotGuide extends StatefulWidget {
  const InteractiveMascotGuide({
    super.key,
    required this.message,
    this.mascotSize = 72,
    this.bubbleOnLeft = false,
    this.tail = SpeechTailSide.left,
    this.autoHideAfter = const Duration(seconds: 4),
    this.showOnStart = true,
    this.alignment = Alignment.bottomLeft,
    this.padding = const EdgeInsets.only(left: 12, bottom: 8),
    this.revealTrigger = 0,
  });

  final String message;
  final double mascotSize;
  final bool bubbleOnLeft;
  final SpeechTailSide tail;
  final Duration autoHideAfter;
  final bool showOnStart;
  final Alignment alignment;
  final EdgeInsets padding;
  /// Tăng giá trị để bật bubble (vd. nút Gợi ý).
  final int revealTrigger;

  @override
  State<InteractiveMascotGuide> createState() => _InteractiveMascotGuideState();
}

class _InteractiveMascotGuideState extends State<InteractiveMascotGuide> {
  bool _showBubble = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _showBubble = widget.showOnStart;
    if (_showBubble) _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant InteractiveMascotGuide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.message != oldWidget.message ||
        widget.revealTrigger != oldWidget.revealTrigger) {
      setState(() => _showBubble = true);
      _scheduleHide();
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(widget.autoHideAfter, () {
      if (mounted) setState(() => _showBubble = false);
    });
  }

  void _onMascotTap() {
    setState(() => _showBubble = !_showBubble);
    if (_showBubble) {
      _scheduleHide();
    } else {
      _hideTimer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mascot = GestureDetector(
      onTap: _onMascotTap,
      child: FloatAnimation(
        child: MascotImage(size: widget.mascotSize),
      ),
    );

    return Align(
      alignment: widget.alignment,
      child: Padding(
        padding: widget.padding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (_showBubble && widget.bubbleOnLeft) ...[
              _animatedBubble(),
              const SizedBox(width: 8),
            ],
            mascot,
            if (_showBubble && !widget.bubbleOnLeft) ...[
              const SizedBox(width: 8),
              _animatedBubble(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _animatedBubble() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: animation, child: child),
      ),
      child: SpeechBubble(
        key: ValueKey(widget.message),
        text: widget.message,
        tail: widget.tail,
        maxWidth: 220,
      ),
    );
  }
}
