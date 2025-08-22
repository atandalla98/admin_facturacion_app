


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../../exceptions/app_exceptions.dart';



final createUpdateRolProvider = StateNotifierProvider.autoDispose.family<UpdateRolNotifier, UpdateRolState, String>(
  (ref, idRol) {
    final rolesUseCase = ref.watch(rolesUseCaseProvider);

    return UpdateRolNotifier(
      rolesUseCase: rolesUseCase, 
      idRol: idRol
    );
  },
);


class UpdateRolNotifier extends StateNotifier<UpdateRolState> {
  final RolesUseCase rolesUseCase;
  final String idRol;

  UpdateRolNotifier({
    required this.rolesUseCase,
    required this.idRol,
  }) : super(UpdateRolState(id: idRol)) {
    loadRol();
  }

  Rol newEmptyRol() {
    return Rol(
      uid: 'new',
      nombreRol: '',
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadRol() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          rol: newEmptyRol()
        );
        return;
      }

      final rolStream = rolesUseCase.getRolById(state.id);

      rolStream.listen((rol) {
        state = state.copyWith(
          isLoading: false,
          rol: rol,
        );
      }).onError((error) {
        // Manejamos el error con AppException
        state = state.copyWith(
          isLoading: false,
          errorMessage: AppFirebaseException('UNKNOWN_ERROR', error.toString()).toString(),
        );
      });

    } catch (e) {
      // En el bloque catch, lanzar la AppException con un código y mensaje personalizado
      state = state.copyWith(
        isLoading: false,
        errorMessage: AppFirebaseException(e.toString(), 'Error al cargar cliente: $e').toString(),
      );
    }
  }
}


class UpdateRolState {
  final String id;
  final Rol? rol;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateRolState({
    required this.id, 
    this.rol, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateRolState copyWith({
    String? id,
    Rol? rol,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateRolState(
      id: id ?? this.id,
      rol: rol ?? this.rol,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
