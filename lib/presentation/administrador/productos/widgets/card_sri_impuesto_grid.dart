
import 'package:admin_facturacion_app/domain/entity/sri_impuesto.dart';
import 'package:flutter/material.dart';

import '../../../../core/core.dart';

class CardSRIImpuestoGrid extends StatelessWidget {
  final List<SRIImpuesto> sriImpuesto;
  final String currentUserId;
  final bool isEdit;

  const CardSRIImpuestoGrid({
    super.key,
    required this.sriImpuesto,
    required this.currentUserId,
    required this.isEdit,
  });

  @override
  Widget build(BuildContext context) {
    final gridConfig = GridConfig(); // Crearás esta clase a continuación

    return LayoutBuilder(
      builder: (context, constraints) {
        // Usar GridConfig para determinar el número de columnas
        final crossAxisCount = gridConfig.getGridColumns(constraints.maxWidth);

        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
            childAspectRatio: 0.80, // Ajustar la relación de aspecto
          ),
          itemCount: sriImpuesto.length,
          shrinkWrap: true, // Esto asegura que GridView no expanda indefinidamente.
          //physics: const NeverScrollableScrollPhysics(), // Desactiva el scroll interno.
          itemBuilder: (context, index) {
            return SRIImpuestoCard(
              isEdit: isEdit,
              currentUserId: currentUserId,
              sriImpuesto: sriImpuesto[index],
            );
          },
        );
      },
    );
  }
}


class SRIImpuestoCard extends StatelessWidget {
  final bool isEdit;
  final String currentUserId;
  final SRIImpuesto sriImpuesto;

  const SRIImpuestoCard({
    required this.isEdit,
    required this.currentUserId,
    required this.sriImpuesto,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Acción al presionar la card
        AppRouter.go(
                  context,
                  RouterNames.sriImpuestoPage,
                  pathParameters: {
                    'idImpuesto': sriImpuesto.uid,
                  },
                );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.calculate_rounded, size: 48, color: context.theme.iconTheme.color),
              const SizedBox(height: 8),
              Text(
                sriImpuesto.nombre,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),

            ],
          ),
        ),
      ),
    );
  }
}


class GridConfig {
  int getGridColumns(double screenWidth) {
    if (screenWidth > 1200) {
      return 4; // Pantallas grandes, 4 columnas
    } else if (screenWidth > 800) {
      return 3; // Pantallas medianas, 3 columnas
    } else if (screenWidth > 600) {
      return 2; // Pantallas pequeñas, 2 columnas
    } else {
      return 2; // Pantallas muy pequeñas, 1 columna
    }
  }
}
