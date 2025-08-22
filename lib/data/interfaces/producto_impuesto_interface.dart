
import '../models/producto/producto_impuesto.dart';

abstract interface class ProductoImpuestoRepository {
  Stream<List<ProductoImpuestoDataModel>> getProductoImpuestosStream();

  Future<ProductoImpuestoDataModel?> createProductoImpuesto({
    required String uid,
    required String nombre,
    required String valor,
    required String sriImpuestoId,
    required String sriCodigo,
    required String tipo,
    required bool isEnabled,
  
  });

  Future<void> updateProductoImpuesto(ProductoImpuestoDataModel productoImpuesto);

  Stream<ProductoImpuestoDataModel> getProductoImpuestoById(String uid);
}
