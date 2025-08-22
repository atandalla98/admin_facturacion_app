
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';

final createUpdateProductoProvider = StateNotifierProvider.autoDispose
    .family<UpdateProductoNotifier, UpdateProductoState, String>(
  (ref, idProducto) {
    final productosUseCase = ref.watch(productosUseCaseProvider);

    return UpdateProductoNotifier(
        productosUseCase: productosUseCase, idProducto: idProducto);
  },
);

class UpdateProductoNotifier extends StateNotifier<UpdateProductoState> {
  final ProductosUseCase productosUseCase;
  final String idProducto;

  UpdateProductoNotifier({
    required this.productosUseCase,
    required this.idProducto,
  }) : super(UpdateProductoState(id: idProducto)) {
    loadProducto();
  }

  Producto newEmptyProducto() {
    return Producto(
      uid: 'new',
      idEmpresa: '',
      codigo: '',
      nombre: '',
      imagen: '',
      impuestosIds: const [],
      precio: '',
      stock: '',
      tipoProducto: '',
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadProducto() async {
    try {
      // Si el clienteId es 'new', creamos un cliente nuevo vacío
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          producto: newEmptyProducto(),
        );
        return;
      }

      // Usamos el use case para obtener los detalles del cliente
      final productoStream = productosUseCase.getProductoDetail(state.id);

      // Escuchar el stream y actualizar el estado
      productoStream.listen((producto) {
        state = state.copyWith(
          isLoading: false,
          producto: producto,
        );
      }).onError((error) {
        // Manejamos el error con AppException
        state = state.copyWith(
          isLoading: false,
          errorMessage: AppFirebaseException('UNKNOWN_ERROR', error.toString())
              .toString(),
        );
      });
    } catch (e) {
      // En el bloque catch, lanzar la AppException con un código y mensaje personalizado
      state = state.copyWith(
        isLoading: false,
        errorMessage:
            AppFirebaseException(e.toString(), 'Error al cargar producto: $e')
                .toString(),
      );
    }
  }
}

class UpdateProductoState {
  final String id;
  final Producto? producto;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;

  UpdateProductoState(
      {required this.id,
      this.producto,
      this.isLoading = true,
      this.isSaving = false,
      this.errorMessage = ''});

  UpdateProductoState copyWith(
      {String? id,
      Producto? producto,
      bool? isLoading,
      bool? isSaving,
      String? errorMessage}) {
    return UpdateProductoState(
        id: id ?? this.id,
        producto: producto ?? this.producto,
        isLoading: isLoading ?? this.isLoading,
        isSaving: isSaving ?? this.isSaving,
        errorMessage: errorMessage ?? this.errorMessage);
  }
}
