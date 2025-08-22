
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/collections.dart';
import '../models/tipo_comprobante.dart';

class _TipoComprobanteSRIDataSource {
  _TipoComprobanteSRIDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  Future<TipoComprobanteSRIDataModel?> createTipoComprobanteSRI({
    required TipoComprobanteSRIDataModel tipoComprobante,
  }) async {
    try {
      // Agregar documento y asignar datos
      final document = await firestore
          .collection(CollectionsName.tipoComprobanteSRI.name)
          .add(tipoComprobante.toJson());

      // Obtener el documento recién creado
      final snapshot = await document.get();

      // Construir y retornar el modelo con el UID del snapshot
      final data = snapshot.data();
      if (data != null) {
        return TipoComprobanteSRIDataModel.fromJson({
          ...data,
          'uid': snapshot.id,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to create Tipo Comprobante: $e');
    }
  }

  Stream<List<TipoComprobanteSRIDataModel>> getTipoComprobanteSRIStream() {
    return firestore
        .collection(CollectionsName.tipoComprobanteSRI.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => TipoComprobanteSRIDataModel.fromJson({
                  ...doc.data(),
                  'uid': doc.id,
                }),
              )
              .toList(),
        );
  }
}

final tipoComprobanteSRIDataSourceProvider = Provider(
  (ref) => _TipoComprobanteSRIDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
