import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass.dart';

class CalorieProgressCard extends StatelessWidget {
  final int consumedCalories;
  final int goalCalories;
  final VoidCallback? onAdjustGoal;

  const CalorieProgressCard({
    super.key,
    required this.consumedCalories,
    required this.goalCalories,
    this.onAdjustGoal,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = goalCalories - consumedCalories;
    final progress = goalCalories > 0
        ? (consumedCalories / goalCalories).clamp(0.0, 1.0)
        : 0.0;
    final isExceeded = remaining < 0;

    return GlassPanel(
      radius: 26,
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GÜNLÜK KALORİ DURUMU',
                    style: AppTheme.sectionLabel(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isExceeded
                        ? '${remaining.abs()} kcal aşıldı'
                        : '$remaining kcal kaldı',
                    style: AppTheme.display(
                      size: 24,
                      weight: FontWeight.w800,
                      color: isExceeded ? AppTheme.scoreLow : AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
              IconButton.filledTonal(
                onPressed: onAdjustGoal,
                icon: const Icon(Icons.tune_rounded, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppTheme.cardAlt,
                  foregroundColor: AppTheme.textSecondary,
                ),
                tooltip: 'Hedefi Değiştir',
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Halka
              SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 10,
                      backgroundColor: AppTheme.surfaceHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isExceeded ? AppTheme.scoreLow : AppTheme.amber,
                      ),
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isExceeded
                                ? Icons.warning_amber_rounded
                                : Icons.local_fire_department_rounded,
                            color: isExceeded
                                ? AppTheme.scoreLow
                                : AppTheme.amberInk,
                            size: 26,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '%${(progress * 100).toInt()}',
                            style: AppTheme.display(
                              size: 18,
                              weight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StatItem(
                    label: 'Alınan Kalori',
                    value: '$consumedCalories',
                    unit: 'kcal',
                    color: AppTheme.amber,
                    icon: Icons.restaurant_rounded,
                  ),
                  const SizedBox(height: 12),
                  _StatItem(
                    label: 'Hedef Kalori',
                    value: '$goalCalories',
                    unit: 'kcal',
                    color: AppTheme.mint,
                    icon: Icons.flag_rounded,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color color;
  final IconData icon;

  const _StatItem({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTheme.body(size: 12, color: AppTheme.textMuted),
            ),
            RichText(
              text: TextSpan(
                text: value,
                style: AppTheme.display(
                  size: 18,
                  weight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                ),
                children: [
                  TextSpan(
                    text: ' $unit',
                    style: AppTheme.body(
                      size: 12,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
