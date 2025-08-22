import 'package:flutter/material.dart';

import '../../../domain/entity/rol.dart';

class RolGrid extends StatelessWidget {
  final List<Rol> roles;
  final String currentUserId;
  final bool isEdit;

  const RolGrid({
    super.key,
    required this.roles,
    required this.currentUserId,
    required this.isEdit,
  });

  @override
  Widget build(BuildContext context) {
    // Mapa de roles conocidos y sus íconos
    final Map<String, IconData> roleIcons = {
      'Admin': Icons.admin_panel_settings,
      'User': Icons.account_circle,
      'Security': Icons.security,
      'Employee': Icons.work,
      // Agrega más roles e íconos si es necesario
    };

    // Ícono predeterminado en caso de que el rol no esté en el mapa
    const IconData defaultIcon = Icons.person;

    // Obtenemos el ancho de la pantalla
    final screenWidth = MediaQuery.of(context).size.width;

    // Definimos cuántas columnas dependiendo del ancho de la pantalla
    int crossAxisCount;
    if (screenWidth >= 1200) {
      crossAxisCount = 4; // 4 columnas para pantallas grandes
    } else if (screenWidth >= 800) {
      crossAxisCount = 3; // 3 columnas para pantallas medianas
    } else {
      crossAxisCount = 2; // 2 columnas para pantallas pequeñas
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 1, // Proporción cuadrada para las tarjetas
      ),
      itemCount: roles.length,
      itemBuilder: (context, index) {
        final role = roles[index];

        // Determinar el ícono: si el rol existe en el mapa, usarlo; si no, usar el ícono predeterminado
        final IconData roleIcon = roleIcons[role.nombreRol] ?? defaultIcon;

        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                roleIcon, // Ícono asignado o predeterminado
                size: 48,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 8),
              Text(
                role.nombreRol, // Nombre del rol recibido
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        );
      },
    );
  }
}