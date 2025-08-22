
import 'package:admin_facturacion_app/presentation/administrador/productos/widgets/decoration_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../../../../domain/entity/producto_impuesto.dart';
import '../../../../shared/shared.dart';
import '../../state/producto_impuesto/forms/producto_impuesto_form_provider.dart';
import '../../state/producto_impuesto/sri_impuesto_state.dart';
import '../../state/producto_impuesto/update_producto_impuesto_provider.dart';

class ProductoImpuestoPage extends ConsumerWidget {
  final String idProductoImpuesto;
  const ProductoImpuestoPage({super.key, required this.idProductoImpuesto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idProductoImpuesto == 'new';
    final appBarTitle =
        isCreatingNew ? 'Crear Producto Impuesto' : 'Editar Producto Impuesto';
    final snackbarMsg =
        isCreatingNew ? 'Impuesto Creado' : 'Impuesto Actualizado';

    final productoImpuestoState =
        ref.watch(createUpdateProductoImpuestoProvider(idProductoImpuesto));

    final isPosting = productoImpuestoState.productoImpuesto != null
        ? ref.watch(productoImpuestoFormProvider(
                productoImpuestoState.productoImpuesto!)
            .select((state) => state.isPosting))
        : false;

    if (productoImpuestoState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<ProductoImpuestoFormState>(
        productoImpuestoFormProvider(productoImpuestoState.productoImpuesto!),
        (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);
      }
    });

    return Stack(
      children: [
        GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: CommonPageScaffold(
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
                      style: context.typography.headlineSmall?.copyWith(
                          color: context.theme.colorScheme.onSurface),
                    ),
                  ],
                ),
                onPressed: () {
                  final productoImpuestoForm = ref.read(
                      productoImpuestoFormProvider(
                          productoImpuestoState.productoImpuesto!));

                  if (productoImpuestoForm.nombre.value.isEmpty ||
                      productoImpuestoForm.valor.value.isEmpty ||
                      productoImpuestoForm.sriCodigo.value.isEmpty ||
                      productoImpuestoForm.tipo.isEmpty ||
                      productoImpuestoForm.sriImpuestoId.isEmpty) {
                    showErrorMessage(context,
                        'Todos los campos son obligatorios, incluyendo Tipo de impuesto y SRI impuesto');
                    return;
                  }

                  ref
                      .read(productoImpuestoFormProvider(
                              productoImpuestoState.productoImpuesto!)
                          .notifier)
                      .onFormSubmit()
                      .then((success) {
                    if (success) {
                      // ignore: use_build_context_synchronously
                      if (isCreatingNew) Navigator.pop(context);
                      // ignore: use_build_context_synchronously
                      showSuccessMessage(context, snackbarMsg);
                    }
                  });
                },
              ),
              child: _ProductoImpuestoView(
                productoImpuesto: productoImpuestoState.productoImpuesto!,
              ),
            )),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
  }
}

class _ProductoImpuestoView extends ConsumerWidget {
  final ProductoImpuesto productoImpuesto;

  const _ProductoImpuestoView({
    required this.productoImpuesto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView(
      children: [
        const SizedBox(height: 15),
        _ProductoImpuestoInformation(
          productoImpuesto: productoImpuesto,
        ),
      ],
    );
  }
}

class _ProductoImpuestoInformation extends ConsumerWidget {
  final ProductoImpuesto productoImpuesto;

  const _ProductoImpuestoInformation({
    required this.productoImpuesto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productoImpuestoForm =
        ref.watch(productoImpuestoFormProvider(productoImpuesto));
    final sriImpuestos = ref.watch(sriImpuestosStateProvider); // StreamProvider de SRI impuestos

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            textCapitalization: TextCapitalization.characters,
            label: 'Nombre Impuesto',
            initialValue: productoImpuestoForm.nombre.value,
            onChanged: (value) => ref
                .read(productoImpuestoFormProvider(productoImpuesto).notifier)
                .onNombreChanged(value),
            errorMessage: productoImpuestoForm.nombre.errorMessage,
          ),
          const SizedBox(height: 10),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            keyboardType: TextInputType.number,
            label: 'Valor Impuesto',
            initialValue: productoImpuestoForm.valor.value,
            onChanged: (value) => ref
                .read(productoImpuestoFormProvider(productoImpuesto).notifier)
                .onValorChanged(value),
            errorMessage: productoImpuestoForm.valor.errorMessage,
          ),
          const SizedBox(height: 10),

          // Dropdown para Tipo de Impuesto
          DropdownButtonFormField<String>(
            value: productoImpuestoForm.tipo.isEmpty
                ? null
                : productoImpuestoForm.tipo,
            decoration: dropdownDecoration(
              context,
              label: 'Tipo de Impuesto',
              errorText: productoImpuestoForm.tipo.isEmpty
                  ? 'Seleccione un tipo de impuesto'
                  : null,
            ),
            items: const [
              DropdownMenuItem(value: 'PORCENTAJE', child: Text('Porcentaje')),
              DropdownMenuItem(value: 'VALOR', child: Text('Valor')),
            ],
            onChanged: (value) {
              ref
                  .read(productoImpuestoFormProvider(productoImpuesto).notifier)
                  .onTipoChanged(value ?? '');
            },
          ),

          const SizedBox(height: 10),

          // Dropdown para SRI Impuestos
          sriImpuestos.when(
            data: (sriList) {
              return DropdownButtonFormField<String>(
                value: productoImpuestoForm.sriImpuestoId.isEmpty
                    ? null
                    : productoImpuestoForm.sriImpuestoId,
                decoration: dropdownDecoration(
                  context,
                  label: 'SRI Impuesto',
                  errorText: productoImpuestoForm.sriImpuestoId.isEmpty
                      ? 'Seleccione un SRI impuesto'
                      : null,
                ),
                icon: Icon(
                  Icons.arrow_drop_down,
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
                dropdownColor: Theme.of(context).colorScheme.surface,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
                items: sriList.map((sri) {
                  return DropdownMenuItem(
                    value: sri.uid,
                    child: Text(sri.nombre),
                  );
                }).toList(),
                onChanged: (value) {
                  ref
                      .read(productoImpuestoFormProvider(productoImpuesto)
                          .notifier)
                      .onSriImpuestoIdChanged(value ?? '');
                },
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (error, stack) =>
                const Text('No se encontraron SRI impuestos'),
          ),

          const SizedBox(height: 10),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'SRI Código',
            initialValue: productoImpuestoForm.sriCodigo.value,
            onChanged: (value) => ref
                .read(productoImpuestoFormProvider(productoImpuesto).notifier)
                .onCodigoSRIChanged(value),
            errorMessage: productoImpuestoForm.sriCodigo.errorMessage,
          ),
        ],
      ),
    );
  }
}
