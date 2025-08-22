import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../facturacion/home_facturacion.dart';
import '../../facturacion/widgets/visual_title_animate.dart';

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
              width: 300,
              height: 300,
              repeat: true,
            ),
            const SizedBox(height: 20),

            VisualView(label: "Bienvenido a Ticketron", size: ScreenSize.height(context) * 0.025),
            
            // Text(
            //   'Bienvenido a Zero Fact',
            //   style:
            //   context.typography.headlineLarge?.copyWith(fontSize: ScreenSize.height(context) * 0.025),
            //   // context.typography.headlineMedium?.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
            // ),
          ],
        ),
      ),
    );
  }
}
