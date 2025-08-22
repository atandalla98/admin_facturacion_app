
import 'package:admin_facturacion_app/presentation/administrador/clientes/inputs/inputs.dart';
import 'package:admin_facturacion_app/presentation/administrador/sucursal/inputs/sucursal_formz.dart';
import 'package:admin_facturacion_app/presentation/administrador/sucursal/inputs/sucursal_number_formz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../data/data.dart';
import '../../../../../domain/domain.dart';
import '../../../empresa/inputs/inputs.dart';
import '../../inputs/sucursal_celular.dart';
import '../../inputs/sucursal_establecimiento.dart';


final isReadyForPuntosEmisionProvider = Provider.autoDispose.family<bool, Sucursal>((ref, sucursal) {
  final sucursalFormState = ref.watch(sucursalFormProvider(sucursal));
  return sucursalFormState.isReadyForPuntosEmision;
});


final sucursalFormProvider = StateNotifierProvider.autoDispose
    .family<SucursalFormNotifier, SucursalFormState, Sucursal>((ref, sucursal) {
  final crearSucursalCallback =
      ref.watch(sucursalesUseCaseProvider).createSucursal;
  final editSucursalCallback =
      ref.watch(sucursalesUseCaseProvider).editSucursal;
  return SucursalFormNotifier(
      sucursal: sucursal,
      crearSucursalCallback: crearSucursalCallback,
      editSucursalCallback: editSucursalCallback);
});

class SucursalFormNotifier extends StateNotifier<SucursalFormState> {
  Future<void> Function(SucursalDataModel) crearSucursalCallback;
  Future<void> Function(SucursalDataModel) editSucursalCallback;

  SucursalFormNotifier({
    required this.crearSucursalCallback,
    required this.editSucursalCallback,
    required Sucursal sucursal,
  }) : super(SucursalFormState(
            id: sucursal.uid,
            isFormValid: false,
            idEmpresa: sucursal.idEmpresa,
            direccion: SucursalFormz.dirty(sucursal.direccion),
            nombre: SucursalFormz.dirty(sucursal.nombre),
            establecimiento: SucursalEstablecimiento.dirty(sucursal.establecimiento),
            celular: SucursalCelular.dirty(sucursal.celular),
            provincia: Provincia.dirty(sucursal.provincia),
            ciudad: Ciudad.dirty(sucursal.ciudad),
                puntosEmision: sucursal.puntosEmision.isEmpty
              ? [
                  SucursalPuntoEmisionDataModel(
                    uid: '',
                    modoApp: 'Movil',
                    numero: '001',
                    secuencial: '1',
                    isEnabled: true,
                    timestamp: DateTime.now(),
                  ),
                ]
              : sucursal.puntosEmision,
        ));

void editarPuntoEmision(SucursalPuntoEmisionDataModel puntoEditado) {
  state = state.copyWith(
    puntosEmision: state.puntosEmision.map((punto) {
      return punto.uid == puntoEditado.uid ? puntoEditado : punto;
    }).toList(),
  );
}


  void onEmpresaChanged(String value) {
    state = state.copyWith(
      idEmpresa: value,
    );
  }
 // Método para agregar un punto de emisión
  void agregarPuntoEmision(SucursalPuntoEmisionDataModel puntoEmision) {
    // Actualizamos el estado con la lista de puntos de emisión actualizada
    state = state.copyWith(
      puntosEmision: List.from(state.puntosEmision)..add(puntoEmision),
    );
  }

  // Método para eliminar un punto de emisión
  void eliminarPuntoEmision(SucursalPuntoEmisionDataModel puntoEmision) {
    state = state.copyWith(
      puntosEmision: state.puntosEmision
          .where((punto) => punto.uid != puntoEmision.uid)
          .toList(),
    );
  }

  void onProvinciaChanged(String value) {
    state = state.copyWith(
      provincia: Provincia.dirty(value),
      ciudad: const Ciudad.dirty(
          ''), // Reiniciar la ciudad cuando cambia la provincia
    );
  }

  void onCiudadChanged(String value) {
    state = state.copyWith(
      ciudad: Ciudad.dirty(value),
    );
  }

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: SucursalFormz.dirty(value),
        isFormValid: Formz.validate([
          SucursalFormz.dirty(value),
          SucursalEstablecimiento.dirty(state.establecimiento.value),
          SucursalFormz.dirty(state.direccion.value),
          SucursalCelular.dirty(state.celular.value),
        ]));
  }

  void onEstablecimientoChanged(String value) {
    state = state.copyWith(
        establecimiento: SucursalEstablecimiento.dirty(value),
        isFormValid: Formz.validate([
          SucursalFormz.dirty(state.nombre.value),
          SucursalNumberFormz.dirty(value),
          SucursalFormz.dirty(state.direccion.value),
          SucursalCelular.dirty(state.celular.value),
        ]));
  }

  void onDireccionChanged(String value) {
    state = state.copyWith(
        direccion: SucursalFormz.dirty(value),
        isFormValid: Formz.validate([
          SucursalFormz.dirty(state.nombre.value),
          SucursalEstablecimiento.dirty(state.establecimiento.value),
          SucursalFormz.dirty(value),
          SucursalCelular.dirty(state.celular.value),
        ]));
  }

  void onCelularChanged(String value) {
    state = state.copyWith(
        celular: SucursalCelular.dirty(value),
        isFormValid: Formz.validate([
          SucursalFormz.dirty(state.nombre.value),
          SucursalEstablecimiento.dirty(state.establecimiento.value),
          SucursalFormz.dirty(state.direccion.value),
          SucursalCelular.dirty(value),
        ]));
  }

    void onModoAppChanged(String newModo) {
  state = state.copyWith(modoApp: newModo);
}


  Future<bool> onFormSubmit(String currentUser) async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    // Convertimos los datos del formulario en un ClienteDataModel
    final sucursalDataModel = SucursalDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      idEmpresa: state.idEmpresa,
      establecimiento: state.establecimiento.value,
      nombre: state.nombre.value,
      puntosEmision: state.puntosEmision,
      provincia: state.provincia.value,
      ciudad: state.ciudad.value,
      celular: state.celular.value,
      direccion: state.direccion.value,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await crearSucursalCallback(sucursalDataModel);
      } else {
        editSucursalCallback(sucursalDataModel);
      }

      if (state.id == 'new') {
        onNombreChanged('');
        onEstablecimientoChanged('');
        onCelularChanged('');
        onDireccionChanged('');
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
      SucursalFormz.dirty(state.nombre.value),
      SucursalEstablecimiento.dirty(state.establecimiento.value),
      Direccion.dirty(state.direccion.value),
      ClienteCelular.dirty(state.celular.value),
      Provincia.dirty(state.provincia.value),
      Ciudad.dirty(state.ciudad.value),
    ]));
  }
}

class SucursalFormState {
  final String? id;
  final String idEmpresa;
  final SucursalFormz nombre;
  final SucursalEstablecimiento establecimiento;
  final List<SucursalPuntoEmisionDataModel> puntosEmision;

  final SucursalFormz direccion;
  final SucursalCelular celular;
  final Provincia provincia;
  final Ciudad ciudad;
  final String modoApp;

  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;

  SucursalFormState({
    this.isFormValid = false,
    this.id,
    this.idEmpresa = '',
    this.nombre = const SucursalFormz.dirty(''),
    this.establecimiento = const SucursalEstablecimiento.dirty(''),
    this.puntosEmision = const [],
    this.direccion = const SucursalFormz.dirty(''),
    this.celular = const SucursalCelular.dirty(''),
    this.provincia = const Provincia.dirty(''),
    this.ciudad = const Ciudad.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
    this.modoApp = 'Movil'
  });

  SucursalFormState copyWith({
    bool? isFormValid,
    String? id,
    String? idEmpresa,
    SucursalFormz? nombre,
    SucursalEstablecimiento? establecimiento,
    List<SucursalPuntoEmisionDataModel>? puntosEmision,
    SucursalCelular? celular,
    SucursalFormz? direccion,
    Provincia? provincia,
    Ciudad? ciudad,
    bool? isPosting,
    String? errorMessage,
    String? modoApp,
  }) {
    return SucursalFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      idEmpresa: idEmpresa ?? this.idEmpresa,
      nombre: nombre ?? this.nombre,
      establecimiento: establecimiento ?? this.establecimiento,
      puntosEmision: puntosEmision ?? this.puntosEmision,
      direccion: direccion ?? this.direccion,
      celular: celular ?? this.celular,
      provincia: provincia ?? this.provincia,
      ciudad: ciudad ?? this.ciudad,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
      modoApp: modoApp ?? this.modoApp,
    );
  }

  bool get isReadyForPuntosEmision {
    return idEmpresa.isNotEmpty &&
        celular.value.isNotEmpty &&
        provincia.value.isNotEmpty &&
        ciudad.value.isNotEmpty &&
        nombre.value.isNotEmpty &&
        establecimiento.value.isNotEmpty &&
        direccion.value.isNotEmpty;
  }
}
