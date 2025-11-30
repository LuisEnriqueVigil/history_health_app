import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../data/models/medication_model.dart';

/// Medication card widget displaying medication information
class MedicationCard extends StatelessWidget {
  final Medication medication;
  final VoidCallback? onTap;

  const MedicationCard({super.key, required this.medication, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          border: Border(
            left: BorderSide(
              color:
                  medication.isActive
                      ? AppColors.success
                      : AppColors.textSecondary,
              width: AppConstants.borderThick,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Medication name
              Text(medication.name, style: AppTextStyles.h4),
              const SizedBox(height: AppConstants.spacing4),

              // Dosage and frequency
              Text(
                '${medication.dosage} - ${medication.frequency}',
                style: AppTextStyles.dosage,
              ),
              const SizedBox(height: AppConstants.spacing8),

              // Metadata row
              Wrap(
                spacing: AppConstants.spacing12,
                runSpacing: AppConstants.spacing4,
                children: [
                  _MetaItem(
                    icon: Icons.calendar_today,
                    text: medication.dateRange,
                  ),
                  _MetaItem(icon: Icons.person, text: medication.doctor),
                ],
              ),
              const SizedBox(height: AppConstants.spacing8),

              // Status badge
              _StatusBadge(isActive: medication.isActive),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: AppConstants.iconSmall,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: AppConstants.spacing4),
        Text(text, style: AppTextStyles.caption),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isActive;

  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacing8,
        vertical: AppConstants.spacing4,
      ),
      decoration: BoxDecoration(
        color:
            isActive
                ? AppColors.badgeActiveBackground
                : AppColors.badgeCompletedBackground,
        borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      ),
      child: Text(
        isActive ? 'Activo' : 'Completado',
        style: AppTextStyles.badge.copyWith(
          color:
              isActive
                  ? AppColors.badgeActiveText
                  : AppColors.badgeCompletedText,
        ),
      ),
    );
  }
}
