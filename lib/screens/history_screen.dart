import 'package:flutter/material.dart';

import '../models/meal_item.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/meal_card.dart';

class HistoryScreen extends StatefulWidget {
  final VoidCallback? onMealChanged;

  const HistoryScreen({super.key, this.onMealChanged});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<MealItem> _allMeals = [];
  MealType? _filterType;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  void _loadMeals() {
    setState(() {
      _allMeals = StorageService.getMeals();
    });
  }

  Future<void> _deleteMeal(String id) async {
    await StorageService.deleteMeal(id);
    _loadMeals();
    widget.onMealChanged?.call();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Öğün silindi.'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void _showMealDetails(MealItem meal) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    meal.name,
                    style: AppTheme.title(
                      size: 20,
                      weight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                Text(
                  '${meal.calories} kcal',
                  style: AppTheme.display(
                    size: 20,
                    weight: FontWeight.w800,
                    color: AppTheme.amberInk,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${meal.mealType.displayName} • ${meal.portion}',
              style: AppTheme.body(size: 13, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMacroCol(
                  'Protein',
                  '${meal.protein}g',
                  AppTheme.proteinColor,
                ),
                _buildMacroCol('Karb.', '${meal.carbs}g', AppTheme.carbsColor),
                _buildMacroCol('Yağ', '${meal.fat}g', AppTheme.fatColor),
                _buildMacroCol('Lif', '${meal.fiber}g', AppTheme.fiberColor),
              ],
            ),
            if (meal.healthTip.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.cardAlt,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  meal.healthTip,
                  style: AppTheme.body(
                    size: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
            if (meal.ingredients.isNotEmpty) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: meal.ingredients.map((ing) {
                  return Chip(
                    label: Text(
                      ing,
                      style: AppTheme.body(size: 11, color: AppTheme.textSecondary),
                    ),
                    backgroundColor: AppTheme.cardAlt,
                    side: const BorderSide(color: AppTheme.outline),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroCol(String label, String val, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: AppTheme.label(size: 12, weight: FontWeight.w600, color: color),
        ),
        const SizedBox(height: 4),
        Text(
          val,
          style: AppTheme.title(
            size: 16,
            weight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredMeals = _filterType == null
        ? _allMeals
        : _allMeals.where((m) => m.mealType == _filterType).toList();

    final totalCalories = filteredMeals.fold<int>(
      0,
      (sum, m) => sum + m.calories,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Öğün Geçmişi')),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Tümü'),
                  selected: _filterType == null,
                  selectedColor: AppTheme.ink,
                  backgroundColor: AppTheme.cardAlt,
                  labelStyle: TextStyle(
                    color: _filterType == null
                        ? Colors.white
                        : AppTheme.textPrimary,
                    fontWeight: _filterType == null
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                  onSelected: (_) => setState(() => _filterType = null),
                ),
                const SizedBox(width: 8),
                ...MealType.values.map((type) {
                  final isSelected = _filterType == type;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${type.iconAssetOrEmoji} ${type.displayName}'),
                      selected: isSelected,
                      selectedColor: AppTheme.ink,
                      backgroundColor: AppTheme.cardAlt,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : AppTheme.textPrimary,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                      onSelected: (val) {
                        setState(() => _filterType = val ? type : null);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filteredMeals.length} Öğün Listelendi',
                  style: AppTheme.body(size: 13, color: AppTheme.textMuted),
                ),
                Text(
                  'Toplam: $totalCalories kcal',
                  style: AppTheme.label(
                    size: 14,
                    weight: FontWeight.w700,
                    color: AppTheme.amberInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filteredMeals.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.no_meals_rounded,
                          size: 54,
                          color: AppTheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Kayıtlı öğün bulunamadı',
                          style: AppTheme.body(
                            size: 16,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    itemCount: filteredMeals.length,
                    itemBuilder: (context, index) {
                      final meal = filteredMeals[index];
                      return MealCard(
                        meal: meal,
                        onTap: () => _showMealDetails(meal),
                        onDelete: () => _deleteMeal(meal.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
