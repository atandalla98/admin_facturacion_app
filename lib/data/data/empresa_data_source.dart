
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../interfaces/empresa_interface.dart';
import '../models/empresa/empresa.dart';

class _EmpresaDataSource implements EmpresaRepository {
  _EmpresaDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<EmpresaDataModel?> createEmpresa(
      {
      required String uid,
      required String userId,
      required String celular,
      required String ciudad,
      required String direccion,
      required String email,
      required String nombreComercial,
      required String provincia,
      required String razonSocial,
      required String ruc,
      String? contribuyenteEspecial,
      required bool obligadoLlevarContabilidad,
      required bool isEnabled}) async {
    try {
      final empresa = EmpresaDataModel(
        
          uid: '',
          userId: userId,
          celular: celular,
          ciudad: ciudad,
          direccion: direccion,
          email: email,
          nombreComercial: nombreComercial,
          provincia: provincia,
          razonSocial: razonSocial,
          ruc: ruc,
          isEnabled: isEnabled,
          contribuyenteEspecial: contribuyenteEspecial,
          obligadoLlevarContabilidad: obligadoLlevarContabilidad,
          timestamp: DateTime.now());

      final document = await firestore
          .collection(
            CollectionsName.empresas.name,
          )
          .withConverter<EmpresaDataModel>(
            fromFirestore: (snapshot, _) =>
                EmpresaDataModel.fromJson(
              {
                ...snapshot.data()!,
                'uid': snapshot.id,
              },
            ),
            toFirestore: (empresa, _) => empresa.toJson(),
          )
          .add(empresa);

      return document.get().then((snapshot) => snapshot.data()!);
    } catch (e) {
      throw Exception('Failed to create empresa: $e');
    }
  }

  @override
  Future<void> updateEmpresa(
      EmpresaDataModel empresa) {
    return firestore
        .collection(
          CollectionsName.empresas.name,
        )
        .withConverter<EmpresaDataModel>(
          fromFirestore: (snapshot, _) =>
              EmpresaDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          empresa.uid,
        )
        .set(
          empresa,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<List<EmpresaDataModel>> getEmpresasStream() {
    return firestore
        .collection(CollectionsName.empresas.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .withConverter<EmpresaDataModel>(
          fromFirestore: (snapshot, _) =>
              EmpresaDataModel.fromJson(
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
Stream<List<EmpresaDataModel>> getEmpresasByUser(String userId) {
  return firestore
      .collection(CollectionsName.empresas.name)
      .where('userId', isEqualTo: userId) // Filtra por userId
      .orderBy('timestamp', descending: true)
      .limit(100)
      .withConverter<EmpresaDataModel>(
        fromFirestore: (snapshot, _) => EmpresaDataModel.fromJson(
          {
            ...snapshot.data()!,
            'uid': snapshot.id,
          },
        ),
        toFirestore: (post, _) => post.toJson(),
      )
      .snapshots()
      .map(
        (snapshot) => snapshot.docs.map((e) => e.data()).toList(),
      );
}


  @override
  Stream<EmpresaDataModel> getEmpresaById(
      String idEmpresa) {
    return firestore
        .collection(CollectionsName.empresas.name)
        .doc(idEmpresa)
        .withConverter<EmpresaDataModel>(
          fromFirestore: EmpresaDataModel.fromFirestore,
          toFirestore: (rol, _) => rol.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }
  
  @override
  Future<void> updateFileFactura({required String uid, String? file}) {
    return firestore
        .collection(CollectionsName.empresas.name)
        .doc(uid)
        .update(
      {
        'urlFileFacturaElectronica': file,
      },
    );
  }


  
}

final empresaDataSourceProvider = Provider(
  (ref) => _EmpresaDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
