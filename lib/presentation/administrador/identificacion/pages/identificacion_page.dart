
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../../shared/shared.dart';
import '../state/forms/identificacion_form_provider.dart';
import '../state/update_identificacion_provider.dart';

class IdentificacionPage extends ConsumerWidget {
  final String idIdentificacion;
  const IdentificacionPage({super.key, required this.idIdentificacion});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isCreatingNew = idIdentificacion == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Identificación' : 'Editar Identificación';
    final snackbarMsg = isCreatingNew ? 'Identificación Creado' : 'Identificación Actualizado';
    
    final identificacionState = ref.watch(createUpdateIdentificacionProvider(idIdentificacion));

    final isPosting = identificacionState.identificacion != null
        ? ref.watch(identificacionFormProvider(identificacionState.identificacion!)
            .select((state) => state.isPosting))
        : false;

    if (identificacionState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<IdentificacionFormState>(identificacionFormProvider(identificacionState.identificacion!),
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
          child: Scaffold(
            appBar: AppBar(
              title:
                  Text(appBarTitle),
            ),
            body: _IdentificacionView(
                identificacion: identificacionState.identificacion!,
                ),
            floatingActionButton: 
            
            CustomFloatingActionButtonExtended(
              heroTag: 'crear_identificacion_tag',
              onPressed: () {
                final identificacionForm = ref.read(identificacionFormProvider(identificacionState.identificacion!));

                if (identificacionForm.identificacion.value.isEmpty) {
                  showErrorMessage(
                      context, 'Obligatorio llenar todos los campos');
                  return;
                }

                ref.read(identificacionFormProvider(identificacionState.identificacion!).notifier)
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
          ),
        ),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
  }
}

class _IdentificacionView extends ConsumerWidget {
  final Identificacion identificacion;

  const _IdentificacionView({
    required this.identificacion,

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
        // const SizedBox(height: 15),
        // Text(
        //     textAlign: TextAlign.center,
        //     'Completa los siguientes campos',  
        //     style: textStyles.labelSmall!.copyWith(fontWeight: FontWeight.bold, )),

        
        const SizedBox(height: 15),
        _IdentificacionInformation(
          identificacion: identificacion,
        ),
      ],
    );
  }
}

class _IdentificacionInformation extends ConsumerWidget {
  final Identificacion identificacion;

  const _IdentificacionInformation({
    required this.identificacion,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final identificacionForm = ref.watch(identificacionFormProvider(identificacion));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Tipo Identificación',
            initialValue: identificacionForm.identificacion.value,
            onChanged: (value) => ref
                .read(identificacionFormProvider(identificacion).notifier)
                .onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: identificacionForm.identificacion.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

        ],
      ),
    );
  }
}
