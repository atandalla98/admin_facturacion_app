
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../../exceptions/app_exceptions.dart';

final createUpdateUsuarioProvider = StateNotifierProvider.autoDispose.family<UpdateUsuarioNotifier, UpdateUsuarioState, String>(
  (ref, idUsuario) {
    final usuariosUseCase = ref.watch(userUseCaseProvider);

    return UpdateUsuarioNotifier(
      usuariosUseCase: usuariosUseCase, 
      idUsuario: idUsuario
    );
  },
);


class UpdateUsuarioNotifier extends StateNotifier<UpdateUsuarioState> {
  final UserUseCase usuariosUseCase;
  final String idUsuario;

  UpdateUsuarioNotifier({
    required this.usuariosUseCase,
    required this.idUsuario,
  }) : super(UpdateUsuarioState(id: idUsuario)) {
    loadUsuario();
  }

  AppUser newEmptyUsuario() {
    return AppUser(
      uid: 'new',
      email: '',
      cedulaRuc: '',
      celular: '',
      firstName: '',
      lastName: '',
      idRol: '',
      
    );
  }

  Future<void> loadUsuario() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          usuario: newEmptyUsuario(),
        );
        return;
      }

      final usuarioStream = usuariosUseCase.getUserInfo(state.id);

      usuarioStream.listen((usuario) {
        state = state.copyWith(
          isLoading: false,
          usuario: usuario,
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


class UpdateUsuarioState {
  final String id;
  final AppUser? usuario;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateUsuarioState({
    required this.id, 
    this.usuario, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateUsuarioState copyWith({
    String? id,
    AppUser? usuario,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateUsuarioState(
      id: id ?? this.id,
      usuario: usuario ?? this.usuario,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
