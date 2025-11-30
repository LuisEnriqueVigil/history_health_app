/// Medication model representing a prescription or medication entry
class Medication {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final DateTime startDate;
  final DateTime? endDate;
  final String doctor;
  final bool isActive;
  final String? diagnosis;
  final String? notes;

  Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.startDate,
    this.endDate,
    required this.doctor,
    required this.isActive,
    this.diagnosis,
    this.notes,
  });

  /// Get formatted date range string
  String get dateRange {
    final startStr = '${startDate.day} ${_getMonthAbbr(startDate.month)}';
    if (endDate == null) {
      return '$startStr - Continuo';
    }
    final endStr = '${endDate!.day} ${_getMonthAbbr(endDate!.month)}';
    return '$startStr - $endStr';
  }

  /// Get month abbreviation in Spanish
  String _getMonthAbbr(int month) {
    const months = [
      'Ene',
      'Feb',
      'Mar',
      'Abr',
      'May',
      'Jun',
      'Jul',
      'Ago',
      'Sep',
      'Oct',
      'Nov',
      'Dic',
    ];
    return months[month - 1];
  }

  /// Check if medication name contains search term
  bool matchesSearch(String searchTerm) {
    return name.toLowerCase().contains(searchTerm.toLowerCase());
  }

  /// Check if medication is from current month
  bool isFromCurrentMonth() {
    final now = DateTime.now();
    return startDate.month == now.month && startDate.year == now.year;
  }

  /// Copy with method for immutability
  Medication copyWith({
    String? id,
    String? name,
    String? dosage,
    String? frequency,
    DateTime? startDate,
    DateTime? endDate,
    String? doctor,
    bool? isActive,
    String? diagnosis,
    String? notes,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      doctor: doctor ?? this.doctor,
      isActive: isActive ?? this.isActive,
      diagnosis: diagnosis ?? this.diagnosis,
      notes: notes ?? this.notes,
    );
  }
}
