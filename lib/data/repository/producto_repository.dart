import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data.dart';
import '../data/producto_data_source.dart';

class _ProductoRepository implements ProductoRepository {
  const _ProductoRepository(
    this.contentDataSource,
  );
  final ProductoRepository contentDataSource;

  @override
  Future<ProductoDataModel?> createProducto({
     required String userId,
     required String idEmpresa,
    required String nombre,
    required String codigo,
    required String precio,
    required List<String> impuestosIds,
    required String stock,
    required String tipoProducto,
    required String? imagen,
    required bool isEnabled,
  }) {
    return contentDataSource.createProducto(      
      userId: userId,
      idEmpresa: idEmpresa,
      nombre: nombre,
      codigo: codigo,
      precio: precio,
      stock: stock,
      impuestosIds: impuestosIds,
      tipoProducto: tipoProducto,
      imagen: imagen,
      isEnabled: isEnabled,
    );
  }

  @override
  Future<void> deleteProducto(String productoId) {
    return contentDataSource.deleteProducto(productoId);
  }
  @override
  Stream<ProductoDataModel> getProducto(String productoId) {
    return contentDataSource.getProducto(productoId);
  }

  @override
  Future<List<ProductoDataModel>> getUserProductos(String uid) {
    return contentDataSource.getUserProductos(uid);
  }

  @override
  Future<void> updateProducto(ProductoDataModel producto) {
    return contentDataSource.updateProducto(producto);
  }
  
  @override
  Stream<List<ProductoDataModel>> getProductosStream(String idEmpresa) {
    return contentDataSource.getProductosStream(idEmpresa);
  }
  
  @override
  Stream<ProductoDataModel> getProductoByCodigo(String codigoProducto) {
    return contentDataSource.getProductoByCodigo(codigoProducto);
  }
  
  @override
  Future<void> updateProductoImage({required String uid, String? imagen}) {
    return contentDataSource.updateProductoImage(uid: uid, imagen: imagen);
  }
  
  @override
  Future<void> updateStockProducto(String idProducto, String stock) {
    return contentDataSource.updateStockProducto(idProducto, stock);
  }
  
  @override
  Stream<List<ProductoDataModel>> getProductosByNombre(String nombreProducto) {
    return contentDataSource.getProductosByNombre(nombreProducto);
  }
  
  @override
  Future<bool> existeProductoPorCodigo(String codigo, String idEmpresa) {
    return contentDataSource.existeProductoPorCodigo(codigo, idEmpresa);
  }

}

final productoRepositoryProvider = Provider<ProductoRepository>(
  (ref) => _ProductoRepository(
    ref.watch(productoDataSourceProvider),
  ),
);
