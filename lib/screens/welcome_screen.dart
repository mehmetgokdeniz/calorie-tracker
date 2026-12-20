import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import 'home_screen.dart';
import 'login_screen.dart';

/// Karşılama / tanıtım ekranı: amber kahraman sahnesi + adım göstergesi + CTA.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Future<void> _goHome() async {
    await StorageService.markWelcomeSeen();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _goLogin() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.amber, Color(0xFFFCE1A2), AppTheme.cream],
            stops: [0.0, 0.42, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              children: [
                // ── Üst marka + atla ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const BrandMark(size: 34, showGlow: false),
                        const SizedBox(width: 8),
                        Text(
                          'Kalori AI',
                          style: AppTheme.title(
                            size: 16,
                            weight: FontWeight.w700,
                            color: const Color(0xFF271900),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: _goHome,
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.card.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Atla',
                          style: AppTheme.label(
                            size: 12,
                            weight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 2),

                // ── Kahraman sahne ──
                Expanded(
                  flex: 5,
                  child: Center(
                    child: SizedBox(
                      width: 300,
                      height: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Organik tırtıklı halka
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _ScallopPainter(
                                AppTheme.card.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                          // Kase görseli
                          Container(
                            width: 236,
                            height: 236,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTheme.card,
                                width: 4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF4A3B22).withValues(
                                    alpha: 0.18,
                                  ),
                                  blurRadius: 30,
                                  offset: const Offset(0, 14),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/bowl.png',
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  color: AppTheme.cardAlt,
                                  child: const Icon(
                                    Icons.restaurant_rounded,
                                    color: AppTheme.amberInk,
                                    size: 64,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // AI tarama pill (sağ üst)
                          Positioned(
                            top: 26,
                            right: 6,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.card,
                                borderRadius: BorderRadius.circular(999),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF4A3B22).withValues(
                                      alpha: 0.12,
                                    ),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.center_focus_strong_rounded,
                                    color: AppTheme.ink,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'AI yemek tarama',
                                    style: AppTheme.label(
                                      size: 12,
                                      weight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Yüzen içgörü kartı (sol alt)
                          Positioned(
                            left: 0,
                            bottom: 10,
                            child: Container(
                              width: 232,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.card,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppTheme.outline),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF4A3B22).withValues(
                                      alpha: 0.10,
                                    ),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppTheme.mint,
                                    ),
                                    child: const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Taze besin, gerçek analiz',
                                          style: AppTheme.label(
                                            size: 13,
                                            weight: FontWeight.w700,
                                            color: AppTheme.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Sadece çek, gerisini biz halledelim.',
                                          style: AppTheme.body(
                                            size: 11,
                                            color: AppTheme.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // ── Alt kopya + eylem ──
                Column(
                  children: [
                    // Adım göstergesi (1/3)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _dot(24, true),
                        const SizedBox(width: 4),
                        _dot(8, false),
                        const SizedBox(width: 4),
                        _dot(8, false),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Daha bilinçli beslen.',
                      textAlign: TextAlign.center,
                      style: AppTheme.display(size: 30, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Hızlı bir fotoğrafı faydalı besin değerlerine dönüştür. Her öğünle daha iyi alışkanlıklar kur.',
                        textAlign: TextAlign.center,
                        style: AppTheme.body(
                          size: 14,
                          height: 1.5,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _goHome,
                        icon: const Icon(Icons.double_arrow_rounded, size: 20),
                        label: const Text('Hemen Başla'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Zaten hesabın var mı?',
                          style: AppTheme.body(
                            size: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: _goLogin,
                          child: Text(
                            'Giriş Yap',
                            style: AppTheme.label(
                              size: 15,
                              weight: FontWeight.w700,
                              color: AppTheme.amberInk,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dot(double width, bool active) {
    return AnimatedContainer(
      duration: AppTheme.stateChange,
      width: width,
      height: 6,
      decoration: BoxDecoration(
        color: active ? AppTheme.ink : AppTheme.ink.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

/// Amber zemin üzerindeki organik tırtıklı halka (Stitch SVG referansı).
class _ScallopPainter extends CustomPainter {
  final Color color;
  _ScallopPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseR = size.width * 0.40;
    const amp = 9.0;
    const petals = 16;
    const steps = 480;

    final path = Path();
    for (int i = 0; i <= steps; i++) {
      final t = i / steps * 2 * math.pi;
      final r = baseR + amp * math.sin(petals * t);
      final p = Offset(
        center.dx + math.cos(t) * r,
        center.dy + math.sin(t) * r,
      );
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _ScallopPainter oldDelegate) =>
      oldDelegate.color != color;
}
