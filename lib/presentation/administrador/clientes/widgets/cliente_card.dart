
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import 'cliente_body.dart';
import 'cliente_header.dart';


class ClienteCard extends ConsumerWidget {
  const ClienteCard({
    super.key,
    required this.cliente,
    this.onDelete,
    this.onToggleLike,
    this.onReshare,
    this.onTapEnable = true,
    this.isEdit = false,
  });

  final Cliente cliente;
  final bool onTapEnable;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleLike;
  final VoidCallback? onReshare;
  final bool? isEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final theme = Theme.of(context);

    // Obtener el cliente seleccionado desde el provider
    final selectedClientId = ref.watch(selectedClientIdProvider );
    final bool isSelected = cliente.uid == selectedClientId;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      splashColor: const Color.fromARGB(255, 87, 146, 89),
      onTap: onTapEnable
          ? () {
              // Actualizar el cliente seleccionado en el provider
              if (!isEdit!) {
                ref.read(selectedClientIdProvider.notifier).state = cliente.uid;
              }

              if (isEdit ?? false) {
                // Navegar al detalle del cliente si está habilitado para editar
                AppRouter.go(
                  context,
                  RouterNames.clienteDetailPage,
                  pathParameters: {
                    'clienteId': cliente.uid,
                  },
                );
              }
            }
          : null, // Si no está habilitado onTap, no hace nada
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(
            color: (isSelected && !isEdit!)
                ? const Color.fromARGB(255, 87, 146, 89)
                : Colors.transparent, // Borde verde si está seleccionado
            width: 3,
          ),
        ),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header "CLIENTE" que solo aparece si está seleccionado
            if (isSelected && !isEdit!)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 87, 146, 89),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Text(
                  'Cliente',
                  style: context.typography.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14),
                ),
              ),

            // Contenido del cliente con padding
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClienteHeader(
                    cliente: cliente,
                    onDelete: onDelete,
                  ),
                  const SizedBox(height: 12),
                  // Body
                  ClienteBody(cliente: cliente),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
