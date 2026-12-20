import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/meal_item.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

class MealCard extends StatelessWidget {
  final MealItem meal;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const MealCard({
    super.key,
    required this.meal,
    this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm').format(meal.dateTime);

    Color scoreColor;
    if (meal.healthScore >= 8) {
      scoreColor = AppTheme.scoreHigh;
    } else if (meal.healthScore >= 5) {
      scoreColor = AppTheme.scoreMid;
    } else {
      scoreColor = AppTheme.scoreLow;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassPanel(
        radius: 20,
        padding: EdgeInsets.zero,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppTheme.cardAlt,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.outline),
                        ),
                        child: Text(
                          meal.mealType.iconAssetOrEmoji,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              meal.name,
                              style: AppTheme.title(
                                size: 16,
                                weight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${meal.mealType.displayName} • $timeStr • ${meal.portion}',
                              style: AppTheme.body(
                                size: 12,
                                color: AppTheme.textMuted,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.amber.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppTheme.amber.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Text(
                              '${meal.calories} kcal',
                              style: AppTheme.label(
                                size: 13,
                                weight: FontWeight.w700,
                                color: AppTheme.amberInk,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.shield_rounded,
                                size: 12,
                                color: scoreColor,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${meal.healthScore}/10',
                                style: AppTheme.label(
                                  size: 11,
                                  weight: FontWeight.w600,
                                  color: scoreColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _MacroPill(
                        label: 'P',
                        value: '${meal.protein.toStringAsFixed(1)}g',
                        color: AppTheme.proteinColor,
                      ),
                      const SizedBox(width: 8),
                      _MacroPill(
                        label: 'K',
                        value: '${meal.carbs.toStringAsFixed(1)}g',
                        color: AppTheme.carbsColor,
                      ),
                      const SizedBox(width: 8),
                      _MacroPill(
                        label: 'Y',
                        value: '${meal.fat.toStringAsFixed(1)}g',
                        color: AppTheme.fatColor,
                      ),
                      if (meal.fiber > 0) ...[
                        const SizedBox(width: 8),
                        _MacroPill(
                          label: 'Lif',
                          value: '${meal.fiber.toStringAsFixed(1)}g',
                          color: AppTheme.fiberColor,
                        ),
                      ],
                      const Spacer(),
                      if (onDelete != null)
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: AppTheme.textMuted,
                            size: 18,
                          ),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          tooltip: 'Sil',
                          onPressed: onDelete,
                        ),
                    ],
                  ),
                  if (meal.healthTip.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.cardAlt,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: AppTheme.amberInk,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              meal.healthTip,
                              style: AppTheme.body(
                                size: 11,
                                color: AppTheme.textSecondary,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MacroPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MacroPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: AppTheme.label(
              size: 11,
              weight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            value,
            style: AppTheme.body(
              size: 11,
              weight: FontWeight.w500,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
