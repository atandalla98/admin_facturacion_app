import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserRoleNotifier extends StateNotifier<Map<String, dynamic>?> {
  UserRoleNotifier() : super(null) {
    _loadUserInfo();
  }

  // Cargar información del usuario desde SharedPreferences al iniciar el provider
  Future<void> _loadUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final userRole = prefs.getString('userRole');
    final email = prefs.getString('email');
    final isActivated = prefs.getBool('isActivated');
    final uid = prefs.getString('uid');

    state = {
      'userRole': userRole,
      'email': email,
      'isActivated': isActivated,
      'uid': uid,
    };
  }

  // Método para guardar el rol, email, activación y uid en SharedPreferences y en el estado
  Future<void> setUserInfo({
    required String role,
    required String email,
    required bool isActivated,
    required String uid,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userRole', role);
    await prefs.setString('email', email);
    await prefs.setBool('isActivated', isActivated);
    await prefs.setString('uid', uid);

    state = {
      'userRole': role,
      'email': email,
      'isActivated': isActivated,
      'uid': uid,
    };
  }

  // Método para limpiar toda la información almacenada cuando sea necesario
  Future<void> clearUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userRole');
    await prefs.remove('email');
    await prefs.remove('isActivated');
    await prefs.remove('uid');
    state = null;
  }
}

// Proveedor para la información del usuario
final userRoleProvider = StateNotifierProvider<UserRoleNotifier, Map<String, dynamic>?>(
  (ref) => UserRoleNotifier(),
);
