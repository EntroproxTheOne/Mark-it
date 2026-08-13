import 'package:flutter/material.dart';

/// Central Mark-it mark (`assets/branding/app_logo.png`).
class AppBrandLogo extends StatelessWidget {
  const AppBrandLogo({
    super.key,
    this.height = 48,
    this.width,
    this.opacity = 1,
  });

  final double height;
  final double? width;
  final double opacity;

  static const assetPath = 'assets/branding/app_logo.png';

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
      assetPath,
      height: height,
      width: width,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        final primary = Theme.of(context).colorScheme.primary;
        return SizedBox(
          height: height,
          width: width ?? height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.photo_rounded, color: primary, size: height * 0.45),
          ),
        );
      },
    );
    if (opacity < 1) {
      img = Opacity(opacity: opacity, child: img);
    }
    return img;
  }
}
