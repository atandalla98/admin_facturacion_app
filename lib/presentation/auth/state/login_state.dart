import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginStateProvider = AsyncNotifierProvider<LoginState, bool>(
  () {
    return LoginState();
  },
);

class LoginState extends AsyncNotifier<bool> {
  @override
  bool build() => false;

  loginWithEmailPassword(
    String email,
    String password,
  ) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return ref
          .watch(
            loginUseCaseProvider,
          )
          .loginWithEmailPassword(
            email: email,
            password: password,
          );
    });
  }

  Future<bool> loginWithPhone(
    String smsCode,
    String verificationId,
  ) async {
    try {
      state = const AsyncValue.loading();
      final result = await ref
          .watch(
            loginUseCaseProvider,
          )
          .loginWithPhone(
            verificationId: verificationId,
            smsCode: smsCode,
          );
      state = AsyncValue.data(result);
      return result;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }

  Future<bool> loginWithPhoneEmpleado(
    String phoneNumber,
    String smsCode,
    String verificationId,
  ) async {
    try {
      state = const AsyncValue.loading();
      final result = await ref
          .watch(
            loginUseCaseProvider,
          )
          .loginWithPhoneEmpleado(
            phoneNumber: phoneNumber,
            verificationId: verificationId,
            smsCode: smsCode,
          );
      state = AsyncValue.data(result);
      return result;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }


  Future<bool> signInGoogle() async {
    try {
      state = const AsyncValue.loading();
      final result = await ref.watch(loginUseCaseProvider).loginWithGoogle();
      state = AsyncValue.data(result);
      return result;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }


   Future<bool> loginWithAnonymous() async {
    try {
      state = const AsyncValue.loading();
      final result = await ref.watch(loginUseCaseProvider).loginAnonymous();
      state = AsyncValue.data(result);
      return result;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }
  // Future<bool>signInGoogle() async {
  //   state = const AsyncValue.loading();
  //   state = await AsyncValue.guard(() {
  //     return ref
  //         .watch(
  //           loginUseCaseProvider,
  //         )
  //         .loginWithGoogle();
  //   });
  // }

  signInApple() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return ref
          .watch(
            loginUseCaseProvider,
          )
          .loginWithApple();
    });
  }
}
