import 'package:admin_facturacion_app/presentation/administrador/clientes/inputs/inputs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../data/models/empresa/empresa.dart';
import '../../../../../domain/entity/empresa.dart';
import '../../../../../domain/usecases/empresas_usecase.dart';
import '../../inputs/inputs.dart';
import '../../inputs/numero_contribuyente.dart';

final empresaFormProvider = StateNotifierProvider.autoDispose
    .family<EmpresaFormNotifier, EmpresaFormState, Empresa>((ref, empresa) {
  final crearEmpresaCallback = ref.watch(empresasUseCaseProvider).createEmpresa;
  final editEmpresaCallback = ref.watch(empresasUseCaseProvider).editEmpresa;
  return EmpresaFormNotifier(
      empresa: empresa,
      crearEmpresaCallback: crearEmpresaCallback,
      editEmpresaCallback: editEmpresaCallback);
});

class EmpresaFormNotifier extends StateNotifier<EmpresaFormState> {
  Future<void> Function(EmpresaDataModel) crearEmpresaCallback;
  Future<void> Function(EmpresaDataModel) editEmpresaCallback;

  EmpresaFormNotifier({
    required this.crearEmpresaCallback,
    required this.editEmpresaCallback,
    required Empresa empresa,
  }) : super(EmpresaFormState(
          id: empresa.uid,
          isFormValid: false,
          correo: Email.dirty(empresa.email),
          direccion: Direccion.dirty(empresa.direccion),
          nombreComercial: NombreComercial.dirty(empresa.nombreComercial),
          identificacion: IdentificacionCliente.dirty(empresa.ruc),
          celular: ClienteCelular.dirty(empresa.celular),
          razonSocial: NombreComercial.dirty(empresa.razonSocial),
          provincia: Provincia.dirty(empresa.provincia),
          ciudad: Ciudad.dirty(empresa.ciudad),
          numeroContribuyente: NumeroContribuyente.dirty(empresa.contribuyenteEspecial ?? '')
          //idSucursales: franquiciado.idSucursales
        ));
  
 void onProvinciaChanged(String value) {
    state = state.copyWith(
      provincia: Provincia.dirty(value),
      ciudad: const Ciudad.dirty(''), // Reiniciar la ciudad cuando cambia la provincia
    );
  }

  void onCiudadChanged(String value) {
    state = state.copyWith(
      ciudad: Ciudad.dirty(value),
    );
  }
  
  void onNombreComercialChanged(String value) {
    state = state.copyWith(
        nombreComercial: NombreComercial.dirty(value),
        isFormValid: Formz.validate([
          NombreComercial.dirty(value),
          ClienteCelular.dirty(state.celular.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.razonSocial.value)
        ]));
  }    

  void onIdenticacionChanged(String value) {
    state = state.copyWith(
        identificacion: IdentificacionCliente.dirty(value),
        isFormValid: Formz.validate([
          NombreComercial.dirty(state.nombreComercial.value),
          IdentificacionCliente.dirty(value),
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.razonSocial.value)
        ]));
  }

  void onCorreoChanged(String value) {
    state = state.copyWith(
        correo: Email.dirty(value),
        isFormValid: Formz.validate([
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(value),
          NombreComercial.dirty(state.nombreComercial.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          NombreComercial.dirty(state.razonSocial.value)
        ]));
  }

  void onDireccionChanged(String value) {
    state = state.copyWith(
        direccion: Direccion.dirty(value),
        isFormValid: Formz.validate([
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.nombreComercial.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          NombreComercial.dirty(state.razonSocial.value)
        ]));
  }


  void onCelularChanged(String value) {
    state = state.copyWith(
        celular: ClienteCelular.dirty(value),
        isFormValid: Formz.validate([
          ClienteCelular.dirty(value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.nombreComercial.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          NombreComercial.dirty(state.razonSocial.value)
        ]));
  }

  void onRazonSocialChanged(String value) {
    state = state.copyWith(
       razonSocial : NombreComercial.dirty(value),
        isFormValid: Formz.validate([
          ClienteCelular.dirty(state.celular.value),
          Direccion.dirty(state.direccion.value),
          Email.dirty(state.correo.value),
          NombreComercial.dirty(state.nombreComercial.value),
          IdentificacionCliente.dirty(state.identificacion.value),
          NombreComercial.dirty(value)
        ]));
  }


  void onObligadoChanged(bool value) {
  state = state.copyWith(obligado: value);
}


  Future<bool> onFormSubmit(String currentUser) async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    // Convertimos los datos del formulario en un ClienteDataModel
    final empresaDataModel = EmpresaDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      userId: currentUser,
      nombreComercial: state.nombreComercial.value,
      email: state.correo.value,
      razonSocial: state.razonSocial.value,
      provincia: state.provincia.value,
      ciudad: state.ciudad.value,
      ruc: state.identificacion.value,
      celular: state.celular.value,      
      direccion: state.direccion.value,
      contribuyenteEspecial: state.numeroContribuyente.value,
      obligadoLlevarContabilidad: state.obligado,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await crearEmpresaCallback(
            empresaDataModel); 
      } else {

        editEmpresaCallback(empresaDataModel);
      }

      if (state.id == 'new') {
        onNombreComercialChanged('');
        onCorreoChanged('');
        onCelularChanged('');
        onDireccionChanged('');
        onIdenticacionChanged('');
        onProvinciaChanged('');
        onCiudadChanged('');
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
      NombreComercial.dirty(state.nombreComercial.value),
      IdentificacionCliente.dirty(state.identificacion.value),
      NombreComercial.dirty(state.razonSocial.value),
      Direccion.dirty(state.direccion.value),
      Email.dirty(state.correo.value),
      ClienteCelular.dirty(state.celular.value),
      Provincia.dirty(state.provincia.value),
      Ciudad.dirty(state.ciudad.value),

    ]));
  }
}

class EmpresaFormState {
  final String? id;
  final NombreComercial nombreComercial;
  final IdentificacionCliente identificacion;
  final NombreComercial razonSocial;
  final Direccion direccion;
  final Email correo;
  final ClienteCelular celular;
  final Provincia provincia;
  final Ciudad ciudad;
  final String modoApp;
  final bool obligado;

  final NumeroContribuyente numeroContribuyente;

  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;

  EmpresaFormState({
    this.isFormValid = false,
    this.id,
    this.nombreComercial = const NombreComercial.dirty(''),
    this.identificacion = const IdentificacionCliente.dirty(''),
    this.razonSocial = const NombreComercial.dirty(''),
    this.direccion = const Direccion.dirty(''),
    this.correo = const Email.dirty(''),
    this.celular = const ClienteCelular.dirty(''),
    this.provincia = const Provincia.dirty(''),
    this.ciudad = const Ciudad.dirty(''),
    this.numeroContribuyente = const NumeroContribuyente.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
    this.modoApp = 'Movil',
    this.obligado = false,
  });

  EmpresaFormState copyWith({
    bool? isFormValid,
    String? id,
    Email? correo,
    IdentificacionCliente? identificacion,
    ClienteCelular? celular,
    NombreComercial? nombreComercial,
    NombreComercial? razonSocial,
    Direccion? direccion,
    Provincia? provincia,
    Ciudad? ciudad,
    NumeroContribuyente? numeroContribuyente,
    bool? isPosting,
    String? errorMessage,
    String? modoApp,
    bool? obligado,
  }) {
    return EmpresaFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      correo: correo ?? this.correo,
      nombreComercial: nombreComercial ?? this.nombreComercial,
      razonSocial: razonSocial ?? this.razonSocial,
      identificacion: identificacion ?? this.identificacion,
      direccion: direccion ?? this.direccion,
      celular: celular ?? this.celular,
      provincia: provincia ?? this.provincia,
      ciudad: ciudad ?? this.ciudad,
      numeroContribuyente: numeroContribuyente ?? this.numeroContribuyente,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
      modoApp: modoApp ?? this.modoApp,
      obligado: obligado ?? this.obligado,
    );
  }
}
