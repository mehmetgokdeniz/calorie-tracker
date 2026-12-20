import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Kalori AI marka işareti: amber güneş halkası + krem çekirdek + mürekkep yaprak.
class BrandMark extends StatelessWidget {
  final double size;
  final bool showGlow;

  const BrandMark({super.key, this.size = 96, this.showGlow = true});

  @override
  Widget build(BuildContext context) {
    final inner = size * 0.64;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFDCA4B), AppTheme.amber, Color(0xFFF0A217)],
        ),
        boxShadow: showGlow
            ? [
                BoxShadow(
                  color: AppTheme.amber.withValues(alpha: 0.40),
                  blurRadius: size * 0.30,
                  spreadRadius: size * 0.03,
                ),
              ]
            : null,
      ),
      child: Container(
        width: inner,
        height: inner,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.cream,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.eco_rounded,
              color: AppTheme.ink,
              size: inner * 0.50,
            ),
            Positioned(
              top: inner * 0.18,
              right: inner * 0.18,
              child: Icon(
                Icons.auto_awesome_rounded,
                color: AppTheme.ink,
                size: inner * 0.24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
