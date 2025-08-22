import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../data.dart';

class _ProductoDataSource implements ProductoRepository {
  _ProductoDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<ProductoDataModel?> createProducto(
      {required String userId,
      required String idEmpresa,
      required String nombre,
      required String codigo,
      required String precio,
      required String stock,
      required List<String> impuestosIds,
      required bool isEnabled,
      required String? imagen,
      required String tipoProducto}) async {
    try {
      final producto = ProductoDataModel(
          uid: '',
          idEmpresa: idEmpresa,
          codigo: codigo,
          nombre: nombre,
          precio: precio,
          stock: stock,
          impuestosIds: impuestosIds,
          tipoProducto: tipoProducto,
          imagen: imagen,
          isEnabled: isEnabled,
          timestamp: DateTime.now());

      final document = await firestore
          .collection(
            CollectionsName.productos.name,
          )
          .withConverter<ProductoDataModel>(
            fromFirestore: (snapshot, _) => ProductoDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (producto, _) => producto.toJson(),
          )
          .add(producto);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create producto: $e');
    }
  }

  @override
  Future<void> deleteProducto(String productoId) {
    return firestore
        .collection(
          CollectionsName.productos.name,
        )
        .doc(
          productoId,
        )
        .delete();
  }

  @override
  Future<void> updateProducto(ProductoDataModel producto) {
    return firestore
        .collection(
          CollectionsName.productos.name,
        )
        .withConverter<ProductoDataModel>(
          fromFirestore: (snapshot, _) => ProductoDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          producto.uid,
        )
        .set(
          producto,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<ProductoDataModel> getProducto(String productoId) {
    return firestore
        .collection(CollectionsName.productos.name)
        .doc(productoId)
        .withConverter<ProductoDataModel>(
          fromFirestore: ProductoDataModel.fromFirestore,
          toFirestore: (producto, _) => producto.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

  @override
  Stream<ProductoDataModel> getProductoByCodigo(String codigoProducto) {
    return firestore
        .collection(CollectionsName.productos.name)
        .where('codigo',
            isEqualTo: codigoProducto) // Filtrar por el campo 'codigo'
        .withConverter<ProductoDataModel>(
          fromFirestore: ProductoDataModel.fromFirestore,
          toFirestore: (producto, _) => producto.toJson(),
        )
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first
            .data(); // Devolver el primer producto que coincida
      } else {
        throw Exception('Producto no encontrado');
      }
    });
  }

  @override
  Stream<List<ProductoDataModel>> getProductosByNombre(String nombreProducto) {
    return firestore
        .collection(CollectionsName.productos.name)
        .where('nombre', isGreaterThanOrEqualTo: nombreProducto)
        .where('nombre', isLessThanOrEqualTo: '$nombreProducto\uf8ff')
        .withConverter<ProductoDataModel>(
          fromFirestore: ProductoDataModel.fromFirestore,
          toFirestore: (producto, _) => producto.toJson(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  @override
  Future<List<ProductoDataModel>> getUserProductos(String uid) async {
    return firestore
        .collection(CollectionsName.productos.name)
        .where('ownerId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .limit(50)
        .withConverter<ProductoDataModel>(
          fromFirestore: ProductoDataModel.fromFirestore,
          toFirestore: (producto, _) => producto.toJson(),
        )
        .get()
        .then(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }

  @override
  Stream<List<ProductoDataModel>> getProductosStream(String idEmpresa) {
    return firestore
        .collection(CollectionsName.productos.name)
        .where('idEmpresa', isEqualTo: idEmpresa) // Filtro por idEmpresa
        .orderBy('timestamp', descending: true)
        .withConverter<ProductoDataModel>(
          fromFirestore: (snapshot, _) => ProductoDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }

  @override
  Future<void> updateProductoImage({required String uid, String? imagen}) {
    return firestore.collection(CollectionsName.productos.name).doc(uid).update(
      {
        'imagen': imagen,
      },
    );
  }

  @override@override
Future<void> updateStockProducto(String idProducto, String stock) async {
  try {
    final productoRef =
        firestore.collection(CollectionsName.productos.name).doc(idProducto);

    // Obtenemos el producto actual
    final productoSnapshot = await productoRef.get();

    if (!productoSnapshot.exists) {
      throw Exception('Producto no encontrado');
    }

    // Verificamos el tipo de producto
    final tipo = productoSnapshot['tipoProducto'];
    if (tipo == 'Servicio') {
      // No hacemos nada si es un servicio
      return;
    }

    // Obtenemos el stock actual como String y lo convertimos a int
    final int stockActual = int.parse(productoSnapshot['stock']);

    // Verificamos si hay suficiente stock
    if (stockActual < int.parse(stock)) {
      throw Exception('Stock insuficiente para el producto $idProducto');
    }

    // Reducimos el stock
    final int nuevoStock = stockActual - int.parse(stock);

    // Actualizamos el stock en la base de datos
    await productoRef.update({'stock': nuevoStock.toString()});
  } catch (e) {
    throw Exception('Error al actualizar el stock: $e');
  }
}


  @override
  Future<bool> existeProductoPorCodigo(String codigo, String idEmpresa) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('productos')
          .where('codigo', isEqualTo: codigo)
          .where('idEmpresa', isEqualTo: idEmpresa)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      throw Exception('Error al verificar el código del producto: $e');
    }
  }
}

final productoDataSourceProvider = Provider(
  (ref) => _ProductoDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
