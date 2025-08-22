// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:formz/formz.dart';

// import '../../../../../data/data.dart';
// import '../../../../../domain/domain.dart';
// import '../../../clientes/inputs/inputs.dart';


// final clienteSelectorFormProvider = StateNotifierProvider.autoDispose<
//     ClienteSelectorFormNotifier, ClienteSelectorState>((ref) {
//   final crearClienteCallback = ref.watch(clientesUseCaseProvider).createCliente;

//   return ClienteSelectorFormNotifier(
//     crearClienteCallback: crearClienteCallback,
//   );
// });

// class ClienteSelectorFormNotifier extends StateNotifier<ClienteSelectorState> {
//   Future<void> Function(ClienteDataModel) crearClienteCallback;

//   ClienteSelectorFormNotifier({
//     required this.crearClienteCallback,
//   }) : super(ClienteSelectorState());

//   void onNombreChanged(String value) {
//     state = state.copyWith(
//         nombre: Nombre.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(value),
//           Apellido.dirty(state.apellido.value),
//           IdentificacionCliente.dirty(state.identificacion.value),
//           ClienteCelular.dirty(state.celular.value),
//           Direccion.dirty(state.direccion.value),
//           Email.dirty(state.correo.value),
//         ]));
//   }

//   void onApellidoChanged(String value) {
//     state = state.copyWith(
//         apellido: Apellido.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(state.nombre.value),
//           Apellido.dirty(value),
//           IdentificacionCliente.dirty(state.identificacion.value),
//           ClienteCelular.dirty(state.celular.value),
//           Direccion.dirty(state.direccion.value),
//           Email.dirty(state.correo.value),
//         ]));
//   }

//   void onIdentificacionChanged(String value) {
//     state = state.copyWith(
//         identificacion: IdentificacionCliente.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(state.nombre.value),
//           Apellido.dirty(state.apellido.value),
//           IdentificacionCliente.dirty(value),
//           ClienteCelular.dirty(state.celular.value),
//           Direccion.dirty(state.direccion.value),
//           Email.dirty(state.correo.value),
//         ]));
//   }

//   void onCelularChanged(String value) {
//     state = state.copyWith(
//         celular: ClienteCelular.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(state.nombre.value),
//           Apellido.dirty(state.apellido.value),
//           IdentificacionCliente.dirty(state.identificacion.value),
//           ClienteCelular.dirty(value),
//           Direccion.dirty(state.direccion.value),
//           Email.dirty(state.correo.value),
//         ]));
//   }

//   void onDireccionChanged(String value) {
//     state = state.copyWith(
//         direccion: Direccion.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(state.nombre.value),
//           Apellido.dirty(state.apellido.value),
//           IdentificacionCliente.dirty(state.identificacion.value),
//           ClienteCelular.dirty(state.celular.value),
//           Direccion.dirty(value),
//           Email.dirty(state.correo.value),
//         ]));
//   }

//   void onCorreoChanged(String value) {
//     state = state.copyWith(
//         correo: Email.dirty(value),
//         isFormValid: Formz.validate([
//           Nombre.dirty(state.nombre.value),
//           Apellido.dirty(state.apellido.value),
//           IdentificacionCliente.dirty(state.identificacion.value),
//           ClienteCelular.dirty(state.celular.value),
//           Direccion.dirty(state.direccion.value),
//           Email.dirty(value),
//         ]));
//   }

//   Future<Cliente?> onFormSubmit() async {
//     _validarForm();

//     if (!state.isFormValid) return null;

//     state = state.copyWith(isPosting: true);

//     final clienteDataModel = ClienteDataModel(
//       uid: '',
//       nombre: state.nombre.value,
//       apellido: state.apellido.value,
//       tipoIdentificacion: 'CEDULA',
//       identificacion: state.identificacion.value,
//       celular: state.celular.value,
//       nombreComercial: 'Desconocido',
//       direccion: state.direccion.value,
//       correo: state.correo.value,
//       timestamp: DateTime.now(),
//       isEnabled: true,
//       isGringo: false,
//     );

//     try {
//       if (state.id == '' || state.id == null) {
//         // Crear cliente si el cliente no tiene un ID
//         await crearClienteCallback(clienteDataModel);
//         return Cliente.fromDataModel(clienteDataModel);
//       }

//       return null;
//     } catch (e) {
//       state = state.copyWith(isPosting: false, errorMessage: e.toString());
//       return null;
//     }
//   }

//   void _validarForm() {
//     state = state.copyWith(
//         isFormValid: Formz.validate([
//       Nombre.dirty(state.nombre.value),
//       Apellido.dirty(state.apellido.value),
//       IdentificacionCliente.dirty(state.identificacion.value),
//       ClienteCelular.dirty(state.celular.value),
//       Email.dirty(state.correo.value),
//       Direccion.dirty(state.direccion.value),
//     ]));
//   }
// }

// class ClienteSelectorState {
//   final String? id;
//   final Nombre nombre;
//   final Apellido apellido;
//   final Email correo;
//   final IdentificacionCliente identificacion;
//   final ClienteCelular celular;
//   final Direccion direccion;

//   final bool isFormValid;
//   final bool isPosting;
//   final String? errorMessage;

//   ClienteSelectorState({
//     this.isFormValid = false,
//     this.id,
//     this.nombre = const Nombre.dirty(''),
//     this.apellido = const Apellido.dirty(''),
//     this.correo = const Email.dirty(''),
//     this.identificacion = const IdentificacionCliente.dirty(''),
//     this.celular = const ClienteCelular.dirty(''),
//     this.direccion = const Direccion.dirty(''),
//     this.isPosting = false,
//     this.errorMessage = '',
//   });

//   ClienteSelectorState copyWith({
//     bool? isFormValid,
//     String? id,
//     Nombre? nombre,
//     Apellido? apellido,
//     Email? correo,
//     IdentificacionCliente? identificacion,
//     ClienteCelular? celular,
//     Direccion? direccion,
//     bool? isPosting,
//     String? errorMessage,
//   }) {
//     return ClienteSelectorState(
//       isFormValid: isFormValid ?? this.isFormValid,
//       id: id ?? this.id,
//       nombre: nombre ?? this.nombre,
//       apellido: apellido ?? this.apellido,
//       correo: correo ?? this.correo,
//       identificacion: identificacion ?? this.identificacion,
//       direccion: direccion ?? this.direccion,
//       celular: celular ?? this.celular,
//       isPosting: isPosting ?? this.isPosting,
//       errorMessage: errorMessage ?? this.errorMessage,
//     );
//   }
// }
