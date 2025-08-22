import 'package:admin_facturacion_app/domain/entity/sri_impuesto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../../data/models/producto/sri_impuesto.dart';
import '../../../../../../domain/usecases/sri_impuesto_usecase.dart';
import '../../../inputs/inputs.dart';
import '../../../inputs/sri_codigo.dart';

final sriImpuestoFormProvider = StateNotifierProvider.autoDispose
    .family<SRIImpuestoFormNotifier, SRIImpuestoFormState, SRIImpuesto>(
        (ref, sriImpuesto) {
  final crearSriImpuestoCallback =
      ref.watch(sriImpuestosUseCaseProvider).createSRIImpuesto;
  final editSriImpuestoCallback =
      ref.watch(sriImpuestosUseCaseProvider).editSRIImpuesto;
  return SRIImpuestoFormNotifier(
      sriImpuesto: sriImpuesto,
      crearSriImpuestoCallback: crearSriImpuestoCallback,
      editSriImpuestoCallback: editSriImpuestoCallback);
});

class SRIImpuestoFormNotifier extends StateNotifier<SRIImpuestoFormState> {
  Future<void> Function(SRIImpuestoDataModel) crearSriImpuestoCallback;
  Future<void> Function(SRIImpuestoDataModel) editSriImpuestoCallback;

  SRIImpuestoFormNotifier({
    required this.crearSriImpuestoCallback,
    required this.editSriImpuestoCallback,
    required SRIImpuesto sriImpuesto,
  }) : super(SRIImpuestoFormState(
          id: sriImpuesto.uid,
          nombre: ProductoNombre.dirty(sriImpuesto.nombre),
          isFormValid: false,
        ));

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: ProductoNombre.dirty(value),
        isFormValid: Formz.validate([
          ProductoNombre.dirty(value),
        ]));
  }

  Future<bool> onFormSubmit() async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    final sriImpuestoDataModel = SRIImpuestoDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      nombre: state.nombre.value,
      codigo: state.codigo.value,
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await crearSriImpuestoCallback(sriImpuestoDataModel);
      } else {
        editSriImpuestoCallback(sriImpuestoDataModel);
      }

      if (state.id == 'new') {
        onNombreChanged('');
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
      ProductoNombre.dirty(state.nombre.value),
    ]));
  }
}

class SRIImpuestoFormState {
  final bool isFormValid;
  final String? id;
  final ProductoNombre nombre;
  final SRICodigo codigo;
  final bool isPosting;
  final String? errorMessage;

  SRIImpuestoFormState({
    this.isFormValid = false,
    this.id,
    this.nombre = const ProductoNombre.dirty(''),
    this.codigo = const SRICodigo.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
  });

  SRIImpuestoFormState copyWith({
    bool? isFormValid,
    String? id,
    ProductoNombre? nombre,
    SRICodigo? codigo,
    bool? isPosting,
    String? errorMessage,
  }) {
    return SRIImpuestoFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      codigo: codigo ?? this.codigo,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
