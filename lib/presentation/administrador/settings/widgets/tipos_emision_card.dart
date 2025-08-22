import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../home/splash_screen.dart';
import '../../settingsSRI/providers/tipo_ambiente_state.dart';
import '../../settingsSRI/providers/tipo_emision_state.dart';


class TiposEmisionCard extends ConsumerWidget {
  const TiposEmisionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTipoAmbiente = ref.watch(tipoAmbienteProvider);
    final selectedTipoEmision = ref.watch(tipoEmisionProvider);

    return selectedTipoAmbiente.when(
      loading: () => const CircularProgressIndicator(), // Mostrar Splash mientras se cargan los datos
      error: (error, stack) => _buildErrorCard(context, ref),
      data: (tipoAmbiente) {
        return selectedTipoEmision.when(
          loading: () => const CircularProgressIndicator(), // Mostrar Splash si el otro está cargando
          error: (error, stack) => _buildErrorCard(context, ref),
          data: (tipoEmision) {
            return _buildCard(
              context,
              tipoAmbiente?.nombre ?? 'No seleccionado',
              tipoEmision?.nombre ?? 'No seleccionado',
            );
          },
        );
      },
    );
  }

  // Método para construir la tarjeta con los datos cargados
  Widget _buildCard(
      BuildContext context, String tipoAmbiente, String tipoEmision) {
    return Container(
      margin: const EdgeInsets.all(0.0),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.receipt_long, color: Colors.blueAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tipo de Emisión',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.theme.colorScheme.onSurface,
                          ),
                    ),
                  ),
                  Text(
                    tipoEmision,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_queue, color: Colors.green),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tipo de Ambiente',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.theme.colorScheme.onSurface,
                          ),
                    ),
                  ),
                  Text(
                    tipoAmbiente,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Método para construir la tarjeta de error
  Widget _buildErrorCard(BuildContext context, WidgetRef ref) {
    return CommonPageScaffold(
      title: 'Error',
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Ocurrió un error al cargar los datos. Intente nuevamente.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Invalidar los providers para forzar una recarga
                ref.invalidate(tipoAmbienteProvider);
                ref.invalidate(tipoEmisionProvider);
              },
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}
