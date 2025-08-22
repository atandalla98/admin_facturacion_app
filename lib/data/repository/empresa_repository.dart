import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/empresa_data_source.dart';
import '../interfaces/empresa_interface.dart';
import '../models/empresa/empresa.dart';

class _EmpresaRepository implements EmpresaRepository {
  const _EmpresaRepository(
    this.contentDataSource,
  );
  final EmpresaRepository contentDataSource;

  @override
  Future<EmpresaDataModel?> createEmpresa({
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
    required bool isEnabled,
  }) {
    return contentDataSource.createEmpresa(
      uid: uid,
      userId: userId,
      celular: celular,
      ciudad: ciudad,
      direccion: direccion,
      email: email,
      nombreComercial: nombreComercial,
      provincia: provincia,
      razonSocial: razonSocial,
      ruc: ruc,
      obligadoLlevarContabilidad: obligadoLlevarContabilidad,
      contribuyenteEspecial: contribuyenteEspecial,
      isEnabled: isEnabled,
    );
  }

  @override
  Stream<List<EmpresaDataModel>> getEmpresasStream() {
    return contentDataSource.getEmpresasStream();
  }

  @override
  Future<void> updateEmpresa(EmpresaDataModel rol) {
    return contentDataSource.updateEmpresa(rol);
  }

  @override
  Stream<EmpresaDataModel> getEmpresaById(String idEmpresa) {
    return contentDataSource.getEmpresaById(idEmpresa);
  }

  @override
  Stream<List<EmpresaDataModel>> getEmpresasByUser(String uid) {
    return contentDataSource.getEmpresasByUser(uid);
  }
  
  @override
  Future<void> updateFileFactura({required String uid, String? file}) {
    return contentDataSource.updateFileFactura(uid: uid, file: file);
  }
}

final empresaRepositoryProvider = Provider<EmpresaRepository>(
  (ref) => _EmpresaRepository(
    ref.watch(empresaDataSourceProvider),
  ),
);
