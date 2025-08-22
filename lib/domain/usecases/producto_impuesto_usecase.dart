
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/interfaces/producto_impuesto_interface.dart';
import '../../data/models/producto/producto_impuesto.dart';
import '../../data/repository/producto_impuesto_repository.dart';
import '../entity/producto_impuesto.dart';

abstract interface class ProductoImpuestoUseCase {
  Stream<List<ProductoImpuesto>> getProductoImpuestosStream();
  Future<void> createProductoImpuesto(
      ProductoImpuestoDataModel productoImpuesto);
  Future<void> editProductoImpuesto(ProductoImpuestoDataModel productoImpuesto);
  Stream<ProductoImpuesto> getProductoImpuestoById(String uid);
}

class _ProductoImpuestoUseCase implements ProductoImpuestoUseCase {
  _ProductoImpuestoUseCase(
      this._productoImpuestoRepository);

  final ProductoImpuestoRepository _productoImpuestoRepository;

  @override
  Future<void> createProductoImpuesto(
      ProductoImpuestoDataModel productoImpuesto) async {
    await _productoImpuestoRepository.createProductoImpuesto(
        uid: productoImpuesto.uid,
        nombre: productoImpuesto.nombre,
        valor: productoImpuesto.valor,
        sriImpuestoId: productoImpuesto.sriImpuestoId,
        sriCodigo: productoImpuesto.sriCodigo,
        tipo: productoImpuesto.tipo,
        isEnabled: productoImpuesto.isEnabled);
  }

  @override
  Future<void> editProductoImpuesto(
      ProductoImpuestoDataModel productoImpuesto) {
    return _productoImpuestoRepository.updateProductoImpuesto(productoImpuesto);
  }

  @override
  Stream<ProductoImpuesto> getProductoImpuestoById(String uid) {
    return _productoImpuestoRepository.getProductoImpuestoById(uid).map(
          (sriImpuesto) => ProductoImpuesto.fromDataModel(sriImpuesto),
        );
  }

  @override
  Stream<List<ProductoImpuesto>> getProductoImpuestosStream() async* {
    try {
      final productoImpuestosStream = _productoImpuestoRepository
          .getProductoImpuestosStream()
          .map(
            (event) => event
                .map(
                  (productoImpuestoDataModel) =>
                      ProductoImpuesto.fromDataModel(productoImpuestoDataModel),
                )
                .toList(),
          );
      yield* productoImpuestosStream;
    } catch (e) {
      throw Exception('Error al obtener las identificaciones: $e');
    }
  }
}

// 3- Create a provider
final productoImpuestosUseCaseProvider = Provider<ProductoImpuestoUseCase>(
  (ref) => _ProductoImpuestoUseCase(

    ref.watch(productoImpuestoRepositoryProvider),
  ),
);
