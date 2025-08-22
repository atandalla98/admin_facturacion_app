

import '../models/cliente/identificacion_cliente.dart';

abstract interface class IdentificacionRepository {
  Stream<List<IdentificacionClienteDataModel>> getIdentificacionesStream();

  Future<IdentificacionClienteDataModel?> createIdentificacion({
    required String userId,
    required String idIdentificacion,
    required String identificacion,
    required String codigo,
    required bool isEnabled,
  
  });

  Future<void> updateIdentificacion(IdentificacionClienteDataModel identificacion);

  Stream<IdentificacionClienteDataModel> getIdentificacionById(String idIdentificacion);
}
