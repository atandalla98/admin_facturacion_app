
import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              Lottie.asset(
                      'assets/animations/mobile-lottie.json',
                      width: 200,
                      height: 200,
                      repeat: true,
                    ),
              const SizedBox(height: 20),
              

              Text(
                'Bienvenido a Zero Fact',
                style: 
                context.typography.headlineLarge?.copyWith(fontSize: ScreenSize.height(context) * 0.02),
                // context.typography.headlineMedium?.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      );
  }
}
