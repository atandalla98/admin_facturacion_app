



import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';


final createUpdateSucursalProvider = StateNotifierProvider.autoDispose.family<UpdateSucursalNotifier, UpdateSucursalState, String>(
  (ref, uid) {
    final sucursalesUseCase = ref.watch(sucursalesUseCaseProvider);

    return UpdateSucursalNotifier(
      sucursalesUseCase: sucursalesUseCase, 
      uid: uid
    );
  },
);


class UpdateSucursalNotifier extends StateNotifier<UpdateSucursalState> {
  final SucursalesUseCase sucursalesUseCase;
  final String uid;

  UpdateSucursalNotifier({
    required this.sucursalesUseCase,
    required this.uid,
  }) : super(UpdateSucursalState(id: uid)) {
    loadSucursal();
  }

  Sucursal newEmptySucursal() {
    return Sucursal(
      uid: 'new',
      idEmpresa: '',
      nombre: '',
      establecimiento: '',
      celular: '',
      puntosEmision: const [],
      ciudad: '',
      provincia: '',
      direccion: '',
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadSucursal() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          sucursal: newEmptySucursal(),
        );
        return;
      }

      // Usamos el use case para obtener los detalles del idEmpresa
      final sucursalStream = sucursalesUseCase.getSucursalById(state.id);

 // Escuchar el stream y actualizar el estado
      sucursalStream.listen((sucursal) {
        state = state.copyWith(
          isLoading: false,
          sucursal: sucursal,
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


class UpdateSucursalState {
  final String id;
  final Sucursal? sucursal;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateSucursalState({
    required this.id, 
    this.sucursal, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateSucursalState copyWith({
    String? id,
    Sucursal? sucursal,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateSucursalState(
      id: id ?? this.id,
      sucursal: sucursal ?? this.sucursal,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
