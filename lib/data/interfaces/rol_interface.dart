

import '../models/user/user_rol.dart';

abstract interface class RolRepository {
  Stream<List<RolDataModel>> getRolesStream();

  Future<RolDataModel?> createRol({
    required String idRol,
    required String nombreRol,
    required bool isEnabled,
  
  });

  Future<void> updateRol(RolDataModel rol);

  Stream<RolDataModel> getRolById(String idRol);
}
