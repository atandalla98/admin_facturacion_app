
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/collections.dart';
import '../models/forma_pago.dart';

class _FormaPagoSRIDataSource {
  _FormaPagoSRIDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  Future<FormaPagoSRIDataModel?> createFormaPagoSRI({
    required FormaPagoSRIDataModel formaPago,
  }) async {
    try {
      // Agregar documento y asignar datos
      final document = await firestore
          .collection(CollectionsName.formaPagoSRI.name)
          .add(formaPago.toJson());

      // Obtener el documento recién creado
      final snapshot = await document.get();

      // Construir y retornar el modelo con el UID del snapshot
      final data = snapshot.data();
      if (data != null) {
        return FormaPagoSRIDataModel.fromJson({
          ...data,
          'uid': snapshot.id,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to create Forma Pago: $e');
    }
  }

  Stream<List<FormaPagoSRIDataModel>> getFormaPagoSRIStream() {
    return firestore
        .collection(CollectionsName.formaPagoSRI.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => FormaPagoSRIDataModel.fromJson({
                  ...doc.data(),
                  'uid': doc.id,
                }),
              )
              .toList(),
        );
  }
}

final formaPagoSRIDataSourceProvider = Provider(
  (ref) => _FormaPagoSRIDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
