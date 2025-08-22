import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../data.dart';

class _IdentificacionDataSource implements IdentificacionRepository {
  _IdentificacionDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<IdentificacionClienteDataModel?> createIdentificacion(
      {required String userId,
      required String idIdentificacion,
      required String identificacion,
      required String codigo,
      required bool isEnabled}) async {
    try {
      final identificacionCliente = IdentificacionClienteDataModel(
          uid: '',
          identificacion: identificacion,
          isEnabled: isEnabled,
          codigo: codigo,
          timestamp: DateTime.now());

      final document = await firestore
          .collection(
            CollectionsName.identificacionCliente.name,
          )
          .withConverter<IdentificacionClienteDataModel>(
            fromFirestore: (snapshot, _) =>
                IdentificacionClienteDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (factura, _) => factura.toJson(),
          )
          .add(identificacionCliente);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create factura: $e');
    }
  }

  @override
  Future<void> updateIdentificacion(
      IdentificacionClienteDataModel identificacion) {
    return firestore
        .collection(
          CollectionsName.identificacionCliente.name,
        )
        .withConverter<IdentificacionClienteDataModel>(
          fromFirestore: (snapshot, _) =>
              IdentificacionClienteDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          identificacion.uid,
        )
        .set(
          identificacion,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<List<IdentificacionClienteDataModel>> getIdentificacionesStream() {
    return firestore
        .collection(CollectionsName.identificacionCliente.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .withConverter<IdentificacionClienteDataModel>(
          fromFirestore: (snapshot, _) =>
              IdentificacionClienteDataModel.fromJson(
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
  Stream<IdentificacionClienteDataModel> getIdentificacionById(
      String idIdentificacion) {
    return firestore
        .collection(CollectionsName.identificacionCliente.name)
        .doc(idIdentificacion)
        .withConverter<IdentificacionClienteDataModel>(
          fromFirestore: IdentificacionClienteDataModel.fromFirestore,
          toFirestore: (identificacion, _) => identificacion.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }
}

final identificacionDataSourceProvider = Provider(
  (ref) => _IdentificacionDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
