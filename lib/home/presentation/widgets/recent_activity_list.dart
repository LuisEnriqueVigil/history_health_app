import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../history/data/models/medication_model.dart';
import '../../../history/data/repositories/medication_repository.dart';
import '../../../history/presentation/widgets/medication_card.dart';

/// Recent activity list showing latest medications
class RecentActivityList extends StatelessWidget {
  final Function(Medication)? onMedicationTap;

  const RecentActivityList({super.key, this.onMedicationTap});

  @override
  Widget build(BuildContext context) {
    final recentMedications =
        MedicationRepository.getAllMedications().take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.list_alt,
              size: AppConstants.iconSmall,
              color: AppColors.textPrimary,
            ),
            const SizedBox(width: AppConstants.spacing8),
            Text('Actividad Reciente', style: AppTextStyles.h3),
          ],
        ),
        const SizedBox(height: AppConstants.spacing12),
        ...recentMedications.map(
          (medication) => MedicationCard(
            medication: medication,
            onTap:
                onMedicationTap != null
                    ? () => onMedicationTap!(medication)
                    : null,
          ),
        ),
      ],
    );
  }
}
