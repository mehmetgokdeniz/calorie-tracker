import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Uygulama genelinde sıcak krem zemin: amber-gradyan tepesi + yumuşak parlaklık.
/// MaterialApp.builder ile tüm route'ların arkasına yerleştirilir.
class GlassBackground extends StatelessWidget {
  final Widget child;

  const GlassBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFF1D9), AppTheme.cream, AppTheme.creamDeep],
              stops: [0.0, 0.32, 1.0],
            ),
          ),
        ),
        Align(
          alignment: const Alignment(0, -1.15),
          child: Container(
            width: 440,
            height: 440,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.amber.withValues(alpha: 0.20),
                  AppTheme.amber.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

/// Sıcak yüzey kartı: katı krem/beyaz dolgu, yumuşak sıcak gölge, ince hairline.
/// (Eski cam panelin yerini alır; çağrı imzası korunur.)
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Vurgu rengi (varsayılan saf beyaz kart).
  final Color? tint;
  final double tintAlpha;
  final Color? borderColor;
  final double borderWidth;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 24,
    this.tint,
    this.tintAlpha = 0.10,
    this.borderColor,
    this.borderWidth = 1,
  });

  @override
  Widget build(BuildContext context) {
    final fill = tint != null
        ? Color.lerp(AppTheme.card, tint!, tintAlpha) ?? AppTheme.card
        : AppTheme.card;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: borderColor ?? AppTheme.outline,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A3B22).withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
