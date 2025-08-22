



import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';
import '../../home/empresa_sucursal/sucursal_seleccion_page.dart';


final createUpdatePuntoEmisionProvider = StateNotifierProvider.autoDispose.family<UpdatePuntoEmisionNotifier, UpdatePuntoEmisionState, String>(
  (ref, uid) {
    final sucursalesUseCase = ref.watch(sucursalesUseCaseProvider);
    final sucursalId = ref.watch(selectedSucursalProvider);
    return UpdatePuntoEmisionNotifier(
      sucursalesUseCase: sucursalesUseCase, 
      uid: uid,
      sucursalId: sucursalId ?? '',
    );
  },
);


class UpdatePuntoEmisionNotifier extends StateNotifier<UpdatePuntoEmisionState> {
  final SucursalesUseCase sucursalesUseCase;
  final String uid;
  final String sucursalId;

  UpdatePuntoEmisionNotifier({
    required this.sucursalesUseCase,
    required this.sucursalId,
    required this.uid,
  }) : super(UpdatePuntoEmisionState(id: uid)) {
    loadSucursal();
  }

  PuntosEmision newEmptyPuntoEmision() {
    return PuntosEmision(
      uid: 'new',
      modoApp: '',
      numero: '',
      secuencial: '',
      nombrePersonal: '',
      codigoAutorizacion: '',
      isEnabledModoApp: false,
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadSucursal() async {
    
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          puntoEmision: newEmptyPuntoEmision(),
        );
        return;
      }

      // Usamos el use case para obtener los detalles del idEmpresa
      final sucursalStream = sucursalesUseCase.getPuntoEmisionById(state.id, sucursalId );

    // Escuchar el stream y actualizar el estado
    sucursalStream.listen((puntoEmision) {
        state = state.copyWith(
          isLoading: false,
          puntoEmision: puntoEmision,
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
        errorMessage: AppFirebaseException(e.toString(), 'Error al cargar empresa: $e').toString(),
      );
    }
  }
}


class UpdatePuntoEmisionState {
  final String id;
  final PuntosEmision? puntoEmision;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdatePuntoEmisionState({
    required this.id, 
    this.puntoEmision, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdatePuntoEmisionState copyWith({
    String? id,
    PuntosEmision? puntoEmision,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdatePuntoEmisionState(
      id: id ?? this.id,
      puntoEmision: puntoEmision ?? this.puntoEmision,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
