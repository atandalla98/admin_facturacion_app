import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/core.dart';
import '../../../domain/domain.dart';
import '../../administrador/profile/state/profile_state.dart';
import '../../administrador/profile/widgets/profile_image_complete.dart';
import '../../facturacion/entity/consumidor_final.dart';
import '../../roles/state/rol_state.dart';
import '../../shared/custom_text_field_floating.dart';
import '../../shared/shared.dart';
import '../state/update_usuario_state.dart';
import '../state/usuario_complete_form_provider.dart';

class CompleteProfilePage extends ConsumerWidget {
  final String idUsuario;
  final AppUser currentUser;
  const CompleteProfilePage(
      {super.key, required this.idUsuario, required this.currentUser});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idUsuario == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Usuario' : 'Editar Usuario';

    final usuarioState = ref.watch(createUpdateUsuarioProvider(idUsuario));

    final isPosting = usuarioState.usuario != null
        ? ref.watch(usuarioCompleteFormProvider(usuarioState.usuario!)
            .select((state) => state.isPosting))
        : false;

    if (usuarioState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<UsuarioCompleteFormState>(
        usuarioCompleteFormProvider(usuarioState.usuario!), (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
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
                        onPressed: () async {
                          // Activar la validación en el notifier
                          await ref
                              .read(usuarioCompleteFormProvider(
                                      usuarioState.usuario!)
                                  .notifier)
                              .onFormSubmit()
                              .then((success) {
                            if (!success) {
                              // ignore: use_build_context_synchronously
                              showErrorMessage(context,
                                  'Por favor, completa los campos correctamente para continuar');
                              return;
                            }
                            final consumidorFinalModel =
                                consumidorFinalDataModel;

                            ref
                                .read(clientesUseCaseProvider)
                                .createCliente(consumidorFinalModel);
                            ref.read(profileCompletionProvider.notifier).state =
                                true;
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
                                  .onPrimary, // Color del borde
                              width: 2.0, // Grosor del borde
                            ),
                          ),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .onPrimary, // Color de fondo
                          elevation: 4.0, // Sombra del botón
                        ),
                        child: Text(
                          'Guardar',
                          style: context.typography.headlineMedium?.copyWith(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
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
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Cuéntanos sobre ti y tu negocio',
                style: context.typography.headlineLarge?.copyWith(fontSize: 20),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Vamos a personalizar tu experiencia en FactuAPP con esta información.',
                style: context.typography.bodyMedium?.copyWith(fontSize: 14),
              ),
            ],
          ),
        ),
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
    final usuarioForm = ref.watch(usuarioCompleteFormProvider(usuario));
    final notifier = ref.read(usuarioCompleteFormProvider(usuario).notifier);
    ref.watch(rolesStateProvider);

    // Verificar si email o celular están disponibles en el objeto AppUser
    final bool isEmailLocked = (usuario.email ?? '').isNotEmpty;
    final bool isCellphoneLocked = !isEmailLocked && (usuario.celular ?? '').isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextFieldFloating(
            isTopField: true,
            isBottomField: true,
            textCapitalization: TextCapitalization.none,
            keyboardType: TextInputType.emailAddress,
            label: 'Tu Email',
            initialValue: usuarioForm.correo.value,
            onChanged: (value) => ref
                .read(usuarioCompleteFormProvider(usuario).notifier)
                .onCorreoChanged(value),
            errorMessage: usuarioForm.correo.errorMessage,
            showError: usuarioForm.showErrors,
            enabled: !isEmailLocked, // Deshabilitar para campo de email
          ),
          const SizedBox(
            height: 15,
          ),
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
                  label: '* Tu Nombre',
                  initialValue: usuarioForm.nombre.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onNombreChanged(value),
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
                  label: '* Tu Apellido',
                  initialValue: usuarioForm.apellido.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onApellidoChanged(value),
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
            keyboardType: TextInputType.phone,
            isTopField: true,
            isBottomField: true,
            label: '* Tu Número de Celular',
            initialValue: usuarioForm.celular.value,
            onChanged: (value) => ref
                .read(usuarioCompleteFormProvider(usuario).notifier)
                .onCelularChanged(value),
            errorMessage: usuarioForm.celular.errorMessage,
            showError: usuarioForm.showErrors,
            enabled: !isCellphoneLocked,
          ),
          const SizedBox(
            height: 15,
          ),
          Container(
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Mi negocio ',
                        style: GoogleFonts.montserrat(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        )),
                    Icon(Icons.business_rounded)
                  ],
                ),
                Center(
                  child: Container(
                    height: mediaQuery.height * 0.16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ProfileImageCompleteUpdater(
                          imageUrl: usuario.avatar,
                          userId: usuario.uid,
                          type: ImageType.avatar,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                CustomTextFieldFloating(
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  isTopField: true,
                  isBottomField: true,
                  label: '* Tu Nombre Comercial (Empresa)',
                  initialValue: usuarioForm.nombreComercial.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onNombreComercialChanged(value),
                  errorMessage: usuarioForm.nombreComercial.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
                SizedBox(
                  height: 15,
                ),
                CustomTextFieldFloating(
                  keyboardType: TextInputType.number,
                  isTopField: true,
                  isBottomField: true,
                  label: '* Ruc (Empresa)',
                  initialValue: usuarioForm.identificacion.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onIdenticacionCliente(value),
                  errorMessage: usuarioForm.identificacion.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
                const SizedBox(
                  height: 15,
                ),
                CustomTextFieldFloating(
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  isTopField: true,
                  isBottomField: true,
                  label: '* Razón Social (Empresa)',
                  initialValue: usuarioForm.razonSocial.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onRazonChanged(value),
                  errorMessage: usuarioForm.razonSocial.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
                const SizedBox(
                  height: 15,
                ),
                CustomTextFieldFloating(
                  keyboardType: TextInputType.number,
                  textCapitalization: TextCapitalization.words,
                  isTopField: true,
                  isBottomField: true,
                  label: 'Numero Contribuyente (Opcional)',
                  initialValue: usuarioForm.numeroContribuyente.value,
                  onChanged: (value) => ref
                      .read(usuarioCompleteFormProvider(usuario).notifier)
                      .onNumeroContribuyenteChanged(value),
                  errorMessage: usuarioForm.numeroContribuyente.errorMessage,
                  showError: usuarioForm.showErrors,
                ),
                const SizedBox(height: 15),
                  _buildModernRadioGroup(
                    context: context,
                    usuarioForm: usuarioForm,
                    notifier: notifier,
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

Widget _buildModernRadioGroup({
  required BuildContext context,
    required usuarioForm,
    required notifier,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '¿Está obligado a llevar contabilidad?',
          style: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildModernRadioTile(
              title: 'No',
              value: false,
              groupValue: usuarioForm.obligado,
              onChanged: (value) => notifier.onObligadoChanged(value!),
            ),
            _buildModernRadioTile(
              title: 'Sí',
              value: true,
              groupValue: usuarioForm.obligado,
              onChanged: (value) => notifier.onObligadoChanged(value!),
            ),
          ],
        ),
      ],
    );
  }

Widget _buildModernRadioTile({
    required String title,
    required bool value,
    required bool groupValue,
    required Function(bool?) onChanged,
  }) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal.withOpacity(0.1) : Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey[800]!,
            width: 2,
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? Colors.teal : Colors.grey,
            ),
            SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.teal : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
