import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/login_state.dart';
import '../state/tipo_usuario_state.dart';

class OTPScreen extends ConsumerStatefulWidget {
  const OTPScreen({super.key, required this.verificationId, required this.phoneNumber,});
  final String verificationId;
  final String phoneNumber;

  @override
  OTPScreenState createState() => OTPScreenState();
}

class OTPScreenState extends ConsumerState<OTPScreen> {
  final otpController = TextEditingController();

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    final tipoUsuario = ref.watch(tipoUsuarioLoginProvider);

    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Hemos enviado un código OTP a su teléfono. Por favor ingreselo.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 40),
          TextField(
            controller: otpController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
                fillColor: Colors.grey.withOpacity(0.25),
                filled: true,
                hintText: "Ingresa el Código OTP",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none)),
          ),
          const SizedBox(height: 20),
          isLoading
              ? const CircularProgressIndicator()
              : GestureDetector(
                  onTap: () async {
                    setState(() {
                      isLoading = true;
                    });

                    try {
                      if (tipoUsuario == TipoUsuarioLogin.nuevo) {
                        ref.read(loginStateProvider.notifier).loginWithPhone(otpController.text, widget.verificationId);
                      } else if (tipoUsuario == TipoUsuarioLogin.empleado) {
                        ref.read(loginStateProvider.notifier).loginWithPhoneEmpleado(widget.phoneNumber, otpController.text, widget.verificationId);
                      }
                      
                    } catch (e) {
                      log(e.toString());
                    }
                    setState(() {
                      isLoading = false;
                    });
                  },
                  child: Container(
                    height: 40,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        "Verificar",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    ));
  }
}
