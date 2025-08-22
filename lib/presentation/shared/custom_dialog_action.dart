import 'package:flutter/material.dart';

class CustomDialogAction extends StatelessWidget {
  final IconData? icon; // Icono opcional
  final Color? iconColor; // Color opcional para el icono
  final String title; // Título del diálogo
  final String body; // Texto principal del cuerpo
  final List<Widget> actions; // Botones de acción

  const CustomDialogAction({
    super.key,
    this.icon,
    this.iconColor,
    required this.title,
    required this.body,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface.withOpacity(0.95),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) // Si el icono es proporcionado, se muestra
              Icon(
                icon,
                color: iconColor ?? Theme.of(context).colorScheme.primary,
                size: 50,
              ),
            const SizedBox(height: 15),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: actions.length > 1
                  ? actions
                  : [Expanded(child: actions.first)], // Si es un botón, se expande
            ),
          ],
        ),
      ),
    );
  }
}
