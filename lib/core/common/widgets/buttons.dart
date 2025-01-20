import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class HighlightButton extends StatelessWidget {
  const HighlightButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
                          colors: [Color.fromARGB(255, 57, 99, 141), Color.fromARGB(255, 46, 88, 125)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8.0), // Opcional: para bordes redondeados
        ),
        child: Center(
          child: Text(
            text,
            style: context.typography.headlineMedium?.copyWith(
              color: context.theme.colorScheme.surface,
            ),
          ),
        ),
      ),
    );
  }
}
 