import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../history/data/models/medication_model.dart';
import '../widgets/scan_card.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/recent_activity_list.dart';

/// Home screen / Dashboard
class HomeScreen extends StatelessWidget {
  final Function(int)? onNavigate;

  const HomeScreen({super.key, this.onNavigate});

  void _onScanTap(BuildContext context) {
    if (onNavigate != null) {
      onNavigate!(2); // Navigate to scanner
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Función de escaneo en desarrollo'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void _onMedicationsTap(BuildContext context) {
    if (onNavigate != null) {
      onNavigate!(1); // Navigate to history
    }
  }

  void _onMedicationDetailTap(BuildContext context, Medication medication) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Detalles de ${medication.name}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Historial de Salud', style: AppTextStyles.h1),
            Text('Bienvenido, Luis 👋', style: AppTextStyles.greeting),
          ],
        ),
        backgroundColor: AppColors.surface,
        elevation: 2,
        toolbarHeight: 80,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Scan card
            ScanCard(onTap: () => _onScanTap(context)),
            const SizedBox(height: AppConstants.spacing24),

            // Quick actions grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppConstants.spacing12,
              crossAxisSpacing: AppConstants.spacing12,
              childAspectRatio: 1.1,
              children: [
                QuickActionCard(
                  icon: Icons.medication,
                  title: 'Medicamentos',
                  subtitle: '5 activos',
                  onTap: () => _onMedicationsTap(context),
                ),
                QuickActionCard(
                  icon: Icons.notifications_active,
                  title: 'Recordatorios',
                  subtitle: '3 hoy',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Recordatorios en desarrollo'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                QuickActionCard(
                  icon: Icons.bar_chart,
                  title: 'Resumen',
                  subtitle: 'Ver todo',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Resumen en desarrollo'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                QuickActionCard(
                  icon: Icons.settings,
                  title: 'Ajustes',
                  subtitle: 'Configurar',
                  onTap: () {
                    if (onNavigate != null) {
                      onNavigate!(4); // Navigate to settings
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacing24),

            // Recent activity
            RecentActivityList(
              onMedicationTap:
                  (medication) => _onMedicationDetailTap(context, medication),
            ),
          ],
        ),
      ),
    );
  }
}
