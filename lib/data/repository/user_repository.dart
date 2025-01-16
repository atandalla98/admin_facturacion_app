import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/user_data_source.dart';
import '../interfaces/user_interface.dart';
import '../models/cliente/cliente.dart';
import '../models/user/userinfo.dart';

class _UserRepository implements UserRepository {
  const _UserRepository({
    required this.databaseDataSource,
  });

  final UserRepository databaseDataSource;

  @override
  Stream<UserInfoDataModel> getExtraUserInfo(String uid) {
    return databaseDataSource.getExtraUserInfo(uid);
  }

  @override
  Future<List<ClienteDataModel>> getUserClientes(String uid) {
    return databaseDataSource.getUserClientes(uid);
  }

  @override
  Future<void> createUser(UserInfoDataModel user) {
    return databaseDataSource.createUser(user);
  }

  @override
  Future<List<UserInfoDataModel>> searchUsers() {
    return databaseDataSource.searchUsers();
  }

  @override
  Future<void> editUserProfile({
    required String uid,
    required String firstName,
    required String lastName,
    required String bio,
    required String email,
    required String celular,
    required String cedulaRuc,
    required String idRol,
  }) {
    return databaseDataSource.editUserProfile(
        uid: uid,
        firstName: firstName,
        lastName: lastName,
        bio: bio,
        email: email,
        celular: celular,
        cedulaRuc: cedulaRuc,
        idRol: idRol,);
  }

  @override
  Future<void> updateUserDeviceToken(String uid, String token) {
    return databaseDataSource.updateUserDeviceToken(uid, token);
  }

  @override
  Future<void> updateAvatarImage({required String uid, String? photoUrl}) {
    return databaseDataSource.updateAvatarImage(uid: uid, photoUrl: photoUrl);
  }

  @override
  Future<void> updateCoverImage({required String uid, String? coverImageUrl}) {
    return databaseDataSource.updateCoverImage(
      uid: uid,
      coverImageUrl: coverImageUrl,
    );
  }

  @override
  Stream<List<UserInfoDataModel>> getUsersStream() {
    return databaseDataSource.getUsersStream();
  }

  @override
  Future<void> updateRolUser({required String uid, String? idRol}) {
    return databaseDataSource.updateRolUser(uid: uid, idRol: idRol);
  }

  @override
  Future<void> updateEmail(String uid, String email) {
    return databaseDataSource.updateEmail(uid, email);
  }

  @override
  Future<String> getUserRoleId(String uid) {
    return databaseDataSource.getUserRoleId(uid);
  }

  @override
  Future<UserInfoDataModel?> createUserGeneral(
      {required String uid,
      required String firstName,
      required String lastName,
      required String bio,
      required String email,
      required String celular,
      required String cedulaRuc,
      required String idRol,     
      required bool isActivated, 
      }) {
    return databaseDataSource.createUserGeneral(  
      uid: uid,
      bio: bio,
      cedulaRuc: cedulaRuc,
      celular: celular,
      email: email,
      firstName: firstName,
      lastName: lastName,
      idRol: idRol,
      isActivated: isActivated
    );
  }
  
  @override
  Stream<UserInfoDataModel> getUserByEmail(String email) {
   return databaseDataSource.getUserByEmail(email);
  }
  
  @override
  Future<void> updateUserActivation({required String email}) {
    return databaseDataSource.updateUserActivation(email: email);
  }
  
  @override
  Future<void> updatePhone(String uid, String phone) {
    return databaseDataSource.updatePhone(uid, phone);
  }
}

final userRepositoryProvider = Provider<UserRepository>(
  (ref) => _UserRepository(
    databaseDataSource: ref.watch(userDataSourceProvider),
  ),
);
