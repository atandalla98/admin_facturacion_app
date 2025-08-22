import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import '../entity/rol.dart';

abstract interface class RolesUseCase{
  Stream<List<Rol>> getRolesStream();
  Future<void> createRol(RolDataModel rol);
  Future<void> editRol(RolDataModel rol);
  Stream<Rol> getRolById(String idRol);
}

class _RolesUseCase implements RolesUseCase {
  _RolesUseCase(
      this._authRepository, this._rolRepository);

  final AuthRepository _authRepository;
  final RolRepository _rolRepository;

  @override
  Future<void> createRol(
      RolDataModel rol) async {
    final user = _authRepository.currentUser;

    await _rolRepository.createRol(
      idRol: user.uid,
      nombreRol: rol.nombreRol,
      isEnabled: rol.isEnabled);
  }

  @override
  Future<void> editRol(RolDataModel rol) {
    return _rolRepository.updateRol(rol);
  }

  @override
  Stream<List<Rol>> getRolesStream() async* {
     try {
      final identificacionesStream = _rolRepository.getRolesStream().map(
        (event) => event
            .map(
              (rolDataModel) => Rol.fromDataModel(rolDataModel),
            )
            .toList(),
      );
      yield* identificacionesStream;
    } catch (e) {
      throw Exception('Error al obtener las identificaciones: $e');
    }
  }
  
  @override
  Stream<Rol> getRolById(String idRol) {
    return _rolRepository.getRolById(idRol).map(
          (rol) => Rol.fromDataModel(rol),
        );
  }

}

// 3- Create a provider
final rolesUseCaseProvider = Provider<RolesUseCase>(
  (ref) => _RolesUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(rolRepositoryProvider),
  ),
);
