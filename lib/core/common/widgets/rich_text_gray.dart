import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class RichTextGrayWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const RichTextGrayWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
       text: TextSpan(
          text: '$title: ',
          style: context.typography.headlineMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.grey, // Color más claro para la etiqueta
          ),
          children: [
            TextSpan(
              text: subtitle,
              style: context.typography.bodyMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.white70, // Texto con menor contraste para el valor
              ),
            ),
          ],
        ),
    );
  }
}