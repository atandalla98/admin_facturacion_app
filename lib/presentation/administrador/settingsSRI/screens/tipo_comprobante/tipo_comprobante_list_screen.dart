
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../providers/tipo_comprobante_state.dart';

class TipoComprobanteListScreen extends ConsumerWidget {
  const TipoComprobanteListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipoComprobanteAsync = ref.watch(tipoComprobanteSRIStreamProvider);

    return CommonPageScaffold(
      title: 'Tipos de Comprobante',
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppRouter.go(
            context,
            RouterNames.tipoComprobanteCreateScreen,
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      child: tipoComprobanteAsync.when(
        data: (tipoComprobantes) {
          if (tipoComprobantes.isEmpty) {
            return const Center(
              child: Text('No hay tipos de comprobante disponibles.'),
            );
          }

          return ListView.builder(
            itemCount: tipoComprobantes.length,
            itemBuilder: (context, index) {
              final tipoComprobante = tipoComprobantes[index];
              return ListTile(
                title: Text(tipoComprobante.nombre),
                subtitle: Text('Código: ${tipoComprobante.codigo}'),
                trailing: Icon(
                  tipoComprobante.isEnabled ? Icons.check_circle : Icons.cancel,
                  color: tipoComprobante.isEnabled ? Colors.green : Colors.red,
                ),
                onTap: () {
                  // Opcional: Agregar funcionalidad al tocar un elemento
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Seleccionaste: ${tipoComprobante.nombre}',
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error: $error'),
        ),
      ),
    );
  }
}
