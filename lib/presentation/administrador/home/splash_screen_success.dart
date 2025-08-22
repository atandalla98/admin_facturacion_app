
import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class SplashScreenSuccess extends StatelessWidget {
  final VoidCallback onComplete;
  const SplashScreenSuccess({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3),
        onComplete); // Cambiar al estado original después de 3 segundos
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animations/bee-lottie2.json',
              width: 200,
              height: 200,
              repeat: true,
            ),
            const SizedBox(height: 20),
            // Padding(
            //   padding: const EdgeInsets.all(20.0),
            //   child: Text('No te apures, estoy regresando al inicio',
            //       textAlign: TextAlign.center,
            //       style: context.typography.headlineMedium
            //           ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700)
            //       // context.typography.headlineMedium?.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
            //       ),
            // ),
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 20.0,
              ),
              child: AnimatedTextKit(
                pause: Duration(milliseconds: 1000),
                animatedTexts: [
                  WavyAnimatedText('Espérame amigo', textStyle: context.typography.bodyMedium?.copyWith(fontSize: 14)),
                  WavyAnimatedText('estoy regresando al inicio', textStyle: context.typography.bodyMedium?.copyWith(fontSize: 14)),
                ],
                isRepeatingAnimation: true,
                onTap: () {
                  print("Tap Event");
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
