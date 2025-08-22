import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

import '../../../../domain/domain.dart';

class ClienteBody extends StatelessWidget {
  const ClienteBody({
    super.key,
    required this.cliente,
  });

  final Cliente cliente;

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Identificación con Icono
        if (cliente.identificacion.isNotEmpty) ...[
        Row(
          children: [
            const Icon(Icons.badge_outlined, size: 20),
            const SizedBox(width: 6),
            Text(
              cliente.identificacion,
              style: context.typography.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ],
        //
        // Dirección con Icono
        if (cliente.direccion.isNotEmpty) ...[
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  cliente.direccion,
                  style: context.typography.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],

        if (cliente.celular.isNotEmpty) ...[
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 20),
              const SizedBox(width: 6),
              Text(
                cliente.celular,
                style: context.typography.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],

        // Celular con Icono
      ],
    );
  }
}
