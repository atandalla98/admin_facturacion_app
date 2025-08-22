
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';


final createUpdateClienteProvider = StateNotifierProvider.autoDispose.family<UpdateClienteNotifier, UpdateClienteState, String>(
  (ref, clienteId) {
    final clientesUseCase = ref.watch(clientesUseCaseProvider);

    return UpdateClienteNotifier(
      clientesUseCase: clientesUseCase, 
      clienteId: clienteId
    );
  },
);


class UpdateClienteNotifier extends StateNotifier<UpdateClienteState> {
  final ClientesUseCase clientesUseCase;
  final String clienteId;

  UpdateClienteNotifier({
    required this.clientesUseCase,
    required this.clienteId,
  }) : super(UpdateClienteState(id: clienteId)) {
    loadCliente();
  }

  Cliente newEmptyCliente() {
    return Cliente(
      uid: 'new',
      idEmpresa: '',
      nombre: '', 
      apellido: '',
      nombreComercial: '',
      correo: '',
      direccion: '',
      tipoIdentificacion: '',
      identificacion: '',
      timestamp: DateTime.now(),
      celular: '',
      isEnabled: true,
      isGringo: false
    );
  }

  Future<void> loadCliente() async {
    try {
      // Si el clienteId es 'new', creamos un cliente nuevo vacío
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          cliente: newEmptyCliente(),
        );
        return;
      }

      // Usamos el use case para obtener los detalles del cliente
      final clienteStream = clientesUseCase.getClienteDetail(state.id);

 // Escuchar el stream y actualizar el estado
      clienteStream.listen((cliente) {
        state = state.copyWith(
          isLoading: false,
          cliente: cliente,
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


class UpdateClienteState {
  final String id;
  final Cliente? cliente;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateClienteState({
    required this.id, 
    this.cliente, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateClienteState copyWith({
    String? id,
    Cliente? cliente,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateClienteState(
      id: id ?? this.id,
      cliente: cliente ?? this.cliente,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
