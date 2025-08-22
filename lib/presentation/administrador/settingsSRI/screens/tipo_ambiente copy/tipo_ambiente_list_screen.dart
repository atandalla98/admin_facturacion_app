
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../providers/tipo_ambiente_state.dart';

class TipoAmbienteListScreen extends ConsumerWidget {
  const TipoAmbienteListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipoAmbienteAsync = ref.watch(tipoAmbienteSRIStreamProvider);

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
      child: tipoAmbienteAsync.when(
        data: (tipoAmbientes) {
          if (tipoAmbientes.isEmpty) {
            return const Center(
              child: Text('No hay tipos de ambiente disponibles.'),
            );
          }

          return ListView.builder(
            itemCount: tipoAmbientes.length,
            itemBuilder: (context, index) {
              final tipoAmbiente = tipoAmbientes[index];
              return ListTile(
                title: Text(tipoAmbiente.nombre),
                subtitle: Text('Código: ${tipoAmbiente.codigo}'),
                trailing: Icon(
                  tipoAmbiente.isEnabled ? Icons.check_circle : Icons.cancel,
                  color: tipoAmbiente.isEnabled ? Colors.green : Colors.red,
                ),
                onTap: () {
                  // Opcional: Agregar funcionalidad al tocar un elemento
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Seleccionaste: ${tipoAmbiente.nombre}',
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
