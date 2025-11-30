import '../models/medication_model.dart';

/// Repository for medication data
/// Currently provides mock data, will be replaced with database implementation
class MedicationRepository {
  /// Get all medications (mock data)
  static List<Medication> getAllMedications() {
    return [
      Medication(
        id: '1',
        name: 'Amoxicilina',
        dosage: '500mg',
        frequency: 'Cada 8 horas',
        startDate: DateTime(2025, 11, 15),
        endDate: DateTime(2025, 11, 22),
        doctor: 'Dr. García López',
        isActive: true,
        diagnosis: 'Infección respiratoria aguda',
        notes:
            'Tomar con alimentos. Completar el tratamiento completo aunque los síntomas mejoren.',
      ),
      Medication(
        id: '2',
        name: 'Ibuprofeno',
        dosage: '400mg',
        frequency: 'Cada 12 horas',
        startDate: DateTime(2025, 11, 10),
        endDate: DateTime(2025, 11, 17),
        doctor: 'Dr. Martínez',
        isActive: true,
        diagnosis: 'Dolor e inflamación',
      ),
      Medication(
        id: '3',
        name: 'Losartan',
        dosage: '50mg',
        frequency: 'Una vez al día',
        startDate: DateTime(2025, 11, 1),
        endDate: null, // Continuous medication
        doctor: 'Dr. Ramírez',
        isActive: true,
        diagnosis: 'Hipertensión arterial',
        notes: 'Tomar preferentemente por la mañana.',
      ),
      Medication(
        id: '4',
        name: 'Omeprazol',
        dosage: '20mg',
        frequency: 'Antes del desayuno',
        startDate: DateTime(2025, 11, 5),
        endDate: DateTime(2025, 11, 20),
        doctor: 'Dr. Torres',
        isActive: true,
        diagnosis: 'Gastritis',
      ),
      Medication(
        id: '5',
        name: 'Metformina',
        dosage: '850mg',
        frequency: 'Cada 12 horas',
        startDate: DateTime(2025, 11, 1),
        endDate: null, // Continuous medication
        doctor: 'Dr. Hernández',
        isActive: true,
        diagnosis: 'Diabetes tipo 2',
        notes: 'Tomar con las comidas principales.',
      ),
      Medication(
        id: '6',
        name: 'Paracetamol',
        dosage: '500mg',
        frequency: 'Cada 6 horas',
        startDate: DateTime(2025, 11, 1),
        endDate: DateTime(2025, 11, 7),
        doctor: 'Dr. López',
        isActive: false,
        diagnosis: 'Fiebre y dolor',
      ),
      Medication(
        id: '7',
        name: 'Loratadina',
        dosage: '10mg',
        frequency: 'Una vez al día',
        startDate: DateTime(2025, 11, 1),
        endDate: DateTime(2025, 11, 5),
        doctor: 'Dr. Ramírez',
        isActive: false,
        diagnosis: 'Alergia estacional',
      ),
      Medication(
        id: '8',
        name: 'Azitromicina',
        dosage: '500mg',
        frequency: 'Una vez al día',
        startDate: DateTime(2025, 10, 20),
        endDate: DateTime(2025, 10, 25),
        doctor: 'Dr. García',
        isActive: false,
        diagnosis: 'Infección bacteriana',
      ),
    ];
  }

  /// Get active medications only
  static List<Medication> getActiveMedications() {
    return getAllMedications().where((med) => med.isActive).toList();
  }

  /// Get completed medications only
  static List<Medication> getCompletedMedications() {
    return getAllMedications().where((med) => !med.isActive).toList();
  }

  /// Get medications from current month
  static List<Medication> getCurrentMonthMedications() {
    return getAllMedications()
        .where((med) => med.isFromCurrentMonth())
        .toList();
  }

  /// Search medications by name
  static List<Medication> searchMedications(String query) {
    if (query.isEmpty) return getAllMedications();
    return getAllMedications()
        .where((med) => med.matchesSearch(query))
        .toList();
  }

  /// Filter medications by status and search
  static List<Medication> filterMedications({
    required String filter,
    String searchQuery = '',
  }) {
    List<Medication> medications;

    // Apply filter
    switch (filter.toLowerCase()) {
      case 'activos':
      case 'active':
        medications = getActiveMedications();
        break;
      case 'completados':
      case 'completed':
        medications = getCompletedMedications();
        break;
      case 'este mes':
      case 'month':
        medications = getCurrentMonthMedications();
        break;
      default: // 'todos' or 'all'
        medications = getAllMedications();
    }

    // Apply search
    if (searchQuery.isNotEmpty) {
      medications =
          medications.where((med) => med.matchesSearch(searchQuery)).toList();
    }

    return medications;
  }
}
