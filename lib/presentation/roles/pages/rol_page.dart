
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../../domain/entity/rol.dart';
import '../../shared/shared.dart';
import '../state/form/rol_form_provider.dart';
import '../state/update_rol_provider.dart';

class RolPage extends ConsumerWidget {
  final String idRol;
  const RolPage({super.key, required this.idRol});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idRol == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Rol' : 'Editar Rol';
    final snackbarMsg = isCreatingNew ? 'Rol Creado' : 'Rol Actualizado';

    final rolState = ref.watch(createUpdateRolProvider(idRol));

    final isPosting = rolState.rol != null
        ? ref.watch(
            rolFormProvider(rolState.rol!).select((state) => state.isPosting))
        : false;

    if (rolState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<RolFormState>(rolFormProvider(rolState.rol!), (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);
      }
    });

    return Stack(
      children: [
        CommonPageScaffold(
          title: appBarTitle,
          floatingActionButton: FloatingActionButton.extended(
              onPressed: () {
                final rolForm = ref.read(rolFormProvider(rolState.rol!));

                if (rolForm.rol.value.isEmpty) {
                  showErrorMessage(
                      context, 'Obligatorio llenar todos los campos');
                  return;
                }

                ref
                    .read(rolFormProvider(rolState.rol!).notifier)
                    .onFormSubmit()
                    .then((success) {
                  if (success) {
                    if (isCreatingNew) Navigator.pop(context);
                    showSuccessMessage(context, snackbarMsg);
                  }
                });
              },
              label: Text('Crear Rol')),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: _RolView(
              rol: rolState.rol!,
            ),
          ),
        ),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
   
  }
}

class _RolView extends ConsumerWidget {
  final Rol rol;

  const _RolView({
    required this.rol,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final textStyles = Theme.of(context).textTheme;

    return ListView(
      children: [
        const SizedBox(height: 15),
        _RolInformation(
          rol: rol,
        ),
      ],
    );
  }
}

class _RolInformation extends ConsumerWidget {
  final Rol rol;

  const _RolInformation({
    required this.rol,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rolForm = ref.watch(rolFormProvider(rol));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Tipo Rol',
            initialValue: rolForm.rol.value,
            onChanged: (value) =>
                ref.read(rolFormProvider(rol).notifier).onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: rolForm.rol.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
