
import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';

import 'package:shared_preferences/shared_preferences.dart';

class UserPassForm extends ConsumerStatefulWidget with EmailPassValidators {
  UserPassForm({
    super.key,
    required this.buttonLabel,
    required this.onFormSubmit,
  });

  final String buttonLabel;
  final Function(String, String) onFormSubmit;

  @override
  ConsumerState<UserPassForm> createState() => _UserPassFormState();
}

class _UserPassFormState extends ConsumerState<UserPassForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    final loginForm = ref.read(loginFormProvider);
    _emailController = TextEditingController(text: loginForm.email);
    _passwordController = TextEditingController(text: loginForm.password);

    // Listeners to update the provider state
    _emailController.addListener(() {
      ref.read(loginFormProvider.notifier).updateEmail(_emailController.text);
    });
    _passwordController.addListener(() {
      ref.read(loginFormProvider.notifier).updatePassword(_passwordController.text);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          AppTextFormField(
            keyboardType: TextInputType.emailAddress,
            fieldController: _emailController,
            fieldValidator: widget.validateEmail,
            label: 'Email',
          ),
          GapWidgets.h8,
          AppTextFormField(
            keyboardType: TextInputType.text,
            fieldController: _passwordController,
            fieldValidator: widget.validatePassword,
            obscureText: true,
            label: 'Password',
          ),
          GapWidgets.h24,
          HighlightButton(
            text: widget.buttonLabel,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final email = _emailController.text;
                final password = _passwordController.text;
                widget.onFormSubmit(email, password);
              }
            },
          ),
        ],
      ),
    );
  }
}


class LoginFormState {
  final String email;
  final String password;

  LoginFormState({this.email = '', this.password = ''});

  LoginFormState copyWith({String? email, String? password}) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  LoginFormNotifier() : super(LoginFormState());

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updatePassword(String password) {
    state = state.copyWith(password: password);
  }

  void reset() {
    state = LoginFormState(); // Reset the form state
  }
}

final loginFormProvider = StateNotifierProvider<LoginFormNotifier, LoginFormState>(
  (ref) => LoginFormNotifier(),
);
