import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';

import '../entity/empresa.dart';
import '../entity/entity.dart';
import '../logics/helpers.dart';

abstract interface class EmpresasUseCase {
  Stream<List<Empresa>> getEmpresasStream();
  Future<void> createEmpresa(EmpresaDataModel empresa);
  Future<void> editEmpresa(EmpresaDataModel empresa);
  Stream<Empresa> getEmpresaById(String idEmpresa);
  Stream<List<Empresa>> getEmpresasByUser();

  Future<void> updateFacturaElectronica({
    required String uid,
    required String filePath,
    required FileTypeFactura type,
  });
  Stream<double> getUploadProgressFactura({
    required String uid,
    required String filePath,
    required FileTypeFactura type,
  });
}

class _EmpresasUseCase implements EmpresasUseCase {
  _EmpresasUseCase(
      this._authRepository, this._empresaRepository, this._storageRepository);

  final AuthRepository _authRepository;
  final EmpresaRepository _empresaRepository;
  final StorageRepository _storageRepository;

  @override
  Future<void> createEmpresa(EmpresaDataModel empresa) async {
    final user = _authRepository.currentUser;

    await _empresaRepository.createEmpresa(
      uid: '',
      userId: user.uid,
      celular: empresa.celular,
      ciudad: empresa.ciudad,
      direccion: empresa.direccion,
      email: empresa.email,
      nombreComercial: empresa.nombreComercial,
      provincia: empresa.provincia,
      razonSocial: empresa.razonSocial,
      ruc: empresa.ruc,
      obligadoLlevarContabilidad: empresa.obligadoLlevarContabilidad,
      contribuyenteEspecial: empresa.contribuyenteEspecial,
      isEnabled: empresa.isEnabled,
    );
  }

  @override
  Future<void> editEmpresa(EmpresaDataModel empresa) {
    return _empresaRepository.updateEmpresa(empresa);
  }

  @override
  Stream<List<Empresa>> getEmpresasStream() async* {
    try {
      final empresasStream = _empresaRepository.getEmpresasStream().map(
            (event) => event
                .map(
                  (empresaDataModel) => Empresa.fromDataModel(empresaDataModel),
                )
                .toList(),
          );
      yield* empresasStream;
    } catch (e) {
      throw Exception('Error al obtener las empresas: $e');
    }
  }

  @override
  Stream<Empresa> getEmpresaById(String idEmpresa) {
    return _empresaRepository.getEmpresaById(idEmpresa).map(
          (empresa) => Empresa.fromDataModel(empresa),
        );
  }

  @override
  Stream<List<Empresa>> getEmpresasByUser() async* {
    try {
      final user = _authRepository.currentUser;

      final empresasStream = _empresaRepository.getEmpresasByUser(user.uid).map(
            (event) => event
                .map(
                  (empresaDataModel) => Empresa.fromDataModel(empresaDataModel),
                )
                .toList(),
          );
      yield* empresasStream;
    } catch (e) {
      throw Exception('Error al obtener las empresas: $e');
    }
  }

  @override
  Stream<double> getUploadProgressFactura(
      {required String uid,
      required String filePath,
      required FileTypeFactura type}) {
    final file = File(filePath);
    final storagePath = Helpers.getStoragePathFileFactura(uid, file, type);
    return _storageRepository.uploadProgress(storagePath);
  }

  @override
  Future<void> updateFacturaElectronica(
      {required String uid,
      required String filePath,
      required FileTypeFactura type}) async {
    final file = File(filePath);
    final storagePath = Helpers.getStoragePathFileFactura(uid, file, type);

    final uploadFuture = _storageRepository.uploadFile(storagePath, file);

    final downloadUrl = await uploadFuture;

    switch (type) {
      case FileTypeFactura.file:
        await _empresaRepository.updateFileFactura(
          uid: uid,
          file: downloadUrl,
        );

        break;
    }
  }

//  @override
//   Future<List<Empresa>> getEmpresasByUser(String userId) async* {
//      try {
//       final empresasStream = _empresaRepository.getEmpresasByUser(userId).map(
//         (event) => event
//             .map(
//               (empresaDataModel) => Empresa.fromDataModel(empresaDataModel),
//             )
//             .toList(),
//       );
//       yield* empresasStream;
//     } catch (e) {
//       throw Exception('Error al obtener las empresas: $e');
//     }
//   }
}

// 3- Create a provider
final empresasUseCaseProvider = Provider<EmpresasUseCase>(
  (ref) => _EmpresasUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(empresaRepositoryProvider),
    ref.watch(storageRepositoryProvider),
  ),
);
