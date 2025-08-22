

import 'package:admin_facturacion_app/presentation/administrador/empresa/state/empresa_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../profile/state/profile_state.dart';
import '../../provincias/state/provincia_state.dart';
import '../../../shared/shared.dart';
import '../state/form/sucursal_form_provider.dart';
import '../state/update_sucursal_provider.dart';
import '../widgets/card_puntos_emision.dart';
import '../widgets/dropdown_ciudad.dart';
import '../widgets/dropdown_empresa.dart';
import '../widgets/dropdown_provincia.dart';

class SucursalPage extends ConsumerWidget {
  final String idSucursal;
  const SucursalPage({super.key, required this.idSucursal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    ref.watch(empresasStateProvider);

    final isCreatingNew = idSucursal == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Sucursal' : 'Editar Sucursal';
    final snackbarMsg =
        isCreatingNew ? 'Sucursal Creado' : 'Sucursal Actualizado';

    final sucursalState = ref.watch(createUpdateSucursalProvider(idSucursal));
final isEditingMap = ref.watch(editModeProvider);

final isEditing = isEditingMap.values.any((value) => value);

    if (sucursalState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<SucursalFormState>(sucursalFormProvider(sucursalState.sucursal!),
        (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);
      }
    });

    return CommonPageScaffold(
      title: appBarTitle,
      floatingActionButton: isEditing
      ? null
      : FloatingActionButton.extended(
          icon: Icon(
            Icons.add_rounded,
            color: context.theme.colorScheme.onSurface,
          ),
          label: Row(
            children: [
              Text(
                'Guardar',
                style: context.typography.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.theme.colorScheme.onSurface),
              ),
            ],
          ),
          elevation: 3,
          onPressed: (){
            final sucursalForm =
                ref.read(sucursalFormProvider(sucursalState.sucursal!));

            if (sucursalForm.nombre.value.isEmpty ||
                sucursalForm.establecimiento.value.isEmpty ||
                sucursalForm.celular.value.isEmpty ||
                sucursalForm.provincia.value.isEmpty ||
                sucursalForm.ciudad.value.isEmpty ||
                sucursalForm.direccion.value.isEmpty) {
              showErrorMessage(context, 'Obligatorio llenar todos los campos');
              return;
            }

         
            ref
                .read(sucursalFormProvider(sucursalState.sucursal!).notifier)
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
        child: _SucursalView(
          sucursal: sucursalState.sucursal!,
        ),
      ),
    );
  }
}

class _SucursalView extends ConsumerWidget {
  final Sucursal sucursal;

  const _SucursalView({
    required this.sucursal,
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
        _SucursalInformation(
          sucursal: sucursal,
        ),
      ],
    );
  }
}

class _SucursalInformation extends ConsumerWidget {
  final Sucursal sucursal;

  const _SucursalInformation({
    required this.sucursal,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sucursalForm = ref.watch(sucursalFormProvider(sucursal));
    final provinciasStream = ref.watch(provinciasStreamProvider);
    // final empresasAsyncValue = ref.watch(empresasStateProvider);
    final empresasAsyncValue = ref.watch(empresasByUserStateProvider);

    final isReadyForPuntosEmision =
        ref.watch(isReadyForPuntosEmisionProvider(sucursal));
    final puntosEmision =
        ref.watch(sucursalFormProvider(sucursal)).puntosEmision;

    // Inicializar selectedProvincia y selectedCanton desde empresaForm, validando que no sean vacíos o nulos
    final selectedProvincia =
        (ref.watch(selectedProvinciaProvider)?.isNotEmpty ?? false)
            ? ref.watch(selectedProvinciaProvider)
            : (sucursalForm.provincia.value.isNotEmpty
                ? sucursalForm.provincia.value
                : null);

    final selectedCanton =
        (ref.watch(selectedCantonProvider)?.isNotEmpty ?? false)
            ? ref.watch(selectedCantonProvider)
            : (sucursalForm.ciudad.value.isNotEmpty
                ? sucursalForm.ciudad.value
                : null);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          EmpresaDropdown(
            empresasAsyncValue: empresasAsyncValue,
            sucursalForm: sucursalForm,
            onEmpresaChanged: (String idEmpresa) {
              ref
                  .read(sucursalFormProvider(sucursal).notifier)
                  .onEmpresaChanged(idEmpresa);
            },
          ),
          const SizedBox(height: 15),
          ProvinciaDropdown(
            provinciasAsyncValue: provinciasStream,
            selectedProvincia: selectedProvincia,
            onProvinciaChanged: (String value) {
              ref.read(selectedProvinciaProvider.notifier).state = value;
              ref.read(selectedCantonProvider.notifier).state = null;
              ref
                  .read(sucursalFormProvider(sucursal).notifier)
                  .onProvinciaChanged(value);
            },
            errorText: sucursalForm.provincia.errorMessage,
          ),
          const SizedBox(height: 10),
          CantonDropdown(
            provinciasAsyncValue: provinciasStream,
            selectedProvincia: selectedProvincia,
            selectedCanton: selectedCanton,
            onCantonChanged: (String value) {
              ref.read(selectedCantonProvider.notifier).state = value;
              ref
                  .read(sucursalFormProvider(sucursal).notifier)
                  .onCiudadChanged(value);
            },
            errorText: sucursalForm.ciudad.errorMessage,
          ),
          const SizedBox(height: 15),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Nombre Sucursal',
            initialValue: sucursalForm.nombre.value,
            onChanged: (value) => ref
                .read(sucursalFormProvider(sucursal).notifier)
                .onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: sucursalForm.nombre.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
          CustomTextField(
            keyboardType: TextInputType.number,
            isTopField: true,
            isBottomField: true,
            label: 'Establecimiento',
            initialValue: sucursalForm.establecimiento.value,
            onChanged: (value) => ref
                .read(sucursalFormProvider(sucursal).notifier)
                .onEstablecimientoChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: sucursalForm.establecimiento.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Direccion',
            keyboardType: TextInputType.multiline,
            initialValue: sucursalForm.direccion.value,
            onChanged: (value) => ref
                .read(sucursalFormProvider(sucursal).notifier)
                .onDireccionChanged(value),
            errorMessage: sucursalForm.direccion.errorMessage,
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
            initialValue: sucursalForm.celular.value,
            onChanged: (value) => ref
                .read(sucursalFormProvider(sucursal).notifier)
                .onCelularChanged(value),
            errorMessage: sucursalForm.celular.errorMessage,
          ),
          const SizedBox(height: 15),
          isReadyForPuntosEmision || puntosEmision.isNotEmpty
              ? CardPuntosEmision(sucursal: sucursal)
              : const Center(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('No existen puntos de emisión'),
                    ),
                  ),
                ),
                 const SizedBox(height: 25),
        ],
      ),
    );
  }
}
