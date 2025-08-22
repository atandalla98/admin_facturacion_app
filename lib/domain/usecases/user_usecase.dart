import 'package:admin_facturacion_app/data/data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entity/cliente.dart';
import '../entity/user.dart';

abstract interface class UserUseCase {
  Future<void> createUser(UserInfoDataModel user);

  Stream<AppUser> getUserInfo(String uid);
  Future<List<Cliente>> getUserClientes(String uid);
  Stream<AppUser> getCurrentUserInfo();
  Future<void> signOut();
  Stream<List<AppUser>> getUsersStream();
  Future<void> updateRoleUser({
    required String uid,
    required String idRol,
  });
}

class _UserUseCase implements UserUseCase {
  const _UserUseCase(
    this._authRepository,
    this._userRepository,
  );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  @override
  Stream<AppUser> getUserInfo(String uid) {
    return _userRepository
        .getExtraUserInfo(
          uid,
        )
        .map(
          (userDataModel) => AppUser.fromUserInfoDataModel(userDataModel),
        );
  }

  @override
  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  @override
  Future<List<Cliente>> getUserClientes(String uid) {
    return _userRepository
        .getUserClientes(
          uid,
        )
        .then(
          (posts) => posts
              .map(
                (post) => Cliente.fromDataModel(post),
              )
              .toList(),
        );
  }

  @override

  Stream<AppUser> getCurrentUserInfo() {
    final user = _authRepository.currentUser;
    return getUserInfo(user.uid);
  }

  @override
  Stream<List<AppUser>> getUsersStream() async* {
    try {
      final facturasStream = _userRepository.getUsersStream().map(
            (event) => event
                .map(
                  (facturaDataModel) =>
                      AppUser.fromUserInfoDataModel(facturaDataModel),
                )
                .toList(),
          );
      yield* facturasStream;
    } catch (e) {
      throw Exception('Error al obtener los usuarios: $e');
    }
  }

  @override
  Future<void> updateRoleUser({required String uid, required String idRol}) {
    return _userRepository.updateRolUser(uid: uid, idRol: idRol);
  }

  @override
  Future<void> createUser(UserInfoDataModel user) async {
    await _userRepository.createUserGeneral(
        bio: user.bio ?? '',
        cedulaRuc: user.cedulaRuc!,
        celular: user.celular!,
        email: user.email!,
        firstName: user.firstName!,        
        idRol: user.idRol!,
        lastName: user.lastName!,
        isActivated: user.isActivated!,
        uid: user.uid);
  }
}

// 3- Create a provider
final userUseCaseProvider = Provider<UserUseCase>(
  (ref) => _UserUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(userRepositoryProvider),
  ),
);
