import 'package:flutter/material.dart';
import 'package:tuduynhi/theme/app_assets.dart';

class MascotImage extends StatelessWidget {
  const MascotImage({
    super.key,
    this.size = 96,
    this.circular = true,
  });

  final double size;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final cacheSize = (size * MediaQuery.devicePixelRatioOf(context)).round();
    final image = Image.asset(
      AppAssets.mascot,
      width: size,
      height: size,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      cacheWidth: cacheSize,
      cacheHeight: cacheSize,
    );

    if (!circular) return image;
    return ClipOval(child: image);
  }
}
