

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/rol_data_source.dart';
import '../interfaces/rol_interface.dart';
import '../models/user/user_rol.dart';

class _RolRepository implements RolRepository {
  const _RolRepository(
    this.contentDataSource,
  );
  final RolRepository contentDataSource;

  @override
  Future<RolDataModel?> createRol({
    required String idRol,
    required String nombreRol,
    required bool isEnabled,

  }) {
    return contentDataSource.createRol(  
      idRol: idRol,
      nombreRol: nombreRol,
      isEnabled : isEnabled
    );
  }
  
  @override
  Stream<List<RolDataModel>> getRolesStream() {
    return contentDataSource.getRolesStream();
  }
  
  @override
  Future<void> updateRol(RolDataModel rol) {
    return contentDataSource.updateRol(rol);
  }
  
  @override
  Stream<RolDataModel> getRolById(String idRol) {
    return contentDataSource.getRolById(idRol);
  }

  
}

final rolRepositoryProvider = Provider<RolRepository>(
  (ref) => _RolRepository(
    ref.watch(rolDataSourceProvider),
  ),
);
