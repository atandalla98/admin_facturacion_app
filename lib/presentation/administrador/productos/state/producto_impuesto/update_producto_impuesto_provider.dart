
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../domain/entity/producto_impuesto.dart';
import '../../../../../domain/usecases/producto_impuesto_usecase.dart';
import '../../../../../exceptions/app_exceptions.dart';

final createUpdateProductoImpuestoProvider = StateNotifierProvider.autoDispose.family<UpdateProductoImpuestoNotifier, UpdateProductoImpuestoState, String>(
  (ref, idProductoImpuesto) {
    final productoImpuestosUseCase = ref.watch(productoImpuestosUseCaseProvider);

    return UpdateProductoImpuestoNotifier(
      productoImpuestosUseCase: productoImpuestosUseCase, 
      idProductoImpuesto: idProductoImpuesto
    );
  },
);


class UpdateProductoImpuestoNotifier extends StateNotifier<UpdateProductoImpuestoState> {
  final ProductoImpuestoUseCase productoImpuestosUseCase;
  final String idProductoImpuesto;

  UpdateProductoImpuestoNotifier({
    required this.productoImpuestosUseCase,
    required this.idProductoImpuesto,
  }) : super(UpdateProductoImpuestoState(id: idProductoImpuesto)) {
    loadProductoImpuesto();
  }

  ProductoImpuesto newEmptyProductoImpuesto() {
    return ProductoImpuesto(
      uid: 'new',
      nombre: '',
      sriCodigo: '',
      sriImpuestoId: '',
      tipo: '',
      valor: '',
      isEnabled: true,
    );
  }

  Future<void> loadProductoImpuesto() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          productoImpuesto: newEmptyProductoImpuesto(),
        );
        return;
      }

      final productoImpuestoStream = productoImpuestosUseCase.getProductoImpuestoById(state.id);

      productoImpuestoStream.listen((productoImpuesto) {
        state = state.copyWith(
          isLoading: false,
          productoImpuesto: productoImpuesto,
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
        errorMessage: AppFirebaseException(e.toString(), 'Error al cargar producto impuesto: $e').toString(),
      );
    }
  }
}


class UpdateProductoImpuestoState {
  final String id;
  final ProductoImpuesto? productoImpuesto;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateProductoImpuestoState({
    required this.id, 
    this.productoImpuesto, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateProductoImpuestoState copyWith({
    String? id,
    ProductoImpuesto? productoImpuesto,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateProductoImpuestoState(
      id: id ?? this.id,
      productoImpuesto: productoImpuesto ?? this.productoImpuesto,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
