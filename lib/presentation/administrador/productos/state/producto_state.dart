import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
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

final searchProductoQueryProvider = StateProvider.autoDispose<String>((ref) => '');

final filteredProductoProvider = Provider.autoDispose<List<Producto>>((ref) {
  final query = ref.watch(searchProductoQueryProvider); // Usar el estado directamente
  final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
  final productosAsyncValue = ref.watch(productosStateProvider(selectedEmpresaId ?? ''));

  return productosAsyncValue.when(
    data: (productos) {
      if (query.isEmpty) return []; // Devuelve una lista vacía si no hay búsqueda
      return productos.where((producto) {
        final nombreMatch = producto.nombre.toLowerCase().contains(query.toLowerCase());
        final codigoMatch = producto.codigo.toLowerCase().contains(query.toLowerCase());
        return nombreMatch || codigoMatch;
      }).toList();
    },
    loading: () => [],
    error: (_, __) => [],
  );
});
