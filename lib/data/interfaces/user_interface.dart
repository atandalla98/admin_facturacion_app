import 'package:admin_facturacion_app/data/models/cliente/cliente.dart';

import '../models/user/userinfo.dart';

abstract interface class UserRepository {
  Stream<UserInfoDataModel> getExtraUserInfo(String uid);
  Stream<List<UserInfoDataModel>> getUsersStream();

  Future<void> createUser(UserInfoDataModel user);

  Future<UserInfoDataModel?> createUserGeneral({
    required String uid,
    required String firstName,
    required String lastName,
    required String bio,
    required String email,
    required String celular,
    required String cedulaRuc,    
    required String idRol,
    required bool isActivated

  });
  
  Future<List<ClienteDataModel>> getUserClientes(String uid);
  
  Future<List<UserInfoDataModel>> searchUsers();

  Future<void> editUserProfile({
    required String uid,
    required String firstName,
    required String lastName,
    required String bio,
    required String email,
    required String celular,
    required String cedulaRuc,    
    required String idRol,

  });
  
  Future<void> updateUserDeviceToken(String uid, String token);

  Future<void> updateEmail(String uid, String email);

  Future<void> updatePhone(String uid, String phone);
  
  Future<void> updateAvatarImage({
    required String uid,
    String? photoUrl,
  });

  Future<void> updateCoverImage({
    required String uid,
    String? coverImageUrl,
  });

  Future<void> updateRolUser({
    required String uid,
    String? idRol,
  });

  Future<void> updateUserActivation({
    required String email
  });

  Future<String> getUserRoleId(String uid);

  Stream<UserInfoDataModel> getUserByEmail(String email);

}
