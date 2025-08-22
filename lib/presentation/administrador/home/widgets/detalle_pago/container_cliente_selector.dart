import 'package:flutter/material.dart';

import '../../../../../core/design/design.dart';
import '../../../../../domain/domain.dart';

Widget containerClienteSelector(BuildContext context, Cliente client) {
  final isConsumidorFinal = client.identificacion == '9999999999999';
  final theme = Theme.of(context);
  return Container(
    height: isConsumidorFinal
        ? ScreenSize.height(context) * 0.1
        : ScreenSize.height(context) * 0.19,
    decoration: BoxDecoration(
      color: theme.colorScheme.onTertiary.withOpacity(0.5),
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 6,
          offset: Offset(0, 4),
        ),
      ],
    ),
    padding: const EdgeInsets.all(16.0),
    margin: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Text(
            'Detalle del Cliente',
            style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
                fontSize: ScreenSize.width(context) * 0.02),
          ),
        ),
        const SizedBox(height: 12),
        _buildClientDetailRow(
          context: context,
          icon: Icons.person,
          label: 'Nombre',
          value: '${client.nombre} ${client.apellido}',
          theme: theme,
        ),
        if (!isConsumidorFinal) ...[
          _buildClientDetailRow(
            context: context,
            icon: Icons.badge,
            label: 'ID',
            value: client.identificacion,
            theme: theme,
          ),
          if (client.correo.isNotEmpty)
            _buildClientDetailRow(
              context: context,
              icon: Icons.email_outlined,
              label: 'Correo',
              value: client.correo,
              theme: theme,
            ),
          if (client.celular.isNotEmpty)
            _buildClientDetailRow(
              context: context,
              icon: Icons.phone_android,
              label: 'Celular',
              value: client.celular,
              theme: theme,
            ),
        ],
      ],
    ),
  );
}

Widget _buildClientDetailRow({
  required BuildContext context,
  required IconData icon,
  required String label,
  required String value,
  required ThemeData theme,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      children: [
        Icon(
          icon,
          color: theme.colorScheme.onSurface,
          size: ScreenSize.height(context) * 0.02,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Row(
            children: [
              Text(
                '$label: ',
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenSize.height(context) * 0.015),
              ),
                Text(
                '$value',
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontSize: ScreenSize.height(context) * 0.015),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
