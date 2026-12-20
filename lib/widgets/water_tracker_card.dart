import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

/// Su için sakin, sıcak-palet uyumlu mavi.
const Color _water = Color(0xFF3D9BE9);

class WaterTrackerCard extends StatefulWidget {
  final VoidCallback? onWaterChanged;

  const WaterTrackerCard({super.key, this.onWaterChanged});

  @override
  State<WaterTrackerCard> createState() => _WaterTrackerCardState();
}

class _WaterTrackerCardState extends State<WaterTrackerCard> {
  late UserProfile _profile;

  @override
  void initState() {
    super.initState();
    _profile = StorageService.getProfile();
  }

  void _addWater(int deltaMl) async {
    await StorageService.updateWaterIntake(deltaMl);
    setState(() {
      _profile = StorageService.getProfile();
    });
    widget.onWaterChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    _profile = StorageService.getProfile();
    final effectiveGoal = _profile.waterGoalMl > 0 ? _profile.waterGoalMl : 2500;
    final progress =
        (_profile.waterIntakeMl / effectiveGoal).clamp(0.0, 1.0);
    final isCompleted = _profile.waterIntakeMl >= effectiveGoal;

    return GlassPanel(
      radius: 24,
      padding: const EdgeInsets.all(18),
      borderColor: isCompleted ? _water.withValues(alpha: 0.6) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _water.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.water_drop_rounded,
                      color: _water,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('GÜNLÜK SU TAKİBİ', style: AppTheme.sectionLabel()),
                      Text(
                        'Hidrasyon Seviyesi',
                        style: AppTheme.title(
                          size: 15,
                          weight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              RichText(
                text: TextSpan(
                  text: '${_profile.waterIntakeMl}',
                  style: AppTheme.display(
                    size: 20,
                    weight: FontWeight.w800,
                    color: _water,
                  ),
                  children: [
                    TextSpan(
                      text: ' / $effectiveGoal ml',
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
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: AppTheme.surfaceHighest,
              valueColor: const AlwaysStoppedAnimation<Color>(_water),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _addWater(250),
                  icon: const Icon(
                    Icons.local_cafe_rounded,
                    size: 16,
                    color: _water,
                  ),
                  label: const Text('+250 ml'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.textPrimary,
                    side: BorderSide(color: _water.withValues(alpha: 0.45)),
                    backgroundColor: AppTheme.cardAlt,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _addWater(500),
                  icon: const Icon(
                    Icons.water_drop_rounded,
                    size: 16,
                    color: _water,
                  ),
                  label: const Text('+500 ml'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.textPrimary,
                    side: BorderSide(color: _water.withValues(alpha: 0.45)),
                    backgroundColor: AppTheme.cardAlt,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                onPressed: _profile.waterIntakeMl >= 250
                    ? () => _addWater(-250)
                    : null,
                icon: const Icon(Icons.remove_rounded, size: 18),
                style: IconButton.styleFrom(
                  backgroundColor: AppTheme.cardAlt,
                  foregroundColor: AppTheme.textSecondary,
                ),
                tooltip: '-250 ml Eksilt',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
