
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../providers/tipo_emision_state.dart';

class TipoEmisionListScreen extends ConsumerWidget {
  const TipoEmisionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipoEmisionAsync = ref.watch(tipoEmisionSRIStreamProvider);

    return CommonPageScaffold(
      title: 'Tipos de Emision',
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppRouter.go(
            context,
            RouterNames.tipoEmisionCreateScreen,
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      child: tipoEmisionAsync.when(
        data: (tipoEmisiones) {
          if (tipoEmisiones.isEmpty) {
            return const Center(
              child: Text('No hay tipos de emision disponibles.'),
            );
          }

          return ListView.builder(
            itemCount: tipoEmisiones.length,
            itemBuilder: (context, index) {
              final tipoEmision = tipoEmisiones[index];
              return ListTile(
                title: Text(tipoEmision.nombre),
                subtitle: Text('Código: ${tipoEmision.codigo}'),
                trailing: Icon(
                  tipoEmision.isEnabled ? Icons.check_circle : Icons.cancel,
                  color: tipoEmision.isEnabled ? Colors.green : Colors.red,
                ),
                onTap: () {
                  // Opcional: Agregar funcionalidad al tocar un elemento
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Seleccionaste: ${tipoEmision.nombre}',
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
