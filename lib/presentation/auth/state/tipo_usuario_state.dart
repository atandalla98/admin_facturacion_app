import 'package:flutter_riverpod/flutter_riverpod.dart';

// Enum para los tipos de usuario
enum TipoUsuarioLogin { nuevo, empleado, none }

// StateNotifier que gestiona el tipo de usuario
class UserTypeNotifier extends StateNotifier<TipoUsuarioLogin> {
  UserTypeNotifier() : super(TipoUsuarioLogin.none);

  void setTipoUsuario(TipoUsuarioLogin type) {
    state = type;
  }
}

// Provider para usar el UserTypeNotifier
final tipoUsuarioLoginProvider = StateNotifierProvider<UserTypeNotifier, TipoUsuarioLogin>(
  (ref) => UserTypeNotifier(),
);
