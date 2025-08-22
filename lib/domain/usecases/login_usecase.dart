import 'package:admin_facturacion_app/data/data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../presentation/administrador/home/state/user_rol_state.dart';

// 1- First abstract the class
abstract interface class LoginUserCase {
  Future<bool> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<bool> loginWithPhone(
      {required String verificationId, required String smsCode});
  Future<bool> loginWithPhoneEmpleado(
      {required String phoneNumber,
      required String verificationId,
      required String smsCode});

  Future<bool> loginWithGoogle();
  Future<bool> loginWithApple();
  Future<bool> loginAnonymous();
}

// 2- Implement the class
class _LoginUserCase implements LoginUserCase {
  _LoginUserCase(
    this._authRepository,
    this._notificationRepository,
    this._userRepository,
    this._userRoleNotifier,
  );

  final AuthRepository _authRepository;
  final NotificationRepository _notificationRepository;
  final UserRepository _userRepository;
  final UserRoleNotifier _userRoleNotifier;

  @override
  Future<bool> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final user = await _authRepository.loginWithEmailPassword(
      email: email,
      password: password,
    );
    final isUserLoggedIn = user.email != null;

    if (isUserLoggedIn) {
      await _cacheUserRole(user.uid); // Almacena el rol en cache
      await requestPermission(user);
    }

    return isUserLoggedIn;
  }

  // Método para guardar el rol en cache usando el notifier
  Future<void> _cacheUserRole(String userId) async {
    // final idRol = await _userRepository.getUserRoleId(userId);
    const idRol = 'Admin';
    // final roleStream = _rolRepository.getRolById(idRol);
    //await _userRoleNotifier.setUserInfo(role: idRol); // Guardar rol usando notifier
  }

  @override
  Future<bool> loginWithGoogle() async {
    final user = await _authRepository.loginWithGoogle();
    final isUserLoggedIn = user.email != null;

    if (isUserLoggedIn) {
      await _cacheUserRole(user.uid); // Almacena el rol en cache
      await requestPermissionGoogle(user, user.email);
    }

    return isUserLoggedIn;
  }

  @override
  Future<bool> loginWithPhone(
      {required String verificationId, required String smsCode}) async {
    final user = await _authRepository.loginWithPhone(
        verificationId: verificationId, smsCode: smsCode);
    final isUserLoggedIn = user.phoneNumber != null;

    if (isUserLoggedIn) {
      await _cacheUserRole(user.uid);
      await requestPermissionPhone(user, user.phoneNumber);
    }

    return isUserLoggedIn;
  }

  @override
  Future<bool> loginWithPhoneEmpleado(
      {required String phoneNumber,
      required String verificationId,
      required String smsCode}) async {
    final user = await _authRepository.loginWithPhoneEmpleado(
        phoneNumber: phoneNumber,
        verificationId: verificationId,
        smsCode: smsCode);
    final isUserLoggedIn = user.phoneNumber != null;

    if (isUserLoggedIn) {
      await _cacheUserRole(user.uid);
      await requestPermissionPhone(user, user.phoneNumber);
    }

    return isUserLoggedIn;
  }

  @override
  loginWithApple() async {
    final user = await _authRepository.loginWithApple();
    final isUserLoggedIn = user.email != null;
    requestPermission(user);
    return isUserLoggedIn;
  }

    @override
  loginAnonymous() async {
    // final currentUser = _authRepository.currentUser;
    final user = await _authRepository.loginAnonymously();
    final isUserLoggedIn = user.uid != null;
    if (isUserLoggedIn) {
      await requestPermissionAnonymous(user);
    }

    return isUserLoggedIn;
  }


  Future<void> requestPermission(user) async {
    if (user.uid == null) return;
    await _notificationRepository.requestPermission();
    final token = await _notificationRepository.token;

    if (token != null) {
      await _userRepository.updateUserDeviceToken(user.uid, token);
    }
  }


    Future<void> requestPermissionAnonymous(user) async {
    if (user.uid == null) return;
    await _notificationRepository.requestPermission();
    final token = await _notificationRepository.token;

    if (token != null) {
      await _userRepository.updateUserDeviceToken(user.uid, token);
      await _userRepository.updateRolUser(uid: user.uid, idRol: 'Anonimo');
    }
  }

  Future<void> requestPermissionPhone(user, phone) async {
    if (user.uid == null) return;
    await _notificationRepository.requestPermission();
    final token = await _notificationRepository.token;
    if (token != null) {
      await _userRepository.updatePhone(user.uid, phone);
    }
  }

  Future<void> requestPermissionGoogle(user, email) async {
    if (user.uid == null) return;
    await _notificationRepository.requestPermission();
    final token = await _notificationRepository.token;

    if (token != null) {
      await _userRepository.updateEmail(user.uid, email);
      //await _userRepository.updateUserDeviceToken(user.uid, token);
    }
  }
}

// 3- Create a provider
final loginUseCaseProvider = Provider<LoginUserCase>(
  (ref) => _LoginUserCase(
      ref.watch(authRepositoryProvider),
      ref.watch(notificationRepositoryProvider),
      ref.watch(userRepositoryProvider),
      ref.watch(userRoleProvider.notifier)),
);
