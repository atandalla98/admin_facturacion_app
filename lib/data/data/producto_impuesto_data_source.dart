import 'package:admin_facturacion_app/data/models/producto/producto_impuesto.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../interfaces/producto_impuesto_interface.dart';

class _ProductoImpuestoDataSource implements ProductoImpuestoRepository {
  _ProductoImpuestoDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<ProductoImpuestoDataModel?> createProductoImpuesto(
      {required String uid,
      required String nombre,
      required String valor,
      required String sriImpuestoId,
      required String sriCodigo,
      required String tipo,
      required bool isEnabled}) async {
    try {
      final productoImpuesto = ProductoImpuestoDataModel(
          uid: '',
          nombre: nombre,
          sriCodigo: sriCodigo,
          sriImpuestoId: sriImpuestoId,
          tipo: tipo,
          valor: valor,
          isEnabled: isEnabled);

      final document = await firestore
          .collection(
            CollectionsName.productoImpuesto.name,
          )
          .withConverter<ProductoImpuestoDataModel>(
            fromFirestore: (snapshot, _) => ProductoImpuestoDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (factura, _) => factura.toJson(),
          )
          .add(productoImpuesto);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create sri impuesto: $e');
    }
  }

  @override
  Stream<ProductoImpuestoDataModel> getProductoImpuestoById(String uid) {
    return firestore
        .collection(CollectionsName.productoImpuesto.name)
        .doc(uid)
        .withConverter<ProductoImpuestoDataModel>(
          fromFirestore: ProductoImpuestoDataModel.fromFirestore,
          toFirestore: (identificacion, _) => identificacion.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

  @override
  Future<void> updateProductoImpuesto(
      ProductoImpuestoDataModel productoImpuesto) {
    return firestore
        .collection(
          CollectionsName.productoImpuesto.name,
        )
        .withConverter<ProductoImpuestoDataModel>(
          fromFirestore: (snapshot, _) => ProductoImpuestoDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          productoImpuesto.uid,
        )
        .set(
          productoImpuesto,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<List<ProductoImpuestoDataModel>> getProductoImpuestosStream() {
    return firestore
        .collection(CollectionsName.productoImpuesto.name)
        .limit(100)
        .withConverter<ProductoImpuestoDataModel>(
          fromFirestore: (snapshot, _) => ProductoImpuestoDataModel.fromJson(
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
}

final productoImpuestoDataSourceProvider = Provider(
  (ref) => _ProductoImpuestoDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
