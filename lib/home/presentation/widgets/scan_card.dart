import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';

/// Large scan card for main action
class ScanCard extends StatelessWidget {
  final VoidCallback onTap;

  const ScanCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacing32),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            const Icon(
              Icons.camera_alt,
              size: AppConstants.iconXLarge,
              color: AppColors.surface,
            ),
            const SizedBox(height: AppConstants.spacing12),
            Text(
              'Escanear Receta',
              style: AppTextStyles.h2.copyWith(color: AppColors.surface),
            ),
          ],
        ),
      ),
    );
  }
}
