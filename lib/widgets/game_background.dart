import 'package:flutter/material.dart';

class GameBackground extends StatelessWidget {
  const GameBackground({
    super.key,
    required this.asset,
    required this.child,
    this.overlayColor,
  });

  final String asset;
  final Widget child;
  final Color? overlayColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(asset),
          fit: BoxFit.cover,
        ),
        color: overlayColor,
      ),
      child: child,
    );
  }
}
