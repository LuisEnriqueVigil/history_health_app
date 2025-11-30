import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../common/widgets/search_bar_widget.dart';
import '../../../common/widgets/filter_chips_widget.dart';
import '../../../common/widgets/custom_fab.dart';
import '../../data/models/medication_model.dart';
import '../../data/repositories/medication_repository.dart';
import '../widgets/medication_list.dart';

/// History screen showing all medications with search and filter functionality
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _filters = ['Todos', 'Activos', 'Completados', 'Este mes'];

  int _selectedFilterIndex = 0;
  List<Medication> _filteredMedications = [];

  @override
  void initState() {
    super.initState();
    _filteredMedications = MedicationRepository.getAllMedications();
    _searchController.addListener(_filterMedications);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterMedications() {
    setState(() {
      final searchQuery = _searchController.text;
      final filter = _filters[_selectedFilterIndex];

      _filteredMedications = MedicationRepository.filterMedications(
        filter: filter,
        searchQuery: searchQuery,
      );
    });
  }

  void _onFilterSelected(int index) {
    setState(() {
      _selectedFilterIndex = index;
    });
    _filterMedications();
  }

  void _onMedicationTap(Medication medication) {
    // TODO: Navigate to medication detail screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Detalles de ${medication.name}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _onAddMedication() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Agregar medicamento manualmente'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Historial de Medicamentos', style: AppTextStyles.h1),
        backgroundColor: AppColors.surface,
        elevation: 2,
      ),
      body: Column(
        children: [
          // Search and filters section
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.all(AppConstants.screenPadding),
            child: Column(
              children: [
                // Search bar
                SearchBarWidget(
                  hintText: 'Buscar medicamentos...',
                  onChanged: (value) => _filterMedications(),
                  controller: _searchController,
                ),
                const SizedBox(height: AppConstants.spacing16),

                // Filter chips
                FilterChipsWidget(
                  filters: _filters,
                  selectedIndex: _selectedFilterIndex,
                  onSelected: _onFilterSelected,
                ),
              ],
            ),
          ),

          // Section header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConstants.screenPadding),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: AppConstants.iconSmall,
                  color: AppColors.textPrimary,
                ),
                const SizedBox(width: AppConstants.spacing8),
                Text('Noviembre 2025', style: AppTextStyles.h3),
              ],
            ),
          ),

          // Medications list
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.screenPadding,
              ),
              child: MedicationList(
                medications: _filteredMedications,
                onMedicationTap: _onMedicationTap,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: CustomFAB(
        icon: Icons.add,
        onPressed: _onAddMedication,
        tooltip: 'Agregar medicamento',
      ),
    );
  }
}
