import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common/common.dart';
import '../../../domain/domain.dart';
import '../../administrador/empresa/state/empresa_state.dart';
import '../../administrador/empresa/widgets/card_gradient_select_empresa.dart';
import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../administrador/profile/widgets/msg_no_empresa.dart';
import '../../administrador/profile/widgets/profile_image.dart';
import '../../administrador/sucursal/state/sucursal_state.dart';
import '../../roles/state/rol_state.dart';
import '../../shared/custom_text_field_floating.dart';
import '../../shared/shared.dart';
import '../state/update_usuario_state.dart';
import '../state/usuario_form_provider.dart';


final selectedSucursalAdminProvider = StateProvider<String?>((ref) => null);
final selectedPuntoEmisionAdminProvider = StateProvider<String?>((ref) => null);

final selectedIdentificacionProvider =
    StateProvider<Identificacion?>((ref) => null);

class UsuarioPage extends ConsumerWidget {
  final String idUsuario;
  const UsuarioPage({super.key, required this.idUsuario});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idUsuario == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Usuario' : 'Editar Usuario';
    final snackbarMsg =
        isCreatingNew ? 'Usuario Creado' : 'Usuario Actualizado';

    final usuarioState = ref.watch(createUpdateUsuarioProvider(idUsuario));

    final isPosting = usuarioState.usuario != null
        ? ref.watch(usuarioFormProvider(usuarioState.usuario!)
            .select((state) => state.isPosting))
        : false;

    if (usuarioState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    if (usuarioState.usuario == null) {
    return const CommonPageScaffold(
      title: 'Error',
      child: Center(
        child: Text('No se encontró el usuario'),
      ),
    );
  }

    ref.listen<UsuarioFormState>(usuarioFormProvider(usuarioState.usuario!),
      (previous, next) {
    if (next.errorMessage?.isNotEmpty == true) {
      showErrorMessage(context, next.errorMessage!);
    }
  });

    return Stack(
      children: [
        CommonPageScaffold(
            title: appBarTitle,
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: Column(
                children: [
                  Expanded(
                    child: _UsuarioView(
                      usuario: usuarioState.usuario!,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Activar la validación en el notifier
                          ref
                              .read(usuarioFormProvider(usuarioState.usuario!)
                                  .notifier)
                              .onFormSubmit()
                              .then((success) {
                            if (!success) {
                              showErrorMessage(context,
                                  'Por favor, completa los campos correctamente para continuar');
                              return;
                            }

                            showSuccessMessage(context, snackbarMsg);
                            // ref.read(profileCompletionProvider.notifier).state =
                            //     true;

                            Navigator.pop(context);
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12.0), // Altura del botón
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                10.0), // Bordes redondeados
                            side: BorderSide(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onTertiary
                                  .withOpacity(0.5), // Color del borde
                              width: 2.0, // Grosor del borde
                            ),
                          ),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .onTertiary, // Color de fondo
                          elevation: 4.0, // Sombra del botón
                        ),
                        child: Text(
                          'Guardar',
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface, // Color del texto
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
  }
}

class _UsuarioView extends ConsumerWidget {
  final AppUser usuario;

  const _UsuarioView({
    required this.usuario,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final textStyles = Theme.of(context).textTheme;

    return ListView(
      children: [
        const SizedBox(height: 15),
        _UsuarioInformation(
          usuario: usuario,
        ),
      ],
    );
  }
}

class _UsuarioInformation extends ConsumerWidget {
  final AppUser usuario;

  const _UsuarioInformation({
    required this.usuario,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaQuery = MediaQuery.of(context).size;
    final usuarioForm = ref.watch(usuarioFormProvider(usuario));
    final roles = ref.watch(rolesStateProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    
    if (selectedEmpresaId == null) {
      return const MsgNoEmpresa();
    }
    final empresaAsyncValue = ref.watch(empresaDetailStateProvider(selectedEmpresaId));
  
   final sucursalAsyncValue = ref.watch(sucursalesStateProvider);
    final selectedSucursal = ref.watch(selectedSucursalAdminProvider);
    final puntosEmisionAsyncValue = selectedSucursal != null
        ? ref.watch(puntosEmisionBySucursalProvider(selectedSucursal))
        : AsyncValue.data(<PuntosEmision>[]);


    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Foto Perfíl',
                  style: context.typography.headlineSmall,
                ),
                Text(
                  'Foto Portada',
                  style: context.typography.headlineSmall,
                ),
              ]),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Container(
                  height: mediaQuery.height * 0.2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ProfileImageUpdater(
                        imageUrl: usuario.avatar,
                        userId: usuario.uid,
                        type: ImageType.avatar,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: mediaQuery.height * 0.2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ProfileImageUpdater(
                        imageUrl: usuario.cover,
                        userId: usuario.uid,
                        type: ImageType.cover,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          empresaAsyncValue.when(
            data: (empresa) {
              return CardGradientSelectEmpresa(
                empresaUnica: empresa,
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (error, stack) => const Text('Error'),
          ),

          const SizedBox(height: 15),

// Dropdown de Roles
          roles.when(
            data: (rolesList) {
              if (rolesList.isEmpty) {
                // Si no hay roles disponibles, mostrar un mensaje en el dropdown
                return DropdownButtonFormField<String>(
                  value: null,
                  hint: const Text('No hay roles disponibles'),
                  items: const [
                    DropdownMenuItem<String>(
                      value: null,
                      child: Text('No hay roles disponibles'),
                    ),
                  ],
                  onChanged: null, // Desactiva el dropdown ya que no hay roles
                  decoration: const InputDecoration(
                    labelText: 'Rol',
                  ),
                );
              }

              // Si hay roles disponibles, configurar el rol seleccionado por nombre
              final rolSeleccionado = rolesList
                  .firstWhere(
                    (rol) => rol.nombreRol == usuarioForm.idRol,
                    orElse: () => rolesList.first,
                  )
                  .nombreRol;

              return DropdownButtonFormField<String>(
                value: rolSeleccionado,
                hint: const Text('Selecciona un rol'),
                items: rolesList.map((rol) {
                  return DropdownMenuItem<String>(
                    value: rol.nombreRol, // Usar nombreRol como valor
                    child: Text(rol.nombreRol),
                  );
                }).toList(),
                onChanged: (nombreRol) {
                  if (nombreRol != null) {
                    // Actualizar el idRol en el formulario basado en nombreRol
                    ref
                        .read(usuarioFormProvider(usuario).notifier)
                        .onRolChanged(nombreRol);
                  }
                },
                decoration: InputDecoration(
                  labelText: 'Rol',
                  errorText: usuarioForm.showErrors &&
                          (usuarioForm.idRol == null ||
                              usuarioForm.idRol!.isEmpty)
                      ? 'Debe seleccionar un rol'
                      : null,
                ),
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('Error al cargar roles: $e'),
          ),

          const SizedBox(height: 15),

          sucursalAsyncValue.when(
          data: (sucursales) {
            if (sucursales.isEmpty) {
              return DropdownButtonFormField<String>(
                value: null,
                hint: const Text('No hay sucursales disponibles'),
                items: const [
                  DropdownMenuItem<String>(
                    value: null,
                    child: Text('No hay sucursales disponibles'),
                  ),
                ],
                onChanged: null,
                decoration: const InputDecoration(labelText: 'Sucursal'),
              );
            }

            return DropdownButtonFormField<String>(
              value: selectedSucursal,
              hint: const Text('Selecciona una sucursal'),
              items: sucursales.map((sucursal) {
                return DropdownMenuItem<String>(
                  value: sucursal.uid,
                  child: Text(sucursal.nombre),
                );
              }).toList(),
              onChanged: (idSucursal) {
                ref.read(selectedSucursalAdminProvider.notifier).state = idSucursal;
                // Reiniciar el punto de emisión seleccionado al cambiar de sucursal
                ref.read(selectedPuntoEmisionAdminProvider.notifier).state = null;
              },
              decoration: const InputDecoration(labelText: 'Sucursal'),
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => const Text('Error al cargar sucursales'),
        ),

        const SizedBox(height: 15),

        // Dropdown de Puntos de Emisión
        puntosEmisionAsyncValue.when(
          data: (puntosEmision) {
            if (puntosEmision.isEmpty) {
              return DropdownButtonFormField<String>(
                value: null,
                items: const [
                  DropdownMenuItem<String>(
     
                    child: Text('No hay puntos disponibles'),
                  ),
                ],
                onChanged: null,
                decoration: const InputDecoration(labelText: 'Punto de Emisión'),
              );
            }

            final selectedPuntoEmision = ref.watch(selectedPuntoEmisionAdminProvider);

            return DropdownButtonFormField<String>(
              value: selectedPuntoEmision,
              hint: const Text('Selecciona un punto de emisión'),
              items: puntosEmision.map((puntoEmision) {
                return DropdownMenuItem<String>(
                  value: puntoEmision.uid,
                  child: Text("${puntoEmision.numero} - ${puntoEmision.modoApp}"),
                );
              }).toList(),
              onChanged: (idPuntoEmision) {
                ref
                    .read(selectedPuntoEmisionAdminProvider.notifier)
                    .state = idPuntoEmision;
                // Guardar el punto de emisión seleccionado
                ref
                    .read(usuarioFormProvider(usuario).notifier)
                    .onPuntoEmisionChanged(idPuntoEmision ?? '');
              },
              decoration: const InputDecoration(labelText: 'Punto de Emisión'),
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) =>
              const Text('Error al cargar puntos de emisión'),
        ),

        const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: CustomTextFieldFloating(
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  isTopField: true,
                  isBottomField: true,
                  label: 'Tu Nombre',
                  initialValue: usuarioForm.nombre.value,
                  onChanged: (value) => ref
                      .read(usuarioFormProvider(usuario).notifier)
                      .onNombreChanged(value),
                  // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
                  errorMessage: usuarioForm.nombre.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Expanded(
                child: CustomTextFieldFloating(
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  isTopField: true,
                  isBottomField: true,
                  label: 'Tu Apellido',
                  initialValue: usuarioForm.apellido.value,
                  onChanged: (value) => ref
                      .read(usuarioFormProvider(usuario).notifier)
                      .onApellidoChanged(value),
                  // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
                  errorMessage: usuarioForm.apellido.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 15,
          ),

          CustomTextFieldFloating(
            isTopField: true,
            isBottomField: true,
            textCapitalization: TextCapitalization.none,
            keyboardType: TextInputType.emailAddress,
            label: 'Tu Email',
            initialValue: usuarioForm.correo.value,
            onChanged: (value) => ref
                .read(usuarioFormProvider(usuario).notifier)
                .onCorreoChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: usuarioForm.correo.errorMessage,
            showError: usuarioForm.showErrors,
          ),
          const SizedBox(
            height: 15,
          ),
          CustomTextFieldFloating(
            keyboardType: TextInputType.number,
            isTopField: true,
            isBottomField: true,
            hint: 'Cédula o Ruc',
            label: 'Tu Identificación',
            initialValue: usuarioForm.identificacion.value,
            onChanged: (value) => ref
                .read(usuarioFormProvider(usuario).notifier)
                .onIdenticacionCliente(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: usuarioForm.identificacion.errorMessage,
            showError: usuarioForm.showErrors,
          ),
          const SizedBox(
            height: 15,
          ),
          CustomTextFieldFloating(
            keyboardType: TextInputType.phone,
            isTopField: true,
            isBottomField: true,
            label: 'Tu Celular',
            initialValue: usuarioForm.celular.value,
            onChanged: (value) => ref
                .read(usuarioFormProvider(usuario).notifier)
                .onCelularChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: usuarioForm.celular.errorMessage,
            showError: usuarioForm.showErrors,
          ),
        ],
      ),
    );
  }
}
