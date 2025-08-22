import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../data/data.dart';
import '../../../domain/domain.dart';
import '../../administrador/clientes/inputs/inputs.dart';
import '../../administrador/empresa/inputs/numero_contribuyente.dart';
import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../input/usuario_identificacion.dart';

final usuarioCompleteFormProvider = StateNotifierProvider.autoDispose
    .family<UsuarioCompleteFormNotifier, UsuarioCompleteFormState, AppUser>(
        (ref, usuario) {
  final editUsuarioCallback = ref.watch(editProfileUseCaseProvider).editUsuario;
  final createEmpresaCallback =
      ref.watch(empresasUseCaseProvider).createEmpresa;
  return UsuarioCompleteFormNotifier(
      usuario: usuario,
      editUsuarioCallback: editUsuarioCallback,
      createEmpresaCallback: createEmpresaCallback,
      onEmpresaSelected: (empresaId) {
        ref.read(selectedEmpresaProvider.notifier).state = empresaId;
      });
});

class UsuarioCompleteFormNotifier
    extends StateNotifier<UsuarioCompleteFormState> {
  Future<void> Function(UserInfoDataModel) editUsuarioCallback;
  Future<void> Function(EmpresaDataModel) createEmpresaCallback;
  final Function(String) onEmpresaSelected;

  UsuarioCompleteFormNotifier({
    required this.onEmpresaSelected,
    required this.editUsuarioCallback,
    required this.createEmpresaCallback,
    required AppUser usuario,
  }) : super(
        UsuarioCompleteFormState(
          id: usuario.uid,
          nombre: Nombre.dirty(usuario.firstName ?? ''),
          apellido: Apellido.dirty(usuario.lastName ?? ''),
          correo: Email.dirty(usuario.email ?? ''),
          identificacion: UsuarioIdentificacion.dirty(usuario.cedulaRuc ?? ''),
          celular: ClienteCelular.dirty(usuario.celular ?? ''),
          idRol: usuario.idRol,
          isFormValid: false,
          
        )) {
    // Llama a onRolChanged con el rol por defecto
    onRolChanged('Admin');
  }

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: Nombre.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.nombreComercial.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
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
          NombreComercial.dirty(state.nombreComercial.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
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
          NombreComercial.dirty(state.nombreComercial.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onNombreComercialChanged(String value) {
    state = state.copyWith(
        nombreComercial: NombreComercial.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
          NombreComercial.dirty(value),
          Email.dirty(state.correo.value),
          ClienteCelular.dirty(state.celular.value)
        ]));
  }

  void onIdenticacionCliente(String value) {
    state = state.copyWith(
        identificacion: UsuarioIdentificacion.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.nombreComercial.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(value),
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
          NombreComercial.dirty(state.nombreComercial.value),
          NombreComercial.dirty(state.razonSocial.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
          ClienteCelular.dirty(value)
        ]));
  }

  void onRazonChanged(String value) {
    state = state.copyWith(
        razonSocial: NombreComercial.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          UsuarioIdentificacion.dirty(state.identificacion.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(value),
          ClienteCelular.dirty(state.celular.value),
          NombreComercial.dirty(state.nombreComercial.value),
        ]));
  }

  

  void onRolChanged(String rolId) {
    state = state.copyWith(idRol: rolId);
  }

  void onObligadoChanged(bool value) {
    state = state.copyWith(obligado: value);
  }

  void onNumeroContribuyenteChanged(String value) {
    state = state.copyWith(numeroContribuyente: NumeroContribuyente.dirty(value),);
  }

  Future<bool> onFormSubmit() async {
    // Activar la visualización de errores
    state = state.copyWith(showErrors: true);

    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    final celularFormateado = state.celular.standardizedValue; // Obtener formato internacional


    final usuarioDataModel = UserInfoDataModel(
        uid: (state.id == 'new') ? '' : state.id!,
        firstName: state.nombre.value.trim(),
        lastName: state.apellido.value.trim(),
        cedulaRuc: state.identificacion.value.trim(),
        email: state.correo.value.trim(),
        celular: celularFormateado,
        idRol: 'Admin',
        bio: '',
        displayName: '');

    try {
      if (state.id == 'new' || state.id == null) {
        //await crearIdentificacionCallback(identificacionDataModel);
      } else {
        editUsuarioCallback(usuarioDataModel);
        createEmpresaCallback(EmpresaDataModel(
            uid: '',
            userId: state.id ?? '',
            nombreComercial: state.nombreComercial.value.trim(),
            ruc: state.identificacion.value.trim(),
            razonSocial: state.razonSocial.value.trim(),
            direccion: '',
            email: state.correo.value.trim(),
            celular: celularFormateado,
            provincia: '',
            ciudad: '',
            contribuyenteEspecial: state.numeroContribuyente.value.trim(),
            obligadoLlevarContabilidad: state.obligado,
            isEnabled: true,
            timestamp: DateTime.now()));
      }

      if (state.id == 'new') {
        onNombreChanged('');
        onApellidoChanged('');
        onCorreoChanged('');
        onIdenticacionCliente('');
        onNombreComercialChanged('');
        onCelularChanged('');
      }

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
      UsuarioIdentificacion.dirty(state.identificacion.value),
      Email.dirty(state.correo.value),
      NombreComercial.dirty(state.nombreComercial.value),
      ClienteCelular.dirty(state.celular.value),
    ]));
  }
}

class UsuarioCompleteFormState {
  final String? id;
  final Nombre nombre;
  final Apellido apellido;
  final Email correo;
  final UsuarioIdentificacion identificacion;
  final ClienteCelular celular;
  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;
  final bool showErrors;

  final String? idRol;
  final String modoApp;
  final NombreComercial nombreComercial;
  final NombreComercial razonSocial;
  final NumeroContribuyente numeroContribuyente;
  final Direccion direccion;

  final bool obligado;

  UsuarioCompleteFormState({
    this.id,
    this.nombre = const Nombre.dirty(''),
    this.apellido = const Apellido.dirty(''),
    this.correo = const Email.dirty(''),
    this.nombreComercial = const NombreComercial.dirty(''),
    this.identificacion = const UsuarioIdentificacion.dirty(''),
    this.celular = const ClienteCelular.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
    this.isFormValid = false,
    this.showErrors = false,
    this.idRol,
    this.razonSocial = const NombreComercial.dirty(''),
    this.numeroContribuyente = const NumeroContribuyente.dirty(''),
    this.direccion = const Direccion.dirty(''),
    this.modoApp = 'Movil',
    this.obligado = false,
  });

  UsuarioCompleteFormState copyWith({
    String? id,
    Nombre? nombre,
    Apellido? apellido,
    Email? correo,
    NombreComercial? nombreComercial,
    String? tipoIdentificacion,
    UsuarioIdentificacion? identificacion,
    ClienteCelular? celular,
    bool? isPosting,
    String? errorMessage,
    bool? isFormValid,
    bool? showErrors,
    bool? obligado,
    NumeroContribuyente? numeroContribuyente,
    String? idRol,
    NombreComercial? razonSocial,
  }) {
    return UsuarioCompleteFormState(
      id: id ?? this.id,
      isFormValid: isFormValid ?? this.isFormValid,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      correo: correo ?? this.correo,
      nombreComercial: nombreComercial ?? this.nombreComercial,
      identificacion: identificacion ?? this.identificacion,
      celular: celular ?? this.celular,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
      showErrors: showErrors ?? this.showErrors,
      idRol: idRol ?? this.idRol,
      obligado: obligado ?? this.obligado,
      razonSocial: razonSocial ?? this.razonSocial,
      numeroContribuyente: numeroContribuyente ?? this.numeroContribuyente,
    );
  }
}
