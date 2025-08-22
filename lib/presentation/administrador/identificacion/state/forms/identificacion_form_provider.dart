import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../data/data.dart';
import '../../../../../domain/domain.dart';
import '../../inputs/identificacion.dart';
import '../../inputs/identificacion_codigo.dart';

final identificacionFormProvider = StateNotifierProvider.autoDispose.family<
    IdentificacionFormNotifier,
    IdentificacionFormState,
    Identificacion>((ref, identificacion) {
  final crearIdentificacionCallback =
      ref.watch(identificacionesUseCaseProvider).createIdentificacion;
  final editIdentificacionCallback =
      ref.watch(identificacionesUseCaseProvider).editIdentificacion;
  return IdentificacionFormNotifier(
      identificacion: identificacion,
      crearIdentificacionCallback: crearIdentificacionCallback,
      editIdentificacionCallback: editIdentificacionCallback);
});

class IdentificacionFormNotifier
    extends StateNotifier<IdentificacionFormState> {
  Future<void> Function(IdentificacionClienteDataModel)
      crearIdentificacionCallback;
  Future<void> Function(IdentificacionClienteDataModel)
      editIdentificacionCallback;

  IdentificacionFormNotifier({
    required this.crearIdentificacionCallback,
    required this.editIdentificacionCallback,
    required Identificacion identificacion,
  }) : super(IdentificacionFormState(
          id: identificacion.uid,
          isFormValid: false,
          identificacion:
              IdentificacionNombre.dirty(identificacion.identificacion),
        ));

  void onNombreChanged(String value) {
    state = state.copyWith(
        identificacion: IdentificacionNombre.dirty(value),
        isFormValid: Formz.validate([
          IdentificacionNombre.dirty(value),
        ]));
  }

  Future<bool> onFormSubmit() async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    final identificacionDataModel = IdentificacionClienteDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      // idIdentificacion: state.id ?? '',
      identificacion: state.identificacion.value,
      codigo: state.codigo.value,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await crearIdentificacionCallback(identificacionDataModel); 
      } else {
        editIdentificacionCallback(identificacionDataModel);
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
      IdentificacionNombre.dirty(state.identificacion.value),
    ]));
  }
}

class IdentificacionFormState {
  final bool isFormValid;
  final String? id;
  final IdentificacionNombre identificacion;
  final IdentificacionCodigo codigo;
  final bool isPosting;
  final String? errorMessage;

  IdentificacionFormState({
    this.isFormValid = false,
    this.id,
    this.identificacion = const IdentificacionNombre.dirty(''),
    this.codigo = const IdentificacionCodigo.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
  });

  IdentificacionFormState copyWith({
    bool? isFormValid,
    String? id,
    IdentificacionNombre? identificacion,
    IdentificacionCodigo? codigo,
    bool? isPosting,
    String? errorMessage,
  }) {
    return IdentificacionFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      identificacion: identificacion ?? this.identificacion,
      codigo: codigo ?? this.codigo,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
