
import 'package:admin_facturacion_app/exceptions/app_exceptions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../shared/shared.dart';
import '../state/register_state.dart';
import '../widgets/user_pass_form.dart';
import '../widgets/welcome_text.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registerState = ref.watch(registerStateProvider);

    ref.listen(
      registerStateProvider,
      (prev, next) {
        if (next.hasError) {
          final error = next.error;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error is AppException ? error.message : 'An error occurred',
              ),
            ),
          );
        }
      },
    );

    return CommonPageScaffold(
      title: 'Registro',
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const WelcomeText(),
              GapWidgets.h48,
              if (registerState.isLoading)
                const FullLoaderScreen()
              else
                UserPassForm(
                  buttonLabel: 'Registrar',
                  onFormSubmit: (String email, String password) {
                    ref
                        .read(
                          registerStateProvider.notifier,
                        )
                        .registerWithEmailPassword(
                          email,
                          password,
                        );
                  },
                ),
              GapWidgets.h48,
            ],
          ),
        ),
      ),
    );
  }
}
