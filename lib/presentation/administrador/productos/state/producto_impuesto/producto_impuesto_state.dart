
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../data/models/producto/producto_impuesto.dart';
import '../../../../../domain/entity/producto_impuesto.dart';
import '../../../../../domain/usecases/producto_impuesto_usecase.dart';

final createProductoImpuestoStateProvider = FutureProvider.autoDispose.family<void, ProductoImpuestoDataModel>(
  (ref, productoImpuesto) async {
    return ref.watch(productoImpuestosUseCaseProvider).createProductoImpuesto(productoImpuesto);
  },
);

final productoImpuestosStateProvider = StreamProvider.autoDispose<List<ProductoImpuesto>>(
  (ref) {
    return ref.watch(productoImpuestosUseCaseProvider).getProductoImpuestosStream();
  },
);


final productoImpuestoDetailStateProvider = StreamProvider.autoDispose.family<ProductoImpuesto, String>(
  (ref, idProductoImpuesto) {
    return ref
        .watch(
          productoImpuestosUseCaseProvider,
        )
        .getProductoImpuestoById(idProductoImpuesto);
  },
);


final editProductoImpuestoStateProvider =
    FutureProvider.autoDispose.family<void, ProductoImpuestoDataModel>(
  (ref, update) {
    return ref
        .watch(productoImpuestosUseCaseProvider,)
        .editProductoImpuesto(update);
  },
);
 


 