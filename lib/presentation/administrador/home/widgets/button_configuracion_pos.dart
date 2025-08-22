import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonConfiguracionPos extends StatefulWidget {
  const ButtonConfiguracionPos({super.key});

  @override
  ButtonConfiguracionPosState createState() => ButtonConfiguracionPosState();
}

class ButtonConfiguracionPosState extends State<ButtonConfiguracionPos> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GestureDetector(
        onTapDown: (_) {
          setState(() {
            isPressed = true;
          });
        },
        onTapUp: (_) {
          setState(() {
            isPressed = false;
          });
          Future.delayed(const Duration(milliseconds: 100), () {
            AppRouter.go(
              context,
              RouterNames.puntosEmisionPage, 
            );
          });
        },
        onTapCancel: () {
          setState(() {
            isPressed = false;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: isPressed
              ? (Matrix4.identity()..scale(0.95))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [context.theme.colorScheme.primary, context.theme.colorScheme.primary,],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.point_of_sale, // Ícono de referencia al Modo POS
                color: Colors.white,
                size: 18,
              ),
              SizedBox(width: 8), // Espaciado entre ícono y texto
              Text(
                'Configuración POS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
