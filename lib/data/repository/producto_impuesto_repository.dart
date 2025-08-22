import 'package:admin_facturacion_app/data/models/producto/producto_impuesto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/producto_impuesto_data_source.dart';
import '../interfaces/producto_impuesto_interface.dart';

class _ProductoImpuestoRepository implements ProductoImpuestoRepository {
  const _ProductoImpuestoRepository(
    this.contentDataSource,
  );
  final ProductoImpuestoRepository contentDataSource;

  @override
  Future<ProductoImpuestoDataModel?> createProductoImpuesto(
      {required String uid,
      required String nombre,
      required String valor,
      required String sriImpuestoId,
      required String sriCodigo,
      required String tipo,
      required bool isEnabled}) {
    return contentDataSource.createProductoImpuesto(
        uid: uid,
        nombre: nombre,
        valor: valor,
        sriImpuestoId: sriImpuestoId,
        sriCodigo: sriCodigo,
        tipo: tipo,
        isEnabled: isEnabled);
  }

  @override
  Stream<ProductoImpuestoDataModel> getProductoImpuestoById(String uid) {
    return contentDataSource.getProductoImpuestoById(uid);
  }

  @override
  Future<void> updateProductoImpuesto(
      ProductoImpuestoDataModel productoImpuesto) {
    return contentDataSource.updateProductoImpuesto(productoImpuesto);
  }

  @override
  Stream<List<ProductoImpuestoDataModel>> getProductoImpuestosStream() {
    return contentDataSource.getProductoImpuestosStream();
  }
}

final productoImpuestoRepositoryProvider = Provider<ProductoImpuestoRepository>(
  (ref) => _ProductoImpuestoRepository(
    ref.watch(productoImpuestoDataSourceProvider),
  ),
);
