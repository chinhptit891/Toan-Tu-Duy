import 'package:flutter/material.dart';

class Btn3D extends StatefulWidget {
  const Btn3D({
    super.key,
    required this.child,
    required this.onPressed,
    this.backgroundColor,
    this.borderColor,
    this.depth = 6,
    this.borderRadius = 999,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    this.width,
    this.height,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final double depth;
  final double borderRadius;
  final EdgeInsets padding;
  final double? width;
  final double? height;

  @override
  State<Btn3D> createState() => _Btn3DState();
}

class _Btn3DState extends State<Btn3D> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.backgroundColor ?? Theme.of(context).colorScheme.secondaryContainer;
    final border = widget.borderColor ?? const Color(0xFF544600);

    return GestureDetector(
      onTapDown: widget.onPressed == null ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.onPressed == null
          ? null
          : (_) {
              setState(() => _pressed = false);
              widget.onPressed?.call();
            },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        width: widget.width ?? double.infinity,
        height: widget.height,
        transform: Matrix4.translationValues(0, _pressed ? widget.depth : 0, 0),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.4), width: 2),
            bottom: BorderSide(
              color: border,
              width: _pressed ? 0 : widget.depth,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: const Offset(0, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Center(child: widget.child),
      ),
    );
  }
}
