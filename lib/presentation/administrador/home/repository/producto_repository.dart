
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/productos_datasource.dart';
import '../models/producto_api_model.dart';


class ProductoRepository {
  ProductoRepository({required this.dataSource});

  final ProductoApiDataSource dataSource;

  // Future<bool> fetchAndSaveProductos() async {
  //   // Propagamos el valor retornado por dataSource
  //   return await dataSource.fetchAndSaveProductos();
  // }

  Future<List<ProductoApiModel>> getProductos() {
    return dataSource.getProductosFromRealtimeDB();
  }

  Stream<List<ProductoApiModel>> productosStream() {
    return dataSource.productosStream();
  }

}

final productoApiRepositoryProvider = Provider(
  (ref) => ProductoRepository(
    dataSource: ref.read(productoApiDataSourceProvider),
  ),
);
