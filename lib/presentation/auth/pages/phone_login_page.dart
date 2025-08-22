
import 'dart:developer';

import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/presentation/shared/shared.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'otp_page.dart';

class PhoneLoginPage extends ConsumerStatefulWidget {
  const PhoneLoginPage({super.key});

  @override
  PhoneLoginPageState createState() => PhoneLoginPageState();
}

class PhoneLoginPageState extends ConsumerState<PhoneLoginPage> {
  final phoneController = TextEditingController();
  bool isloading = false;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void login() async {
    String rawPhoneNumber = phoneController.text.trim();
    
    // Validar que el campo no esté vacío
    if (rawPhoneNumber.isEmpty) {
      
      showErrorMessage(context, "El número de teléfono no puede estar vacío.");
      return;
    }

    // Validar formato (solo 9 dígitos y no empieza con 0)
   if (!RegExp(r'^[0-9]{10}$').hasMatch(rawPhoneNumber)) {
    showErrorMessage(context, "Por favor, ingresa un número de teléfono válido (10 dígitos).");
    return;
  }

    String formattedPhoneNumber = "+593$rawPhoneNumber";

    // Remover el '0' inicial y agregar el prefijo internacional +593
    String phoneNumber = "+593${rawPhoneNumber.substring(1)}";

    setState(() {
      isloading = true;
    });

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        
        phoneNumber: formattedPhoneNumber,
        verificationCompleted: (phoneAuthCredential) {
          log('Verificación completada automáticamente.');
        },
        verificationFailed: (error) {
          log(error.toString());
          showErrorMessage(context, "Error: ${error.message}");
        },
        codeSent: (verificationId, forceResendingToken) {
          setState(() {
            isloading = false;
          });
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OTPScreen(phoneNumber: phoneNumber, verificationId: verificationId),
            ),
          );
        },
        codeAutoRetrievalTimeout: (verificationId) {
          log("Tiempo de espera agotado para la recuperación automática del código.");
        },
      );
    } catch (e) {
      log(e.toString());
      showErrorMessage(context, "Se produjo un error al intentar iniciar sesión.");
    } finally {
      setState(() {
        isloading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {               

    return 
    GestureDetector(
      onTap: () {
          FocusScope.of(context).unfocus();
        },
      child: CommonPageScaffold(
        title: 'Iniciar Sesión',
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Autenticación por SMS",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    
                    margin: const EdgeInsets.only( bottom: 18),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/icons/icon_ecuador.png', 
                          width: 30,
                          height: 30,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "+593",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      controller: phoneController,
                      maxLength: 10,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly, // Solo dígitos
                        
                      ],
                      decoration: InputDecoration(
                        fillColor: Colors.grey.withOpacity(0.25),
                        filled: true,
                        hintText: "Ingresa tu número",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              isloading
                  ? const CircularProgressIndicator()
                  : GestureDetector(
                      onTap: () => login(),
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
                            "Ingresar",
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
        ),
      
      ),
    );
  }
}
