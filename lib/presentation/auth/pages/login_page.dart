import 'package:admin_facturacion_app/exceptions/app_exceptions.dart';
import 'package:admin_facturacion_app/presentation/auth/state/tipo_usuario_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../../core/core.dart';
import '../../../data/data.dart';
import '../../shared/shared.dart';
import '../state/login_state.dart';
import '../widgets/login_divider.dart';
import '../widgets/phone_login.dart';
import '../widgets/pos_qr_login.dart';
import '../widgets/social_login.dart';
import '../widgets/user_pass_form.dart';
import '../widgets/welcome_text.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginStateProvider);

    // in case of error show a snackbar
    ref.listen(
      loginStateProvider,
      (prev, next) {
        if (next.hasError) {
          final error = next.error;
          debugPrint('Error: $error');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error is AppFirebaseException
                    ? error.message
                    : 'Ops, algo paso con la aplicación!',
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        }
      },
    );

    return CommonPageScaffold(
      title: 'Facturacion APP',
      child: loginState.isLoading
          ? const FullLoaderScreen()
          : Center(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Lottie.asset(
                      'assets/animations/bee-lottie.json',
                      width: 200,
                      height: 200,
                      repeat: true,
                    ),
                    const WelcomeText(),
                    GapWidgets.h16,
                    UserPassForm(
                      buttonLabel: 'Iniciar Sesión',
                      onFormSubmit: (
                        String email,
                        String password,
                      ) async {
                        ref
                            .read(
                              loginStateProvider.notifier,
                            )
                            .loginWithEmailPassword(
                              email,
                              password,
                            );
                      },
                    ),
                    GapWidgets.h8,
                    const LoginDivider(),
                    GapWidgets.h8,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialLogin(
                          icon: ChateoDrawables.getGoogleIconDrawable(),
                          borderColor: ChateoColors.black,
                          onGooglePressed: () {
                            ref
                                .read(loginStateProvider.notifier)
                                .signInGoogle();
                          },
                        ),
                        const SizedBox(
                          width: 6,
                        ),
                        PhoneLogin(
                          icon: Icons.phone_rounded,
                          borderColor: ChateoColors.black,
                          onGooglePressed: () {
                            showCustomBottomSheet(context, ref);
                          },
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        PosQrLogin(
                          icon: Icons.point_of_sale_rounded,
                          borderColor: ChateoColors.black,
                          onGooglePressed: () {
                             AppRouter.go(
                                context,
                                RouterNames.posQrPage,
                              );
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Text('¿No tienes una cuenta?'),
                        TextButton(
                          onPressed: () {
                            AppRouter.go(
                              context,
                              RouterNames.registerPage,
                            );
                          },
                          child: Text(
                            'Regístrate',
                            style: context.typography.headlineMedium?.copyWith(
                                color: context.theme.colorScheme.primary,
                                fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        TextButton(
                          onPressed: () {
                            AppRouter.go(
                              context,
                              RouterNames.forgotPasswordPage,
                            );
                          },
                          child: Text(
                            'Has olvidado tu contraseña?',
                            style: context.typography.headlineMedium?.copyWith(
                                color: context.theme.colorScheme.primary,
                                fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

void showCustomBottomSheet(BuildContext context, WidgetRef ref) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    backgroundColor: context.theme.colorScheme.surface,
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Seleccione una opción',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: const Color.fromARGB(255, 20, 95, 149),
              ),
              onPressed: () {
                ref
                    .read(tipoUsuarioLoginProvider.notifier)
                    .setTipoUsuario(TipoUsuarioLogin.nuevo);
                Navigator.pop(context); // Cerrar el BottomSheet
                AppRouter.go(context, RouterNames.loginPhonePage);
              },
              child: const Text(
                'Nuevo Usuario',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: const Color.fromARGB(255, 69, 69, 69),
              ),
              onPressed: () {
                ref
                    .read(tipoUsuarioLoginProvider.notifier)
                    .setTipoUsuario(TipoUsuarioLogin.empleado);

                Navigator.pop(context); // Cerrar el BottomSheet
                AppRouter.go(context, RouterNames.loginPhonePage);
              },
              child: const Text(
                'Empleado',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
