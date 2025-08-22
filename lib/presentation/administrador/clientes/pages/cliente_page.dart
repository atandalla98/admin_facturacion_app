
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../identificacion/state/identificacion_state.dart';
import '../../../shared/shared.dart';
import '../state/forms/cliente_form_provider.dart';
import '../state/update_cliente_provider.dart';
import '../widgets/card_list_identificacion.dart';

class ClientePage extends ConsumerWidget {
  final String clienteId;
  const ClientePage({super.key, required this.clienteId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = clienteId == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Cliente' : 'Editar Cliente';
    final snackbarMsg =
        isCreatingNew ? 'Cliente Creado' : 'Cliente Actualizado';

    final clienteState = ref.watch(createUpdateClienteProvider(clienteId));

    // final cliente = isCreatingNew
    //     ? null
    //     : ref.watch(clienteDetailStateProvider(clienteId ?? ''));

    // final isPosting = clienteState.cliente != null
    //     ? ref.watch(clienteFormProvider(clienteState.cliente!)
    //         .select((state) => state.isPosting))
    //     : false;

    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    
    if (clienteState.isLoading) {
       return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<ClienteFormState>(clienteFormProvider(clienteState.cliente!),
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
            final clienteForm =
                ref.read(clienteFormProvider(clienteState.cliente!));

            if (clienteForm.identificacion.value.isEmpty ||
                clienteForm.nombre.value.isEmpty ||
                clienteForm.celular.value.isEmpty ||
                clienteForm.apellido.value.isEmpty ||
                clienteForm.correo.value.isEmpty ||
                clienteForm.direccion.value.isEmpty) {
              showErrorMessage(context, 'Obligatorio llenar todos los campos');
              return;
            }

            ref
                .read(clienteFormProvider(clienteState.cliente!).notifier)
                .onFormSubmit(selectedEmpresaId)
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
        child: _ClienteView(
          cliente: clienteState.cliente!,
        ),
      ),
    );
  }
}

class _ClienteView extends ConsumerWidget {
  final Cliente cliente;

  const _ClienteView({
    required this.cliente,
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
        _ClienteInformation(
          cliente: cliente,
        ),
      ],
    );
  }
}

class _ClienteInformation extends ConsumerWidget {
  final Cliente cliente;

  const _ClienteInformation({
    required this.cliente,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clienteForm = ref.watch(clienteFormProvider(cliente));

    // final asignacionForm = ref.watch(asignacionFormProvider(asignacion));
    final identificacionesState = ref.watch(identificacionesStateProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Manejo del estado asíncrono con AsyncValue
          identificacionesState.when(
            data: (identificaciones) => CardListIdentificacion(
              cliente: cliente,
              identificacion:
                  identificaciones, // Ahora pasamos correctamente List<Identificacion>
              tipoIdentificacion: clienteForm.tipoIdentificacion,
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(child: Text('Error: $error')),
          ),

          const SizedBox(
            height: 10,
          ),

          // Solo mostrar el campo 'Cédula Ruc' si tipoIdentificacion no está vacío
          CustomTextField(
            hint: '172164512-4',
            isTopField: true,
            isBottomField: true,
            keyboardType: TextInputType.number,
            label: 'N° Documento',
            initialValue: clienteForm.identificacion.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onIdenticacionCliente(value),
            errorMessage: clienteForm.identificacion.errorMessage,
            enabled: clienteForm.tipoIdentificacion
                .isNotEmpty, // Bloquea el campo si no hay identificación seleccionada
          ),

          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Nombre',
            initialValue: clienteForm.nombre.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: clienteForm.nombre.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Apellido',
            initialValue: clienteForm.apellido.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onApellidoChanged(value),
            errorMessage: clienteForm.apellido.errorMessage,
          ),

          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Correo',
            keyboardType: TextInputType.emailAddress,
            textCapitalization: TextCapitalization.none,
            initialValue: clienteForm.correo.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onCorreoChanged(value),
            errorMessage: clienteForm.correo.errorMessage,
          ),

          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Direccion',
            keyboardType: TextInputType.multiline,
            initialValue: clienteForm.direccion.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onDireccionChanged(value),
            errorMessage: clienteForm.direccion.errorMessage,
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
            initialValue: clienteForm.celular.value,
            onChanged: (value) => ref
                .read(clienteFormProvider(cliente).notifier)
                .onCelularChanged(value),
            errorMessage: clienteForm.celular.errorMessage,
          ),

          const SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
