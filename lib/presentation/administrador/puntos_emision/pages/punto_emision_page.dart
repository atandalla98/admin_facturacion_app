

import 'package:admin_facturacion_app/presentation/administrador/empresa/state/empresa_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../../profile/state/profile_state.dart';
import '../../provincias/state/provincia_state.dart';
import '../../../shared/shared.dart';
import '../state/form/punto_form_provider.dart';
import '../state/update_punto_emision_provider.dart';

class PuntoEmisionPage extends ConsumerWidget {
  final String idPuntoEmision;
  const PuntoEmisionPage({super.key, required this.idPuntoEmision});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    ref.watch(empresasStateProvider);
    
    final idSucursal = ref.watch(selectedSucursalProvider);
    final isCreatingNew = idPuntoEmision == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Punto Emision' : 'Editar Punto Emision';
    final snackbarMsg = isCreatingNew ? 'Punto Emision Creado' : 'Punto Emision Actualizado';

    final puntoEmisionState = ref.watch(createUpdatePuntoEmisionProvider(idPuntoEmision));

    if (puntoEmisionState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<PuntoEmisionFormState>(puntoEmisionFormProviderPos(puntoEmisionState.puntoEmision!),
        (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);
      }
    });

    return CommonPageScaffold(
      title: appBarTitle,
      floatingActionButton:  FloatingActionButton.extended(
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
            final puntoEmisionForm =
                ref.read(puntoEmisionFormProviderPos(puntoEmisionState.puntoEmision!));

            if (puntoEmisionForm.codigoAutorizacion.isEmpty ||
                puntoEmisionForm.nombrePersonal.isEmpty) {
              showErrorMessage(context, 'Obligatorio llenar todos los campos');
              return;
            }

         
            ref
                .read(puntoEmisionFormProviderPos(puntoEmisionState.puntoEmision!).notifier)
                .onFormSubmit(currentUser.value!.uid,  idSucursal ?? ''  )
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
        child: _PuntoEmisionView(
          puntoEmision: puntoEmisionState.puntoEmision!,
        ),
      ),
    );
  }
}

class _PuntoEmisionView extends ConsumerWidget {
  final PuntosEmision puntoEmision;

  const _PuntoEmisionView({
    required this.puntoEmision,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return ListView(
      children: [

        const SizedBox(height: 15),
        _PuntoEmisionInformation(
          puntoEmision: puntoEmision,
        ),
      ],
    );
  }
}

class _PuntoEmisionInformation extends ConsumerWidget {
  final PuntosEmision puntoEmision;

  const _PuntoEmisionInformation({
    required this.puntoEmision,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sucursalForm = ref.watch(puntoEmisionFormProviderPos(puntoEmision));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         const SizedBox(height: 15),
          Text('Estado del punto de emisión', style: context.typography.headlineLarge),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  title: Text('Activo'),
                  value: true,
                  groupValue: sucursalForm.isEnabledModoApp,
                  onChanged: (value) => ref
                      .read(puntoEmisionFormProviderPos(puntoEmision).notifier)
                      .onIsEnabledModoAppChanged(value ?? false),
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  title: Text('Inactivo'),
                  value: false,
                  groupValue: sucursalForm.isEnabledModoApp,
                  onChanged: (value) => ref
                      .read(puntoEmisionFormProviderPos(puntoEmision).notifier)
                      .onIsEnabledModoAppChanged(value ?? false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text('Persona encargada', style: context.typography.headlineLarge),
          const SizedBox(height: 10),
          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Nombre completo ',
            initialValue: sucursalForm.nombrePersonal ?? '',
            onChanged: (value) => ref
                .read(puntoEmisionFormProviderPos(puntoEmision).notifier)
                .onNombrePersonalChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            
          ),
          const SizedBox(
            height: 10,
          ),
          CustomTextField(
            keyboardType: TextInputType.number,
            isTopField: true,
            isBottomField: true,
            label: 'Código de autorización',
            initialValue: sucursalForm.codigoAutorizacion ?? '',
            onChanged: (value) => ref
                .read(puntoEmisionFormProviderPos(puntoEmision).notifier)
                .onCodigoAutorizacionChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            
          ),

          const SizedBox(height: 20),
          if (sucursalForm.codigoAutorizacion.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Código QR generado:', style: context.typography.bodyMedium),
                const SizedBox(height: 10),
                Center(
                  child: QrImageView(
                    
                    data: sucursalForm.codigoAutorizacion,
                    version: QrVersions.auto,
                    size: 150.0,
                    gapless: false,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
