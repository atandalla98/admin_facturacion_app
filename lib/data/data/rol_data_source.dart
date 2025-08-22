
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../interfaces/rol_interface.dart';
import '../models/user/user_rol.dart';

class _RolDataSource implements RolRepository {
  _RolDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<RolDataModel?> createRol(
      {required String idRol,
      required String nombreRol,
      required bool isEnabled}) async {
    try {
      final rol = RolDataModel(
          uid: '',
          nombreRol: nombreRol,
          isEnabled: isEnabled,
          timestamp: DateTime.now());

      final document = await firestore
          .collection(
            CollectionsName.roles.name,
          )
          .withConverter<RolDataModel>(
            fromFirestore: (snapshot, _) =>
                RolDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (factura, _) => factura.toJson(),
          )
          .add(rol);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create factura: $e');
    }
  }

  @override
  Future<void> updateRol(
      RolDataModel rol) {
    return firestore
        .collection(
          CollectionsName.roles.name,
        )
        .withConverter<RolDataModel>(
          fromFirestore: (snapshot, _) =>
              RolDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          rol.uid,
        )
        .set(
          rol,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<List<RolDataModel>> getRolesStream() {
    return firestore
        .collection(CollectionsName.roles.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .withConverter<RolDataModel>(
          fromFirestore: (snapshot, _) =>
              RolDataModel.fromJson(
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
  Stream<RolDataModel> getRolById(
      String idRol) {
    return firestore
        .collection(CollectionsName.roles.name)
        .doc(idRol)
        .withConverter<RolDataModel>(
          fromFirestore: RolDataModel.fromFirestore,
          toFirestore: (rol, _) => rol.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }
}

final rolDataSourceProvider = Provider(
  (ref) => _RolDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
