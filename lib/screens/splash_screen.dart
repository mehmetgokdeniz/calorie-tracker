import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import 'home_screen.dart';
import 'welcome_screen.dart';

/// Açılış ekranı: marka odağı + hazırlanıyor göstergesi, ardından karşılama/ana akış.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..forward();

    _navTimer = Timer(const Duration(milliseconds: 2200), _navigate);
  }

  void _navigate() {
    if (!mounted) return;
    final next = StorageService.hasSeenWelcome()
        ? const HomeScreen()
        : const WelcomeScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: AppTheme.surfaceEnter,
        pageBuilder: (_, _, _) => next,
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFEFCF), AppTheme.cream, AppTheme.cream],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Üst organic amber parlaklık
            Positioned(
              top: -120,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 340,
                  height: 340,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.amber.withValues(alpha: 0.35),
                        AppTheme.amber.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Merkez marka odağı
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  Column(
                    children: [
                      // Amber halo + marka
                      Container(
                        width: 144,
                        height: 144,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.amber.withValues(alpha: 0.35),
                        ),
                        child: const BrandMark(size: 104, showGlow: false),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Kalori AI',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.bodoniModa(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                          height: 1.12,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          'Tabağındaki her öğünü saniyeler içinde tanı, günlük hedeflerine kolayca ulaş.',
                          textAlign: TextAlign.center,
                          style: AppTheme.body(
                            size: 14,
                            height: 1.5,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(flex: 4),
                ],
              ),
            ),

            // Alt hazırlık göstergesi
            Positioned(
              left: 0,
              right: 0,
              bottom: 40,
              child: Column(
                children: [
                  SizedBox(
                    width: 144,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          return LinearProgressIndicator(
                            value: 0.15 + _controller.value * 0.6,
                            minHeight: 6,
                            backgroundColor: AppTheme.surfaceHighest,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppTheme.ink,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Akıllı beslenme asistanın hazırlanıyor',
                    style: AppTheme.label(
                      size: 12,
                      weight: FontWeight.w500,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
