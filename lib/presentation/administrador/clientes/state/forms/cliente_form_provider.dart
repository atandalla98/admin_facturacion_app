import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../data/data.dart';
import '../../../../../domain/domain.dart';
import '../../inputs/inputs.dart';

final clienteFormProvider = StateNotifierProvider.autoDispose
    .family<ClienteFormNotifier, ClienteFormState, Cliente>((ref, cliente) {
  final crearClienteCallback = ref.watch(clientesUseCaseProvider).createCliente;
  final editClienteCallback = ref.watch(clientesUseCaseProvider).editCliente;
  return ClienteFormNotifier(
      cliente: cliente,
      crearClienteCallback: crearClienteCallback,
      editClienteCallback: editClienteCallback);
});

class ClienteFormNotifier extends StateNotifier<ClienteFormState> {
  Future<void> Function(ClienteDataModel) crearClienteCallback;
  Future<void> Function(ClienteDataModel) editClienteCallback;

  ClienteFormNotifier({
    required this.crearClienteCallback,
    required this.editClienteCallback,
    required Cliente cliente,
  }) : super(ClienteFormState(
          id: cliente.uid,
          isFormValid: false,
          nombre: Nombre.dirty(cliente.nombre),
          apellido: Apellido.dirty(cliente.apellido),
          correo: Email.dirty(cliente.correo),
          direccion: Direccion.dirty(cliente.direccion),
          tipoIdentificacion:
              (cliente.uid == 'new') ? '' : cliente.tipoIdentificacion,

          identificacion: IdentificacionCliente.dirty(cliente.identificacion),
          celular: ClienteCelular.dirty(cliente.celular),
          //idSucursales: franquiciado.idSucursales
        ));

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: Nombre.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(value),
          Apellido.dirty(state.apellido.value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
        ]));
  }

  void onIdenticacionCliente(String value) {
    state = state.copyWith(
        identificacion: IdentificacionCliente.dirty(value),
        isFormValid: Formz.validate([
          IdentificacionCliente.dirty(value),
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
        ]));
  }

  void onApellidoChanged(String value) {
    state = state.copyWith(
        apellido: Apellido.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
        ]));
  }

  void onCorreoChanged(String value) {
    state = state.copyWith(
        correo: Email.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(value),
          IdentificacionCliente.dirty(state.identificacion.value),
        ]));
  }

  void onDireccionChanged(String value) {
    state = state.copyWith(
        direccion: Direccion.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(value),
          Email.dirty(state.correo.value),          
          IdentificacionCliente.dirty(state.identificacion.value),
        ]));
  }


  void onCelularChanged(String value) {
    state = state.copyWith(
        celular: ClienteCelular.dirty(value),
        isFormValid: Formz.validate([
          Nombre.dirty(state.nombre.value),
          Apellido.dirty(state.apellido.value),
          ClienteCelular.dirty(value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          IdentificacionCliente.dirty(state.identificacion.value),
        ]));
  }

  void onTipoIdentificacionChanged(String tipoIdentificacion) {
    state = state.copyWith(tipoIdentificacion: tipoIdentificacion);
  }

  Future<bool> onFormSubmit(idEmpresa) async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    // Convertimos los datos del formulario en un ClienteDataModel
    final clienteDataModel = ClienteDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      idEmpresa: idEmpresa,
      nombre: state.nombre.value,
      apellido: state.apellido.value,
      nombreComercial: state.nombreComercial.value,
      tipoIdentificacion: state.tipoIdentificacion,
      identificacion: state.identificacion.value,
      celular: state.celular.value,
      direccion: state.direccion.value,
      correo: state.correo.value,
      timestamp: DateTime.now(),
      isEnabled: true,
      isGringo: false,
    );

    try {
      // Lógica para determinar si crear o actualizar
      if (state.id == 'new' || state.id == null) {
        // Crear cliente si el cliente no tiene un ID
        await crearClienteCallback(
            clienteDataModel); // Suponemos que el callback es createCliente
      } else {
        // Actualizar cliente si ya tiene un ID
        editClienteCallback(clienteDataModel);
      }

      if (state.id == 'new') {
        onNombreChanged('');
        onApellidoChanged('');
        onCorreoChanged('');
        onCelularChanged('');
        onDireccionChanged('');
        onIdenticacionCliente('');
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
      IdentificacionCliente.dirty(state.identificacion.value),
      ClienteCelular.dirty(state.celular.value),
      Email.dirty(state.correo.value),
      NombreComercial.dirty(state.nombreComercial.value),
      Direccion.dirty(state.direccion.value),
    ]));
  }
}

class ClienteFormState {
  final String? id;
  final Nombre nombre;
  final Apellido apellido;
  final Email correo;
  final IdentificacionCliente identificacion;
  final ClienteCelular celular;
  final NombreComercial nombreComercial;
  final Direccion direccion;
  final String tipoIdentificacion;

  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;

  ClienteFormState({
    this.isFormValid = false,
    this.id,
    this.nombre = const Nombre.dirty(''),
    this.apellido = const Apellido.dirty(''),
    this.correo = const Email.dirty(''),
    this.identificacion = const IdentificacionCliente.dirty(''),
    this.celular = const ClienteCelular.dirty(''),
    this.nombreComercial = const NombreComercial.dirty(''),
    this.tipoIdentificacion = '',
    this.direccion = const Direccion.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
  });

  ClienteFormState copyWith({
    bool? isFormValid,
    String? id,
    Nombre? nombre,
    Apellido? apellido,
    Email? correo,
    IdentificacionCliente? identificacion,
    String? tipoIdentificacion,
    ClienteCelular? celular,
    NombreComercial? nombreComercial,
    Direccion? direccion,
    bool? isPosting,
    String? errorMessage,
  }) {
    return ClienteFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      correo: correo ?? this.correo,
      nombreComercial: nombreComercial ?? this.nombreComercial,
      tipoIdentificacion: tipoIdentificacion ?? this.tipoIdentificacion,
      identificacion: identificacion ?? this.identificacion,
      direccion: direccion ?? this.direccion,
      celular: celular ?? this.celular,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
