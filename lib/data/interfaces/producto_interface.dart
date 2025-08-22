
import '../data.dart';

abstract interface class ProductoRepository {
  Stream<List<ProductoDataModel>> getProductosStream(String idEmpresa);
  Future<List<ProductoDataModel>> getUserProductos(String uid);
  Stream<ProductoDataModel> getProducto(String productoId);
  Stream<ProductoDataModel> getProductoByCodigo(String codigoProducto);

  Future<ProductoDataModel?> createProducto({
    required String userId,
    required String idEmpresa,
    required String nombre,
    required String codigo,
    required String precio,
    required String stock,
    required List<String> impuestosIds,
    required String tipoProducto,
    required String? imagen,
    required bool isEnabled,
  });

  Future<void> deleteProducto(String productoId);
  Future<void> updateProducto(ProductoDataModel producto);
  Future<void> updateStockProducto(String idProducto, String stock);

  Stream<List<ProductoDataModel>> getProductosByNombre(String nombreProducto);

  Future<void> updateProductoImage({
    required String uid,
    String? imagen,
  });

  Future<bool> existeProductoPorCodigo(String codigo, String idEmpresa) ;

}
