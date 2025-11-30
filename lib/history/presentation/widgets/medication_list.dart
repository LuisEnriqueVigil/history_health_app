import 'package:flutter/material.dart';
import '../../data/models/medication_model.dart';
import 'medication_card.dart';
import 'empty_state_widget.dart';

/// List of medications with empty state handling
class MedicationList extends StatelessWidget {
  final List<Medication> medications;
  final Function(Medication)? onMedicationTap;

  const MedicationList({
    super.key,
    required this.medications,
    this.onMedicationTap,
  });

  @override
  Widget build(BuildContext context) {
    if (medications.isEmpty) {
      return const EmptyStateWidget();
    }

    return ListView.builder(
      itemCount: medications.length,
      itemBuilder: (context, index) {
        final medication = medications[index];
        return MedicationCard(
          medication: medication,
          onTap:
              onMedicationTap != null
                  ? () => onMedicationTap!(medication)
                  : null,
        );
      },
    );
  }
}
