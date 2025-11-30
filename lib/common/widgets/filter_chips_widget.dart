import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_constants.dart';

/// Filter chips widget for selecting categories
class FilterChipsWidget extends StatelessWidget {
  final List<String> filters;
  final int selectedIndex;
  final Function(int) onSelected;

  const FilterChipsWidget({
    super.key,
    required this.filters,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder:
            (context, index) => const SizedBox(width: AppConstants.spacing8),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return FilterChip(
            label: Text(filters[index]),
            selected: isSelected,
            onSelected: (selected) => onSelected(index),
            backgroundColor: AppColors.surface,
            selectedColor: AppColors.primary,
            labelStyle: AppTextStyles.badge.copyWith(
              color: isSelected ? AppColors.surface : AppColors.textSecondary,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              side: BorderSide(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacing16,
              vertical: AppConstants.spacing8,
            ),
          );
        },
      ),
    );
  }
}
