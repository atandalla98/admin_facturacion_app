import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import '../domain.dart';
import '../logics/helpers.dart';

abstract interface class ProductosUseCase {
  Stream<List<Producto>> getProductosStream(String idEmpresa);
  Future<void> createProducto(ProductoDataModel producto);

  Future<void> editProducto(ProductoDataModel producto);
  Stream<Producto> getProductoDetail(String productoId);
  Future<void> deleteProducto(String productoId);

  Future<void> updateProductoImage({
    required String uid,
    required String filePath,
    required ImageType type,
  });

  Future<void> deleteProductoImage({
    required String uid,
    required String imageUrl,
    required ImageType type,
  });

  Future<void> updateStockProducto({
    required String idProducto,
    required String stock,
  });

  Stream<List<Producto>> getProductosByNombre({required String codigoProducto});

  Future<bool> existeProductoPorCodigo(String codigo, String idEmpresa);

}

class _ProductosUseCase implements ProductosUseCase {
  _ProductosUseCase(
    this._authRepository,
    this._productoRepository,
    this._userRepository,
    this._storageRepository,
  );

  final AuthRepository _authRepository;
  final ProductoRepository _productoRepository;
  final UserRepository _userRepository;
  final StorageRepository _storageRepository;

  @override
  Future<void> createProducto(ProductoDataModel producto) async {
    final user = _authRepository.currentUser;

    // Usar todos los campos del modelo ClienteDataModel para crear el cliente
    await _productoRepository.createProducto(
      userId: user.uid,
      idEmpresa: producto.idEmpresa,
      nombre: producto.nombre,
      codigo: producto.codigo,
      precio: producto.precio,
      stock: producto.stock,
      impuestosIds: producto.impuestosIds,
      tipoProducto: producto.tipoProducto,
      imagen: producto.imagen,
      isEnabled: producto.isEnabled,
    );
  }

  @override
  Stream<List<Producto>> getProductosStream(String idEmpresa) async* {
    try {
      final productosStream = _productoRepository.getProductosStream(idEmpresa).map(
            (event) => event
                .map(
                  (productoDataModel) =>
                      Producto.fromDataModel(productoDataModel),
                )
                .toList(),
          );
      yield* productosStream;
    } catch (e) {
      throw Exception('Error al obtener los productos: $e');
    }
  }

  @override
  Future<void> deleteProducto(String productoId) {
    return _productoRepository.deleteProducto(productoId);
  }

  @override
  Stream<Producto> getProductoDetail(String productoId) {
    return _productoRepository.getProducto(productoId).map(
          (producto) => Producto.fromDataModel(producto),
        );
  }

  @override
  Future<void> editProducto(ProductoDataModel producto) {
    return _productoRepository.updateProducto(producto);
  }

  @override
  Future<void> updateProductoImage({
    required String uid,
    required String filePath,
    required ImageType type,
  }) async {
    final file = File(filePath);
    final storagePath = Helpers.getStoragePath(uid, file, type);

    final uploadFuture = _storageRepository.uploadFile(storagePath, file);

    final downloadUrl = await uploadFuture;

    switch (type) {
      case ImageType.cover:
        await _userRepository.updateCoverImage(
          uid: uid,
          coverImageUrl: downloadUrl,
        );
        break;
      case ImageType.avatar:
        await _productoRepository.updateProductoImage(
          uid: uid,
          // todo: replace with thumbnail _200x200
          // Check [Helpers.getThumbnailFromPhotoUrl]
          // check lib/domain/entity/user.dart
          imagen: downloadUrl,
        );
        break;
    }
  }

  @override
  Future<void> deleteProductoImage({
    required String uid,
    required String imageUrl,
    required ImageType type,
  }) async {
    await _storageRepository.deleteByUrl(imageUrl);

    switch (type) {
      case ImageType.cover:
        await _userRepository.updateCoverImage(uid: uid, coverImageUrl: null);
        break;
      case ImageType.avatar:
        await _userRepository.updateAvatarImage(uid: uid, photoUrl: null);
        break;
    }
  }

  @override
  Future<void> updateStockProducto(
      {required String idProducto, required String stock}) {
    return _productoRepository.updateStockProducto(idProducto, stock);
  }

  @override
  Stream<List<Producto>> getProductosByNombre(
      {required codigoProducto}) async* {
    try {
      final productosStream =
          _productoRepository.getProductosByNombre(codigoProducto).map(
                (event) => event
                    .map(
                      (productoDataModel) =>
                          Producto.fromDataModel(productoDataModel),
                    )
                    .toList(),
              );
      yield* productosStream;
    } catch (e) {
      throw Exception('Error al obtener los productos: $e');
    }
  }
  
  @override
  Future<bool> existeProductoPorCodigo(String codigo, String idEmpresa) {
    return _productoRepository.existeProductoPorCodigo(codigo, idEmpresa);
  }
}

// 3- Create a provider
final productosUseCaseProvider = Provider<ProductosUseCase>(
  (ref) => _ProductosUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(productoRepositoryProvider),
    ref.watch(userRepositoryProvider),
    ref.watch(storageRepositoryProvider),
  ),
);
