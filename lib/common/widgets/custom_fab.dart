import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Custom Floating Action Button
class CustomFAB extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;

  const CustomFAB({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      child: Icon(icon, size: AppConstants.iconMedium),
    );
  }
}
