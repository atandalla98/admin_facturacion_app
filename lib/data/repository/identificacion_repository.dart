import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data.dart';
import '../data/identificacion_data_source.dart';

class _IdentificacionRepository implements IdentificacionRepository {
  const _IdentificacionRepository(
    this.contentDataSource,
  );
  final IdentificacionRepository contentDataSource;

  @override
  Future<IdentificacionClienteDataModel?> createIdentificacion({
    required String userId,
    required String idIdentificacion,
    required String identificacion,
    required String codigo,
    required bool isEnabled,

  }) {
    return contentDataSource.createIdentificacion(  
      userId: userId,   
      idIdentificacion: idIdentificacion,
      identificacion: identificacion, 
      codigo: codigo,
      isEnabled: isEnabled,
    );
  }
  
  @override
  Stream<List<IdentificacionClienteDataModel>> getIdentificacionesStream() {
    return contentDataSource.getIdentificacionesStream();
  }
  
  @override
  Future<void> updateIdentificacion(IdentificacionClienteDataModel identificacion) {
    return contentDataSource.updateIdentificacion(identificacion);
  }
  
  @override
  Stream<IdentificacionClienteDataModel> getIdentificacionById(String idIdentificacion) {
    return contentDataSource.getIdentificacionById(idIdentificacion);
  }

  
}

final identificacionRepositoryProvider = Provider<IdentificacionRepository>(
  (ref) => _IdentificacionRepository(
    ref.watch(identificacionDataSourceProvider),
  ),
);
