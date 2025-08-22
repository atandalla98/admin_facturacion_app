import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/models/tipo_ambiente.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/collections.dart';

class _TipoAmbienteSRIDataSource {
  _TipoAmbienteSRIDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  Future<TipoAmbienteSRIDataModel?> createTipoAmbienteSRI({
    required TipoAmbienteSRIDataModel tipoAmbiente,
  }) async {
    try {
      // Agregar documento y asignar datos
      final document = await firestore
          .collection(CollectionsName.tipoAmbienteSRI.name)
          .add(tipoAmbiente.toJson());

      // Obtener el documento recién creado
      final snapshot = await document.get();

      // Construir y retornar el modelo con el UID del snapshot
      final data = snapshot.data();
      if (data != null) {
        return TipoAmbienteSRIDataModel.fromJson({
          ...data,
          'uid': snapshot.id,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to create Tipo Ambiente: $e');
    }
  }

  Stream<List<TipoAmbienteSRIDataModel>> getTipoAmbienteSRIStream() {
    return firestore
        .collection(CollectionsName.tipoAmbienteSRI.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => TipoAmbienteSRIDataModel.fromJson({
                  ...doc.data(),
                  'uid': doc.id,
                }),
              )
              .toList(),
        );
  }
}

final tipoAmbienteSRIDataSourceProvider = Provider(
  (ref) => _TipoAmbienteSRIDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
