import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../provincias/model/provincia.dart';
class CantonDropdown extends StatelessWidget {
  final AsyncValue<List<Provincia>> provinciasAsyncValue;
  final String? selectedProvincia;
  final String? selectedCanton;
  final ValueChanged<String> onCantonChanged;
  final String? errorText;

  const CantonDropdown({
    super.key,
    required this.provinciasAsyncValue,
    required this.selectedProvincia,
    required this.selectedCanton,
    required this.onCantonChanged,
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedProvincia == null) {
      return DropdownButtonFormField<String>(
        value: null,
        hint: const Text('Selecciona una provincia primero'),
        items: const [],
        onChanged: null,
        decoration: InputDecoration(
          labelText: 'Ciudad',
          errorText: errorText, // Mostrar mensaje de error si está vacío
        ),
      );
    }

    return provinciasAsyncValue.when(
      data: (provincias) {
        final provincia = provincias.firstWhere(
          (prov) => prov.id == selectedProvincia,
          orElse: () => provincias.first,
        );

        final cantonSeleccionado = (selectedCanton != null &&
                provincia.ciudades.contains(selectedCanton))
            ? selectedCanton
            : null;

        return DropdownButtonFormField<String>(
          value: cantonSeleccionado,
          hint: const Text('Selecciona una ciudad'),
          items: provincia.ciudades.map((ciudad) {
            return DropdownMenuItem<String>(
              value: ciudad,
              child: Text(ciudad),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              onCantonChanged(value);
            }
          },
          decoration: InputDecoration(
            labelText: 'Ciudad',
            errorText: errorText, // Mostrar mensaje de error
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error al cargar ciudades: $e'),
    );
  }
}
