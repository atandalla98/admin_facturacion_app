import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';

class CardFirmaAviso extends StatelessWidget {
  const CardFirmaAviso({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.theme.cardTheme.color,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month,
              size: 70,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '10/10/2024',
                    style: context.typography.headlineLarge
                        ?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Expiración de firma electrónica empresa !',
                    style: context.typography.headlineMedium
                        ?.copyWith(fontSize: 14),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
