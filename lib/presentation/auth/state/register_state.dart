import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/profile/state/profile_state.dart';

final registerStateProvider = AsyncNotifierProvider<RegisterState, bool>(
  () {
    return RegisterState();
  },
);

class RegisterState extends AsyncNotifier<bool> {
  get _registerUseCase => ref.read(registerUseCaseProvider);
  get _signOutUseCase => ref.read(signOutProvider.future);

  @override
  bool build() => false;

  registerWithEmailPassword(
    String email,
    String password,
  ) async {
    state = const AsyncValue.loading();
     try {
      // Primero, cerramos sesión del usuario actual (si está autenticado)
      await _signOutUseCase;

      // Luego procedemos con el registro del nuevo usuario
      state = await AsyncValue.guard(() async {
        final success = await _registerUseCase.registerWithEmailPassword(
          email: email,
          password: password,
        );
        return success;
      });
    } catch (e) {
      // Si hay algún error en el proceso de cierre de sesión o registro, se captura aquí
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
