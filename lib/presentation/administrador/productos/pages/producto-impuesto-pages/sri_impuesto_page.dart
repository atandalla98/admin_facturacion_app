
import 'package:admin_facturacion_app/domain/entity/sri_impuesto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../../../shared/shared.dart';
import '../../state/producto_impuesto/forms/sri_impuesto_form_provider.dart';
import '../../state/producto_impuesto/update_sri_impuesto_provider.dart';

class SriImpuestoPage extends ConsumerWidget {
  final String idSriImpuesto;
  const SriImpuestoPage({super.key, required this.idSriImpuesto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idSriImpuesto == 'new';
    final appBarTitle =
        isCreatingNew ? 'Crear Impuesto SRI' : 'Editar Impuesto';
    final snackbarMsg =
        isCreatingNew ? 'SRI Impuesto Creado' : 'SRI Impuesto Actualizado';

    final sriImpuestoState =
        ref.watch(createUpdateSRIImpuestoProvider(idSriImpuesto));

    final isPosting = sriImpuestoState.sriImpuesto != null
        ? ref.watch(sriImpuestoFormProvider(sriImpuestoState.sriImpuesto!)
            .select((state) => state.isPosting))
        : false;

    if (sriImpuestoState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<SRIImpuestoFormState>(
        sriImpuestoFormProvider(sriImpuestoState.sriImpuesto!),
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
                  final sriImpuestoForm = ref.read(
                      sriImpuestoFormProvider(sriImpuestoState.sriImpuesto!));

                  if (sriImpuestoForm.nombre.value.isEmpty) {
                    showErrorMessage(
                        context, 'Obligatorio llenar todos los campos');
                    return;
                  }

                  ref
                      .read(
                          sriImpuestoFormProvider(sriImpuestoState.sriImpuesto!)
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
              child: _SRIImpuestoView(
                sriImpuesto: sriImpuestoState.sriImpuesto!,
              ),
            )),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
  }
}

class _SRIImpuestoView extends ConsumerWidget {
  final SRIImpuesto sriImpuesto;

  const _SRIImpuestoView({
    required this.sriImpuesto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView(
      children: [
        const SizedBox(height: 15),
        _SRIImpuestoInformation(
          sriImpuesto: sriImpuesto,
        ),
      ],
    );
  }
}

class _SRIImpuestoInformation extends ConsumerWidget {
  final SRIImpuesto sriImpuesto;

  const _SRIImpuestoInformation({
    required this.sriImpuesto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sriImpuestoForm = ref.watch(sriImpuestoFormProvider(sriImpuesto));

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
            initialValue: sriImpuestoForm.nombre.value,
            onChanged: (value) => ref
                .read(sriImpuestoFormProvider(sriImpuesto).notifier)
                .onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: sriImpuestoForm.nombre.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
