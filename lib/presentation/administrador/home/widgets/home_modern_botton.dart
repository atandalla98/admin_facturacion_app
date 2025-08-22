import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';

class HomeModernButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed; // Permitir que sea nulo
  final Color color;

  const HomeModernButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: GestureDetector(
        onTap: onPressed, // Maneja null aquí
        child: Container(
          decoration: BoxDecoration(
            color: color, // Fondo del botón con el color recibido
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4), // Sombra en el color recibido
                blurRadius: 10,
                offset: const Offset(3, 6),
              ),
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(-3, -2),
              ),
            ],
            border: Border.all(
              color: color.withOpacity(0.8), // Borde basado en el color
              width: 1.5,
            ),
          ),
          padding: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.height * 0.02,
            horizontal: 20,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: ScreenSize.height(context) * 0.016,
              ),
            ),
          ),
        ),
      ),
    );
  }
}



class HomeModernButtonCancel extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const HomeModernButtonCancel({
    super.key,
    required this.label,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            color: color, // Fondo del botón con el color recibido
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4), // Sombra en el color recibido
                blurRadius: 10,
                offset: const Offset(3, 6),
              ),
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(-3, -2),
              ),
            ],
            border: Border.all(
              color: color.withOpacity(0.8), // Borde basado en el color
              width: 1.5,
            ),
          ),
          padding:  EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.02, horizontal: 20),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}