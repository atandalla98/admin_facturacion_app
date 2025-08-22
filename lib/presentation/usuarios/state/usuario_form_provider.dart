import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../data/data.dart';
import '../../../domain/domain.dart';
import '../../administrador/clientes/inputs/inputs.dart';
import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';

final usuarioFormProvider = StateNotifierProvider.autoDispose
    .family<UsuarioFormNotifier, UsuarioFormState, AppUser>((ref, usuario) {
  final editUsuarioCallback = ref.watch(editProfileUseCaseProvider).editUsuario;
  final createUsuarioCallback = ref.watch(userUseCaseProvider).createUser;
  return UsuarioFormNotifier(
      usuario: usuario,
      editUsuarioCallback: editUsuarioCallback,
      createUsuarioCallback: createUsuarioCallback,
      onEmpresaSelected: (empresaId) {
        ref.read(selectedEmpresaProvider.notifier).state = empresaId;
      });
});

class UsuarioFormNotifier extends StateNotifier<UsuarioFormState> {
  Future<void> Function(UserInfoDataModel) editUsuarioCallback;
  Future<void> Function(UserInfoDataModel) createUsuarioCallback;
  final Function(String) onEmpresaSelected;

  UsuarioFormNotifier({
    required this.onEmpresaSelected,
    required this.editUsuarioCallback,
    required this.createUsuarioCallback,
    required AppUser usuario,
  }) : super(UsuarioFormState(
            id: usuario.uid,
            nombre: Nombre.dirty(usuario.firstName ?? ''),
            apellido: Apellido.dirty(usuario.lastName ?? ''),
            correo: Email.dirty(usuario.email ?? ''),
            identificacion:
                IdentificacionCliente.dirty(usuario.cedulaRuc ?? ''),
            celular: ClienteCelular.dirty(usuario.celular ?? ''),
            idRol: usuario.idRol,
            isFormValid: false,));

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: Nombre.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onApellidoChanged(String value) {
    state = state.copyWith(
        apellido: Apellido.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onCorreoChanged(String value) {
    state = state.copyWith(
        correo: Email.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onIdenticacionCliente(String value) {
    state = state.copyWith(
        identificacion: IdentificacionCliente.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onCelularChanged(String value) {
    state = state.copyWith(
        celular: ClienteCelular.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(value)
        ]));
  }

// void onRolChanged(String rolId) {
//     state = state.copyWith(idRol: rolId,);
//   }
  void onRolChanged(String rolId) {
    state = state.copyWith(
        idRol: rolId,
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  

  void onPuntoEmisionChanged(String idPuntoEmision) {
    state = state.copyWith(
        idPuntoEmision: idPuntoEmision,
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }


  Future<bool> onFormSubmit() async {
    // Activar la visualización de errores
    state = state.copyWith(showErrors: true);

    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    final usuarioDataModel = UserInfoDataModel(
        uid: (state.id == 'new') ? '' : state.id!,
        firstName: state.nombre.value,
        lastName: state.apellido.value,
        cedulaRuc: state.identificacion.value,
        email: state.correo.value,
        celular: state.celular.value,
        idRol: state.idRol,
        bio: '',
        displayName: '',
        isActivated: true);

    try {
      if (state.id == 'new' || state.id == null) {
        await createUsuarioCallback(usuarioDataModel);
      } else {
        editUsuarioCallback(usuarioDataModel);
      }

      if (state.id == 'new') {
        onNombreChanged('');
        onApellidoChanged('');
        onCorreoChanged('');
        onIdenticacionCliente('');
        onCelularChanged('');
      }

    // Actualizar el estado para indicar que terminó de publicar
    state = state.copyWith(isPosting: false);

      return true;
    } catch (e) {
      state = state.copyWith(isPosting: false, errorMessage: e.toString());
      return false;
    }
  }

void _validarForm() {
  state = state.copyWith(
    isFormValid: Formz.validate([
      Nombre.dirty(state.nombre.value),
      Apellido.dirty(state.apellido.value),
      IdentificacionCliente.dirty(state.identificacion.value),
      Email.dirty(state.correo.value),
      ClienteCelular.dirty(state.celular.value),
    ]),
    showErrors: true, // Activa los mensajes de error en la UI
  );
}

}

class UsuarioFormState {
  final String? id;
  final Nombre nombre;
  final Apellido apellido;
  final Email correo;
  final IdentificacionCliente identificacion;
  final ClienteCelular celular;
  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;
  final bool showErrors;

  final String? idRol;
  final String? idPuntoEmision;

  UsuarioFormState({
    this.id,
    this.nombre = const Nombre.dirty(''),
    this.apellido = const Apellido.dirty(''),
    this.correo = const Email.dirty(''),
    this.identificacion = const IdentificacionCliente.dirty(''),
    this.celular = const ClienteCelular.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
    this.isFormValid = false,
    this.showErrors = false,
    this.idRol,
    this.idPuntoEmision,
  });

  UsuarioFormState copyWith({
    String? id,
    Nombre? nombre,
    Apellido? apellido,
    Email? correo,
    String? tipoIdentificacion,
    IdentificacionCliente? identificacion,
    ClienteCelular? celular,
    bool? isPosting,
    String? errorMessage,
    bool? isFormValid,
    bool? showErrors,
    String? idRol,
    String? idPuntoEmision,
  }) {
    return UsuarioFormState(
      id: id ?? this.id,
      isFormValid: isFormValid ?? this.isFormValid,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      correo: correo ?? this.correo,
      identificacion: identificacion ?? this.identificacion,
      celular: celular ?? this.celular,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
      showErrors: showErrors ?? this.showErrors,
      idRol: idRol ?? this.idRol,
      idPuntoEmision: idPuntoEmision ?? this.idPuntoEmision
    );
  }
}
