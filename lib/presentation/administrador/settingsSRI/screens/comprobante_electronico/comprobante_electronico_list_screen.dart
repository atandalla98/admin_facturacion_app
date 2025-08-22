
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/providers/comprobante_electronico_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';

class ComprobanteElectronicoListScreen extends ConsumerWidget {
  const ComprobanteElectronicoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final comprobanteElectronicoAsync = ref.watch(comprobanteElectronicoSRIStreamProvider);

    return CommonPageScaffold(
      title: 'Listado de Tipos de Ambiente',
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppRouter.go(
            context,
            RouterNames.tipoAmbienteCreateScreen,
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      child: comprobanteElectronicoAsync.when(
        data: (comprobantesElectronicos) {
          if (comprobantesElectronicos.isEmpty) {
            return const Center(
              child: Text('No hay comprobantes electronicos disponibles.'),
            );
          }

          return ListView.builder(
            itemCount: comprobantesElectronicos.length,
            itemBuilder: (context, index) {
              final comprobanteElectronico = comprobantesElectronicos[index];
              return ListTile(
                title: Text(comprobanteElectronico.numeroComprobante),
                subtitle: Text('Código: ${comprobanteElectronico.numeroRUC}'),
                trailing: Icon(
                  comprobanteElectronico.isEnabled ? Icons.check_circle : Icons.cancel,
                  color: comprobanteElectronico.isEnabled ? Colors.green : Colors.red,
                ),
                onTap: () {
                  // Opcional: Agregar funcionalidad al tocar un elemento
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Seleccionaste: ${comprobanteElectronico.numeroComprobante}',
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
