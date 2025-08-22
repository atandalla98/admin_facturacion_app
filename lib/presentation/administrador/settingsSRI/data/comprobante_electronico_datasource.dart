
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/collections.dart';
import '../models/comprobante_electronico.dart';

class _ComprobanteElectronicoSRIDataSource {
  _ComprobanteElectronicoSRIDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  Future<ComprobanteElectronicoSRIDataModel?> createComprobanteElectronicoSRI({
    required ComprobanteElectronicoSRIDataModel comprobanteElectronico,
  }) async {
    try {
      // Agregar documento y asignar datos
      final document = await firestore
          .collection(CollectionsName.comprobanteElectronicoSRI.name)
          .add(comprobanteElectronico.toJson());

      // Obtener el documento recién creado
      final snapshot = await document.get();

      // Construir y retornar el modelo con el UID del snapshot
      final data = snapshot.data();
      if (data != null) {
        return ComprobanteElectronicoSRIDataModel.fromJson({
          ...data,
          'uid': snapshot.id,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to create Comprobante Electronico: $e');
    }
  }

  Stream<List<ComprobanteElectronicoSRIDataModel>> getComprobantesElectronicosSRIStream() {
    return firestore
        .collection(CollectionsName.comprobanteElectronicoSRI.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => ComprobanteElectronicoSRIDataModel.fromJson({
                  ...doc.data(),
                  'uid': doc.id,
                }),
              )
              .toList(),
        );
  }
}

final comprobanteElectronicoSRIDataSourceProvider = Provider(
  (ref) => _ComprobanteElectronicoSRIDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
