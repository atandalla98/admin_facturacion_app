import 'package:admin_facturacion_app/presentation/roles/inputs/rol_nombre.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../data/data.dart';
import '../../../../data/models/user/user_rol.dart';
import '../../../../domain/domain.dart';

final rolFormProvider = StateNotifierProvider.autoDispose
    .family<RolFormNotifier, RolFormState, Rol>(
        (ref, rol) {
  final crearRolCallback =
      ref.watch(rolesUseCaseProvider).createRol;
  final editRolCallback =
      ref.watch(rolesUseCaseProvider).editRol;
  return RolFormNotifier(
      rol: rol,
      crearRolCallback: crearRolCallback,
      editRolCallback: editRolCallback);
});

class RolFormNotifier extends StateNotifier<RolFormState> {
  Future<void> Function(RolDataModel)
      crearRolCallback;
  Future<void> Function(RolDataModel)
      editRolCallback;

  RolFormNotifier({
    required this.crearRolCallback,
    required this.editRolCallback,
    required Rol rol,
  }) : super(RolFormState(
          id: rol.uid,
        ));

  void onNombreChanged(String value) {
    state = state.copyWith(
        rol: RolNombre.dirty(value),
        isFormValid: Formz.validate([
          RolNombre.dirty(value),
        ]));
  }

  Future<bool> onFormSubmit() async {
    _validarForm();

    if (!state.isFormValid) return false;

    state = state.copyWith(isPosting: true);

    final rolDataModel = RolDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      nombreRol: state.rol.value,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      if (state.id == 'new' || state.id == null) {
        await crearRolCallback(rolDataModel);
      } else {
        editRolCallback(rolDataModel);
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
      RolNombre.dirty(state.rol.value),
    ]));
  }
}

class RolFormState {
  final bool isFormValid;
  final String? id;
  final RolNombre rol;
  final bool isPosting;
  final String? errorMessage;

  RolFormState({
    this.isFormValid = false,
    this.id,
    this.rol = const RolNombre.dirty(''),
    this.isPosting = false,
    this.errorMessage = '',
  });

  RolFormState copyWith({
    bool? isFormValid,
    String? id,
    RolNombre? rol,
    bool? isPosting,
    String? errorMessage,
  }) {
    return RolFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      rol: rol ?? this.rol,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
