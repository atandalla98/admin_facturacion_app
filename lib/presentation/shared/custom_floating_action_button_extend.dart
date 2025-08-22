
import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class CustomFloatingActionButtonExtended extends StatelessWidget {
  final String heroTag;
  final VoidCallback onPressed;

  const CustomFloatingActionButtonExtended({
    super.key,
    required this.heroTag,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // final appBarTheme = Theme.of(context).appBarTheme;

    return FloatingActionButton.extended(
      heroTag: heroTag,
      onPressed: onPressed,
      icon: Icon(Icons.save_as_rounded, color: colors.onSurface),
      label: Text('Guardar', style: context.typography.bodyMedium),
      backgroundColor: colors.onPrimary,
    );
  }
}
