import 'package:admin_facturacion_app/data/models/producto/sri_impuesto.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../interfaces/sri_impuesto_interface.dart';

class _SriImpuestoDataSource implements SRIImpuestoRepository {
  _SriImpuestoDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<SRIImpuestoDataModel?> createSRIImpuesto(
      {required String uid,
      required String nombre,
      required String codigo,
      required bool isEnabled}) async {
    try {
      final impuesto =
          SRIImpuestoDataModel(uid: '', nombre: nombre, codigo: codigo ,isEnabled: isEnabled);

      final document = await firestore
          .collection(
            CollectionsName.sriImpuesto.name,
          )
          .withConverter<SRIImpuestoDataModel>(
            fromFirestore: (snapshot, _) => SRIImpuestoDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (factura, _) => factura.toJson(),
          )
          .add(impuesto);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create sri impuesto: $e');
    }
  }

  @override
  Stream<SRIImpuestoDataModel> getSRIImpuestoById(String uid) {
    return firestore
        .collection(CollectionsName.sriImpuesto.name)
        .doc(uid)
        .withConverter<SRIImpuestoDataModel>(
          fromFirestore: SRIImpuestoDataModel.fromFirestore,
          toFirestore: (identificacion, _) => identificacion.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

  @override
  Stream<List<SRIImpuestoDataModel>> getSRIImpuestosStream() {
    return firestore
        .collection(CollectionsName.sriImpuesto.name)
        .limit(100)
        .withConverter<SRIImpuestoDataModel>(
          fromFirestore: (snapshot, _) => SRIImpuestoDataModel.fromJson(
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
  Future<void> updateSRIImpuesto(SRIImpuestoDataModel sriImpuesto) {
    return firestore
        .collection(
          CollectionsName.sriImpuesto.name,
        )
        .withConverter<SRIImpuestoDataModel>(
          fromFirestore: (snapshot, _) => SRIImpuestoDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          sriImpuesto.uid,
        )
        .set(
          sriImpuesto,
          SetOptions(merge: true),
        );
  }
}

final sriImpuestoDataSourceProvider = Provider(
  (ref) => _SriImpuestoDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
