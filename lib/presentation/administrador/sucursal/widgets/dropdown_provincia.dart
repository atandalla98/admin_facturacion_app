import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../provincias/model/provincia.dart';
class ProvinciaDropdown extends StatelessWidget {
  final AsyncValue<List<Provincia>> provinciasAsyncValue;
  final String? selectedProvincia;
  final ValueChanged<String> onProvinciaChanged;
  final String? errorText;

  const ProvinciaDropdown({
    super.key,
    required this.provinciasAsyncValue,
    required this.selectedProvincia,
    required this.onProvinciaChanged,
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return provinciasAsyncValue.when(
      data: (provincias) {
        final provinciaSeleccionada = (selectedProvincia != null &&
                provincias.any((provincia) => provincia.id == selectedProvincia))
            ? selectedProvincia
            : null;

        return DropdownButtonFormField<String>(
          value: provinciaSeleccionada,
          hint: const Text('Selecciona una provincia'),
          items: provincias.map((provincia) {
            return DropdownMenuItem<String>(
              value: provincia.id,
              child: Text(provincia.nombre),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              onProvinciaChanged(value);
            }
          },
          decoration: InputDecoration(
            labelText: 'Provincia',
            errorText: errorText, // Mostrar mensaje de error
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error al cargar provincias: $e'),
    );
  }
}
