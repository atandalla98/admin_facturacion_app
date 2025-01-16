import 'package:flutter/material.dart';

class CardProfileSucursal extends StatelessWidget {
  final String nombre;
  final String direccion;
  final String ciudad;
  final String telefono;

  const CardProfileSucursal({
    super.key,
    required this.nombre,
    required this.direccion,
    required this.ciudad,
    required this.telefono,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [
              Theme.of(context)
                  .colorScheme
                  .primary
                  .withOpacity(0.15), // Color primario con baja opacidad
              Theme.of(context)
                  .colorScheme
                  .onPrimary
                  .withOpacity(0.1), // Color onPrimary con opacidad ligera
              Theme.of(context)
                  .colorScheme
                  .primary
                  .withOpacity(0.3), // Color primario con más opacidad
              Theme.of(context)
                  .colorScheme
                  .onPrimary
                  .withOpacity(0.2), // Color onPrimary más opaco
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              offset: const Offset(0, 6),
              blurRadius: 20,
              spreadRadius: -4,
            ),
            BoxShadow(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              offset: const Offset(0, -4),
              blurRadius: 15,
              spreadRadius: -2,
            ),
          ],
          // Efecto de borde con el color onPrimary
          border: Border.all(
            color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Card(
          color: Colors.transparent, // Fondo transparente para la card
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Sucursal',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Parte izquierda: Icono y nombre de la sucursal
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.business_rounded,
                            color: Theme.of(context).colorScheme.onSurface,
                            size: 36,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            nombre,
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 30), // Espacio entre columnas
                    // Parte derecha: Detalles de la sucursal
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildDetailRow(
                            Icons.location_on,
                            "Dirección",
                            direccion,
                            context,
                          ),
                          _buildDetailRow(
                            Icons.location_city,
                            "Ciudad",
                            ciudad,
                            context,
                          ),
                          _buildDetailRow(
                            Icons.phone,
                            "Teléfono",
                            telefono,
                            context,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String title,
    String value,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.5),
                      ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
