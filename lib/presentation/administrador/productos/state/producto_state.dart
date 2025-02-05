import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../home/models/producto_api_model.dart';
import '../../home/repository/producto_repository.dart';
import '../../home/state/productos_state.dart';
import '../../profile/state/profile_state.dart';



final createProductoStateProvider = FutureProvider.autoDispose.family<void, ProductoDataModel>(
  (ref, producto) async {
    return ref.watch(productosUseCaseProvider).createProducto(producto);
  },
);

final productosStateProvider = StreamProvider.autoDispose.family<List<Producto>, String >(
  (ref, idEmpresa) {
    return ref.watch(productosUseCaseProvider).getProductosStream(idEmpresa);
  },
);

final productoDetailStateProvider = StreamProvider.autoDispose.family<Producto, String>(
  (ref, productoId) {
    return ref
        .watch(
          productosUseCaseProvider,
        )
        .getProductoDetail(productoId);
  },
);


final editProductoStateProvider =
    FutureProvider.autoDispose.family<void, ProductoDataModel>(
  (ref, update) {
    return ref
        .watch(productosUseCaseProvider,)
        .editProducto(update);
  },
);
 

 
final updateImageProductoStateProvider =
    FutureProvider.autoDispose.family<void, UploadImageMetadata>(
  (ref, metadata) {
    return ref.watch(productosUseCaseProvider).updateProductoImage(
          uid: metadata.uid,
          filePath: metadata.filePath,
          type: metadata.type,
        );
  },
);

final deleteImageProductoStateProvider =
    FutureProvider.autoDispose.family<void, DeleteImageMetadata>(
  (ref, metadata) {
    return ref.watch(productosUseCaseProvider).deleteProductoImage(
          uid: metadata.uid,
          imageUrl: metadata.imageUrl,
          type: metadata.type,
        );
  },
);

/// 🔥 StreamProvider para escuchar en tiempo real la colección de productos en Firestore.
final productosStreamProvider = StreamProvider<List<ProductoApiModel>>((ref) {
  return ref.read(productoApiRepositoryProvider).productosStream();
});


final searchProductoQueryProvider = StateProvider.autoDispose<String>((ref) => '');

final filteredProductoProvider = Provider.autoDispose<List<ProductoApiModel>>((ref) {
  final query = ref.watch(searchProductoQueryProvider);
  final productosAsync = ref.watch(productosStreamProvider);

  // Si los productos están aún cargando o en error, devolvemos una lista vacía.
  return productosAsync.when(
    data: (productos) {
      if (query.isEmpty) return []; // Devuelve los primeros 5 productos si no hay búsqueda

      final queryLower = query.toLowerCase();

      return productos
          .where((producto) =>
              producto.nombre.toLowerCase().contains(queryLower) ||
              producto.codigoFranquicia.toLowerCase().contains(queryLower))
          .take(5) // Obtiene solo los primeros 5 resultados
          .toList();
    },
    loading: () => [], // Mientras carga, retorna una lista vacía
    error: (error, stack) {
      print("❌ Error filtrando productos: $error");
      return []; // En caso de error, devuelve una lista vacía para evitar fallos en la UI.
    },
  );
});
