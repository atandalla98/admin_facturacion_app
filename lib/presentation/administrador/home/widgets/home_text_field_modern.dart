import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ModernTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final TextInputType? keyboardType;
  final FocusNode? focusNode; // Nuevo parámetro para el FocusNode

  const ModernTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.inputFormatters,
    this.maxLength,
    this.keyboardType,
    this.focusNode, // Inicializa el FocusNode
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: ScreenSize.height(context) * 0.015,
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode, // Asigna el FocusNode al TextField
        style: context.typography.headlineMedium?.copyWith(
          color: context.theme.colorScheme.onSurface,
          fontSize: ScreenSize.width(context) * 0.04,
        ),
        cursorColor: context.theme.colorScheme.primary,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: context.typography.headlineMedium?.copyWith(
              fontSize: ScreenSize.width(context) * 0.03,
              color: context.theme.colorScheme.onSurface),
        ),
        inputFormatters: inputFormatters,
        
        maxLength: maxLength,
        keyboardType: keyboardType,
      ),
    ); 
  }
}
