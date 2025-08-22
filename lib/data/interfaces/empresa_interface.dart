import '../models/empresa/empresa.dart';

abstract interface class EmpresaRepository {
  Stream<List<EmpresaDataModel>> getEmpresasStream();

  Stream<List<EmpresaDataModel>> getEmpresasByUser(String userId);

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
  });

  Future<void> updateEmpresa(EmpresaDataModel empresa);

  Stream<EmpresaDataModel> getEmpresaById(String uid);

  Future<void> updateFileFactura({
    required String uid,
    String? file,
  });


  //Stream<List<EmpresaDataModel>> getEmpresasByUser(String userId);
}
