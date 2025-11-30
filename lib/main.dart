import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'common/widgets/custom_bottom_nav.dart';
import 'home/presentation/screens/home_screen.dart';
import 'history/presentation/screens/history_screen.dart';

void main() {
  runApp(const HistorialSaludApp());
}

class HistorialSaludApp extends StatelessWidget {
  const HistorialSaludApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Historial de Salud',
      theme: AppTheme.lightTheme,
      home: const MainNavigator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Main navigator with bottom navigation
class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _currentIndex = 0;

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          // Home Screen
          HomeScreen(onNavigate: _onNavTap),

          // History Screen
          const HistoryScreen(),

          // Scanner Screen (placeholder)
          _PlaceholderScreen(
            title: 'Escáner',
            icon: Icons.camera_alt,
            message: 'Función de escaneo en desarrollo',
          ),

          // Reminders Screen (placeholder)
          _PlaceholderScreen(
            title: 'Recordatorios',
            icon: Icons.notifications,
            message: 'Función de recordatorios en desarrollo',
          ),

          // Settings Screen (placeholder)
          _PlaceholderScreen(
            title: 'Configuración',
            icon: Icons.settings,
            message: 'Función de configuración en desarrollo',
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

/// Placeholder screen for unimplemented features
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final String message;

  const _PlaceholderScreen({
    required this.title,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
