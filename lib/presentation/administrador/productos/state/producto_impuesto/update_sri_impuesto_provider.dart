
import 'package:admin_facturacion_app/domain/entity/sri_impuesto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../domain/usecases/sri_impuesto_usecase.dart';
import '../../../../../exceptions/app_exceptions.dart';

final createUpdateSRIImpuestoProvider = StateNotifierProvider.autoDispose.family<UpdateSRIImpuestoNotifier, UpdateSRIImpuestoState, String>(
  (ref, idSRIImpuesto) {
    final sriImpuestosUseCase = ref.watch(sriImpuestosUseCaseProvider);

    return UpdateSRIImpuestoNotifier(
      sriImpuestosUseCase: sriImpuestosUseCase, 
      idSRIImpuesto: idSRIImpuesto
    );
  },
);


class UpdateSRIImpuestoNotifier extends StateNotifier<UpdateSRIImpuestoState> {
  final SRIImpuestoUseCase sriImpuestosUseCase;
  final String idSRIImpuesto;

  UpdateSRIImpuestoNotifier({
    required this.sriImpuestosUseCase,
    required this.idSRIImpuesto,
  }) : super(UpdateSRIImpuestoState(id: idSRIImpuesto)) {
    loadSRIImpuesto();
  }

  SRIImpuesto newEmptySRIImpuesto() {
    return SRIImpuesto(
      uid: 'new',
      nombre: '',
      codigo: '',
      isEnabled: true,
    );
  }

  Future<void> loadSRIImpuesto() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          sriImpuesto: newEmptySRIImpuesto(),
        );
        return;
      }

      final sriImpuestoStream = sriImpuestosUseCase.getSRIImpuestoById(state.id);

      sriImpuestoStream.listen((sriImpuesto) {
        state = state.copyWith(
          isLoading: false,
          sriImpuesto: sriImpuesto,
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
        errorMessage: AppFirebaseException(e.toString(), 'Error al cargar sriImpuesto: $e').toString(),
      );
    }
  }
}


class UpdateSRIImpuestoState {
  final String id;
  final SRIImpuesto? sriImpuesto;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateSRIImpuestoState({
    required this.id, 
    this.sriImpuesto, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateSRIImpuestoState copyWith({
    String? id,
    SRIImpuesto? sriImpuesto,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateSRIImpuestoState(
      id: id ?? this.id,
      sriImpuesto: sriImpuesto ?? this.sriImpuesto,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
