

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';



final createUpdateIdentificacionProvider = StateNotifierProvider.autoDispose.family<UpdateIdentificacionNotifier, UpdateIdentificacionState, String>(
  (ref, idIdentificacion) {
    final identificacionesUseCase = ref.watch(identificacionesUseCaseProvider);

    return UpdateIdentificacionNotifier(
      identificacionesUseCase: identificacionesUseCase, 
      idIdentificacion: idIdentificacion
    );
  },
);


class UpdateIdentificacionNotifier extends StateNotifier<UpdateIdentificacionState> {
  final IdentificacionesUseCase identificacionesUseCase;
  final String idIdentificacion;

  UpdateIdentificacionNotifier({
    required this.identificacionesUseCase,
    required this.idIdentificacion,
  }) : super(UpdateIdentificacionState(id: idIdentificacion)) {
    loadIdentificacion();
  }

  Identificacion newEmptyIdentificacion() {
    return Identificacion(
      uid: 'new',
      identificacion: '',
      codigo: '',
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadIdentificacion() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          identificacion: newEmptyIdentificacion(),
        );
        return;
      }

      final identificacionStream = identificacionesUseCase.getIdentificacionById(state.id);

      identificacionStream.listen((identificacion) {
        state = state.copyWith(
          isLoading: false,
          identificacion: identificacion,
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


class UpdateIdentificacionState {
  final String id;
  final Identificacion? identificacion;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateIdentificacionState({
    required this.id, 
    this.identificacion, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateIdentificacionState copyWith({
    String? id,
    Identificacion? identificacion,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateIdentificacionState(
      id: id ?? this.id,
      identificacion: identificacion ?? this.identificacion,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
