import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../data/data.dart';
import '../../../../../domain/domain.dart';

// import '../../../../../data/data.dart';
// import '../../../../../domain/domain.dart';
// import '../../../empresa/inputs/inputs.dart';

// final isReadyForPuntosEmisionProvider = Provider.autoDispose.family<bool, Sucursal>((ref, sucursal) {
//   final sucursalFormState = ref.watch(sucursalFormProvider(sucursal));
//   return sucursalFormState.isReadyForPuntosEmision;
// });

final puntoEmisionFormProviderPos = StateNotifierProvider.autoDispose
    .family<PuntoEmisionFormNotifier, PuntoEmisionFormState, PuntosEmision>(
        (ref, sucursal) {
  final crearSucursalCallback =
      ref.watch(sucursalesUseCaseProvider).createSucursal;
  final editPuntoEmisionCallback =
      ref.watch(sucursalesUseCaseProvider).editPuntoEmision;
  return PuntoEmisionFormNotifier(
      puntoEmision: sucursal,
      crearSucursalCallback: crearSucursalCallback,
      editPuntoEmisionCallback: editPuntoEmisionCallback);
});

class PuntoEmisionFormNotifier extends StateNotifier<PuntoEmisionFormState> {
  Future<void> Function(SucursalDataModel) crearSucursalCallback;
  Future<void> Function(String, SucursalPuntoEmisionDataModel)
      editPuntoEmisionCallback;

  PuntoEmisionFormNotifier({
    required this.crearSucursalCallback,
    required this.editPuntoEmisionCallback,
    required PuntosEmision puntoEmision,
  }) : super(PuntoEmisionFormState(
          id: puntoEmision.uid,
          isFormValid: false,
          codigoAutorizacion: puntoEmision.codigoAutorizacion ?? '',
          nombrePersonal: puntoEmision.nombrePersonal ?? '',
          secuencial: puntoEmision.secuencial ?? '',
          modoApp: puntoEmision.modoApp,
          punto: puntoEmision.numero,
          isEnabledModoApp: puntoEmision.isEnabledModoApp ?? false,
        ));

  void onNombrePersonalChanged(String nombrePersonal) {
    state = state.copyWith(nombrePersonal: nombrePersonal);
  }

  void onCodigoAutorizacionChanged(String codigoAutorizacion) {
    state = state.copyWith(codigoAutorizacion: codigoAutorizacion);
  }

  void onIsEnabledModoAppChanged(bool isEnabledModoApp) {
    state = state.copyWith(isEnabledModoApp: isEnabledModoApp);
  }

  Future<bool> onFormSubmit(String currentUser, String idSucursal) async {
    state = state.copyWith(isPosting: true);

    // Convertimos los datos del formulario en un ClienteDataModel
    final sucursalDataModel = SucursalPuntoEmisionDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      modoApp: state.modoApp,
      numero: state.punto,
      codigoAutorizacion: state.codigoAutorizacion,
      secuencial: state.secuencial,
      nombrePersonal: state.nombrePersonal,
      isEnabledModoApp: state.isEnabledModoApp,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await editPuntoEmisionCallback(idSucursal, sucursalDataModel);
      } else {
        await editPuntoEmisionCallback(idSucursal, sucursalDataModel);
      }

      state = state.copyWith(isPosting: false);

      return true;
    } catch (e) {
      state = state.copyWith(isPosting: false, errorMessage: e.toString());
      return false;
    }
  }
}

class PuntoEmisionFormState {
  final String? id;
  final String modoApp;
  final String punto;
  final String secuencial;

  final String nombrePersonal;
  final String codigoAutorizacion;
  final bool isEnabledModoApp;

  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;

  PuntoEmisionFormState({
    this.isFormValid = false,
    this.id,
    this.modoApp = '',
    this.punto = '',
    this.secuencial = '',
    this.nombrePersonal = '',
    this.codigoAutorizacion = '',
    this.isEnabledModoApp = false,
    this.isPosting = false,
    this.errorMessage = '',
  });

  PuntoEmisionFormState copyWith({
    bool? isFormValid,
    String? id,
    String? modoApp,
    String? punto,
    bool? isPosting,
    String? errorMessage,
    String? secuencial,
    String? nombrePersonal,
    String? codigoAutorizacion,
    bool? isEnabledModoApp,
  }) {
    return PuntoEmisionFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      punto: punto ?? this.punto,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
      modoApp: modoApp ?? this.modoApp,
      secuencial: secuencial ?? this.secuencial,
      nombrePersonal: nombrePersonal ?? this.nombrePersonal,
      codigoAutorizacion: codigoAutorizacion ?? this.codigoAutorizacion,
      isEnabledModoApp: isEnabledModoApp ?? this.isEnabledModoApp,
    );
  }
}
