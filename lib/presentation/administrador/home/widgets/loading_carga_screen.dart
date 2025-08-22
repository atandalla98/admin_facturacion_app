import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingCargaScreen extends StatelessWidget {
  const LoadingCargaScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.5), // Fondo oscuro y transparente
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Asegúrate de tener el asset en tu proyecto y declarado en pubspec.yaml
              Lottie.asset(
                'assets/lottie/loading.json',
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 20),
              const Text(
                'Cargando, espera un momento...',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
