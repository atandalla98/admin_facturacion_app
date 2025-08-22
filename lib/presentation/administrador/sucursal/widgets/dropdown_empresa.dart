import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../empresa/widgets/card_gradient_select_empresa.dart';
import '../state/form/sucursal_form_provider.dart';

class EmpresaDropdown extends StatelessWidget {
  final AsyncValue<List<Empresa>> empresasAsyncValue;
  final SucursalFormState sucursalForm;
  final ValueChanged<String> onEmpresaChanged;

  const EmpresaDropdown({
    super.key,
    required this.empresasAsyncValue,
    required this.sucursalForm,
    required this.onEmpresaChanged,
  });

  @override
  Widget build(BuildContext context) {
    return empresasAsyncValue.when(
      data: (empresas) {
        if (empresas.isEmpty) {
          return const InputDecorator(
            decoration: InputDecoration(
              labelText: 'Empresa',
              border: InputBorder.none,
            ),
            child: Text('No hay empresas disponibles'),
          );
        }

        // Si solo hay una empresa, seleccionarla automáticamente y mostrar solo el nombre de la empresa
        if (empresas.length == 1) {
          final empresaUnica = empresas.first;

          if (sucursalForm.idEmpresa.isEmpty) {
            Future.microtask(() => onEmpresaChanged(empresaUnica.uid));
          }

          return CardGradientSelectEmpresa(empresaUnica: empresaUnica,);
        }

        // Si hay más de una empresa, mostrar el dropdown para selección
        Empresa? empresaSeleccionada;
        try {
          empresaSeleccionada = empresas.firstWhere(
            (empresa) => empresa.uid == sucursalForm.idEmpresa,
          );
        } catch (e) {
          empresaSeleccionada = null;
        }

        return DropdownButtonFormField<String>(
          value: empresaSeleccionada?.uid,
          hint: const Text('Selecciona una empresa'),
          items: empresas.map((empresa) {
            return DropdownMenuItem<String>(
              value: empresa.uid,
              child: Text(empresa.nombreComercial),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) onEmpresaChanged(value);
          },
          decoration: InputDecoration(
            labelText: 'Empresa',
            errorText: sucursalForm.idEmpresa.isEmpty
                ? 'Debe seleccionar una empresa'
                : null,
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error al cargar empresas: $e'),
    );
  }
}
