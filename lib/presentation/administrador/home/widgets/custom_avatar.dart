import 'package:flutter/material.dart';

class CustomAvatar extends StatelessWidget {
  final String? firstName;
  final String? lastName;
  final double size; // Tamaño del avatar

  const CustomAvatar({
    Key? key,
    this.firstName,
    this.lastName,
    this.size = 50, // Valor por defecto
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lógica para obtener las iniciales
    String initials;

    if ((firstName?.isNotEmpty ?? false) || (lastName?.isNotEmpty ?? false)) {
      initials = '${firstName?.isNotEmpty == true ? firstName![0] : ''}'
          '${lastName?.isNotEmpty == true ? lastName![0] : ''}'.toUpperCase();
    } else {
      initials = 'AN'; // Si no hay firstName ni lastName, mostrar "AN"
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color.fromARGB(255, 214, 158, 94), // Color de fondo
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4, // Tamaño de la fuente relativo al tamaño del avatar
            color: Colors.white, // Color del texto
          ),
        ),
      ),
    );
  }
}
