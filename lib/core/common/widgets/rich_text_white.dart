import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class RichTextWhiteWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const RichTextWhiteWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: context.typography.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: context.theme.colorScheme.onSurface), //
          ),
          const WidgetSpan(
            child: SizedBox(width: 8), // Controla el espacio horizontal
          ),
          TextSpan(
            text: subtitle,
            style: context.typography.bodyMedium?.copyWith(fontWeight: FontWeight.w300, color: context.theme.colorScheme.onSurface),
          ),
        ],
      ),
    );
  }
}
