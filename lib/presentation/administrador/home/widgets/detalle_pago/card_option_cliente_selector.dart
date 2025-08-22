import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';

Widget cardOptionClienteSelector(
  BuildContext context, {
  required String title,
  required IconData icon,
  required VoidCallback onTap,
  required bool isSelected,
}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        height: ScreenSize.height(context) * 0.14,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 60, 155, 233)
              : const Color.fromARGB(255, 41, 117, 179),
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  const BoxShadow(
                      color: Color.fromARGB(255, 60, 155, 233),
                      blurRadius: 3,
                      spreadRadius: 2)
                ]
              : [
                  const BoxShadow(
                      color: Colors.black26, blurRadius: 4, spreadRadius: 1)
                ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: ScreenSize.height(context) * 0.05, color: Colors.white),
            const SizedBox(height: 8),
            Text(
              title,
              style: context.typography.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenSize.height(context) * 0.015),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
