
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/collections.dart';
import '../models/tipo_emision.dart';

class _TipoEmisionSRIDataSource {
  _TipoEmisionSRIDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  Future<TipoEmisionSRIDataModel?> createTipoEmisionSRI({
    required TipoEmisionSRIDataModel tipoEmision,
  }) async {
    try {
      // Agregar documento y asignar datos
      final document = await firestore
          .collection(CollectionsName.tipoEmisionSRI.name)
          .add(tipoEmision.toJson());

      // Obtener el documento recién creado
      final snapshot = await document.get();

      // Construir y retornar el modelo con el UID del snapshot
      final data = snapshot.data();
      if (data != null) {
        return TipoEmisionSRIDataModel.fromJson({
          ...data,
          'uid': snapshot.id,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to create Tipo Emisión: $e');
    }
  }

  Stream<List<TipoEmisionSRIDataModel>> getTipoEmisionSRIStream() {
    return firestore
        .collection(CollectionsName.tipoEmisionSRI.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => TipoEmisionSRIDataModel.fromJson({
                  ...doc.data(),
                  'uid': doc.id,
                }),
              )
              .toList(),
        );
  }
}

final tipoEmisionSRIDataSourceProvider = Provider(
  (ref) => _TipoEmisionSRIDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
