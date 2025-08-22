

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/entity/empresa.dart';
import '../../profile/state/profile_state.dart';
import '../../provincias/state/provincia_state.dart';
import '../../../shared/shared.dart';
import '../state/forms/empresa_form_provider.dart';
import '../state/update_empresa_provider.dart';

class EmpresaPage extends ConsumerWidget {
  final String idEmpresa;
  const EmpresaPage({super.key, required this.idEmpresa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    final isCreatingNew = idEmpresa == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Empresa' : 'Editar Empresa';
    final snackbarMsg = isCreatingNew ? 'Empresa Creado' : 'Empresa Actualizado';

    final empresaState = ref.watch(createUpdateEmpresaProvider(idEmpresa));

    if (empresaState.isLoading) {
       return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<EmpresaFormState>(empresaFormProvider(empresaState.empresa!),
        (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);
      }
    });

    return CommonPageScaffold(
      title: appBarTitle,
      floatingActionButton: FloatingActionButton.extended(
          icon: Icon(
            Icons.add_rounded,
            color: context.theme.colorScheme.onSurface,
          ),
          label: Row(
            children: [
              Text(
                'Guardar',
                style: context.typography.bodyMedium,
              ),
            ],
          ),
          elevation: 3,
          onPressed: () {
            final empresaForm =
                ref.read(empresaFormProvider(empresaState.empresa!));

            if (empresaForm.identificacion.value.isEmpty ||
                empresaForm.nombreComercial.value.isEmpty ||
                empresaForm.celular.value.isEmpty ||
                empresaForm.correo.value.isEmpty ||
                empresaForm.direccion.value.isEmpty) {
              showErrorMessage(context, 'Obligatorio llenar todos los campos');
              return;
            }

            ref
                .read(empresaFormProvider(empresaState.empresa!).notifier)
                .onFormSubmit(currentUser.value!.uid)
                .then((success) {
              if (success) {
                // ignore: use_build_context_synchronously
                if (isCreatingNew) Navigator.pop(context);
                // ignore: use_build_context_synchronously
                showSuccessMessage(context, snackbarMsg);
              }
            });
          }),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: _EmpresaView(
          empresa: empresaState.empresa!,
        ),
      ),
    );
  }
}

class _EmpresaView extends ConsumerWidget {
  final Empresa empresa;

  const _EmpresaView({
    required this.empresa,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView(
      children: [
        // SizedBox(
        //     height: 250,
        //     width: 600,
        //     child: ClipRRect(
        //         borderRadius: const BorderRadius.all(Radius.circular(20)),
        //         child: Image.asset('assets/recursos/admin/franquiciado.png',
        //             fit: BoxFit.cover))),

        const SizedBox(height: 15),
        _EmpresaInformation(
          empresa: empresa,
        ),
      ],
    );
  }
}

class _EmpresaInformation extends ConsumerWidget {
  final Empresa empresa;

  const _EmpresaInformation({
    required this.empresa,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresaForm = ref.watch(empresaFormProvider(empresa));
    final provinciasStream = ref.watch(provinciasStreamProvider);

    // Inicializar selectedProvincia y selectedCanton desde empresaForm, validando que no sean vacíos o nulos
    final selectedProvincia =
        (ref.watch(selectedProvinciaProvider)?.isNotEmpty ?? false)
            ? ref.watch(selectedProvinciaProvider)
            : (empresaForm.provincia.value.isNotEmpty
                ? empresaForm.provincia.value
                : null);

    final selectedCanton =
        (ref.watch(selectedCantonProvider)?.isNotEmpty ?? false)
            ? ref.watch(selectedCantonProvider)
            : (empresaForm.ciudad.value.isNotEmpty
                ? empresaForm.ciudad.value
                : null);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dropdown para Provincia
          provinciasStream.when(
            data: (provincias) {
              // Asegurarse de que el valor de selectedProvincia no sea nulo o vacío y esté en la lista de provincias
              final provinciaSeleccionada = (selectedProvincia != null &&
                      provincias.any(
                          (provincia) => provincia.id == selectedProvincia))
                  ? selectedProvincia
                  : null;

              return DropdownButtonFormField<String>(
                value:
                    provinciaSeleccionada, // Valor actual de la provincia seleccionada
                hint: const Text('Selecciona una provincia'),
                items: provincias.map((provincia) {
                  return DropdownMenuItem<String>(
                    value: provincia.id, // Usamos el ID internamente
                    child: Text(provincia.nombre), // Mostramos el nombre
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    // Actualizar la provincia seleccionada
                    ref.read(selectedProvinciaProvider.notifier).state = value;
                    // Reiniciar la ciudad seleccionada
                    ref.read(selectedCantonProvider.notifier).state = null;

                    // Actualizar el campo provincia en el form usando el ID
                    ref
                        .read(empresaFormProvider(empresa).notifier)
                        .onProvinciaChanged(value);
                  }
                },
                decoration: InputDecoration(
                  labelText: 'Provincia',
                  errorText: empresaForm.provincia.errorMessage,
                ),
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('Error al cargar provincias: $e'),
          ),

          const SizedBox(height: 10),

          // Dropdown para Ciudad
          selectedProvincia != null
              ? provinciasStream.when(
                  data: (provincias) {
                    final provincia = provincias.firstWhere(
                      (prov) => prov.id == selectedProvincia,
                      orElse: () => provincias
                          .first, // Aseguramos que no cause un error si no encuentra coincidencias
                    );

                    // Asegurarse de que el valor de selectedCanton esté en la lista de ciudades
                    final cantonSeleccionado = (selectedCanton != null &&
                            provincia.ciudades.contains(selectedCanton))
                        ? selectedCanton
                        : null;

                    return DropdownButtonFormField<String>(
                      value:
                          cantonSeleccionado, // Valor actual de la ciudad seleccionada
                      hint: const Text('Selecciona una ciudad'),
                      items: provincia.ciudades.map((ciudad) {
                        return DropdownMenuItem<String>(
                          value: ciudad,
                          child: Text(ciudad),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          // Actualizar la ciudad seleccionada
                          ref.read(selectedCantonProvider.notifier).state =
                              value;
                          // Actualizar el campo ciudad en el form
                          ref
                              .read(empresaFormProvider(empresa).notifier)
                              .onCiudadChanged(value);
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Ciudad',
                        errorText: empresaForm.ciudad.errorMessage,
                      ),
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (e, _) => Text('Error al cargar ciudades: $e'),
                )
              : DropdownButtonFormField<String>(
                  value: null,
                  hint: const Text('Selecciona una provincia primero'),
                  items: const [],
                  onChanged:
                      null, // Deshabilitado hasta que se seleccione una provincia
                ),

          const SizedBox(height: 15),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Nombre Comercial',
            initialValue: empresaForm.nombreComercial.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onNombreComercialChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: empresaForm.nombreComercial.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
          CustomTextField(
            hint: '172164512-4',
            isTopField: true,
            isBottomField: true,
            keyboardType: TextInputType.number,
            label: 'RUC',
            initialValue: empresaForm.identificacion.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onIdenticacionChanged(value),
            errorMessage: empresaForm.identificacion.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Razon social',
            initialValue: empresaForm.razonSocial.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onRazonSocialChanged(value),
            errorMessage: empresaForm.razonSocial.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Direccion',
            keyboardType: TextInputType.multiline,
            initialValue: empresaForm.direccion.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onDireccionChanged(value),
            errorMessage: empresaForm.direccion.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Email',
            keyboardType: TextInputType.emailAddress,
            textCapitalization: TextCapitalization.none,
            initialValue: empresaForm.correo.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onCorreoChanged(value),
            errorMessage: empresaForm.correo.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            hint: '098 765 4321',
            isTopField: true,
            isBottomField: true,
            label: 'Celular',
            keyboardType: TextInputType.number,
            initialValue: empresaForm.celular.value,
            onChanged: (value) => ref
                .read(empresaFormProvider(empresa).notifier)
                .onCelularChanged(value),
            errorMessage: empresaForm.celular.errorMessage,
          ),

          const SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
