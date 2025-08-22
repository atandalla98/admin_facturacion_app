import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settingsSRI/models/tipo_emision.dart';
import '../../settingsSRI/providers/tipo_emision_state.dart';

/// Provider que manejará la selección del tipo de emision
final selectedTipoEmisionProvider = StateProvider<TipoEmisionSRIDataModel?>((ref) => null);
class TipoEmisionSelector extends ConsumerWidget {
  const TipoEmisionSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Obtenemos la lista de tipos de emisión desde el StreamProvider
    final tipoEmisionStreamAsyncValue = ref.watch(tipoEmisionSRIStreamProvider);

    return tipoEmisionStreamAsyncValue.when(
      data: (tipoEmisiones) {
        if (tipoEmisiones.isEmpty) {
          return const Center(
            child: Text('No hay tipos de emisiones disponibles'),
          );
        }

        // Verificar si no hay un valor seleccionado aún y asignarlo mediante `addPostFrameCallback`
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (ref.read(selectedTipoEmisionProvider) == null) {
            ref.read(selectedTipoEmisionProvider.notifier).state = tipoEmisiones.first;
          }
        });

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Seleccione el Tipo de Emisión:',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            ...tipoEmisiones.map((tipo) {
              final isSelected = ref.watch(selectedTipoEmisionProvider) == tipo;
              return RadioListTile<TipoEmisionSRIDataModel>(
                title: Text(tipo.nombre), // Asumiendo que `nombre` es un campo del modelo
                value: tipo,
                groupValue: ref.watch(selectedTipoEmisionProvider),
                onChanged: (selected) {
                  ref.read(selectedTipoEmisionProvider.notifier).state = selected;
                },
              );
            }).toList(),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text('Error al cargar los tipos de emisiones: $error'),
      ),
    );
  }
}
