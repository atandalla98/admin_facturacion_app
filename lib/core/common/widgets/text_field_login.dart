import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    required this.fieldController,
    required this.fieldValidator,
    required this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.none
  });

  final TextEditingController fieldController;
  final String? Function(String?) fieldValidator;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    // Definimos si estamos en tema oscuro o claro
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: fieldController,
      obscureText: obscureText,
      keyboardType: keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: context.typography.bodyMedium?.copyWith(
        fontSize: 14,
        color: isDarkMode ? Colors.white : Colors.black, // Color del texto según el tema
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: context.typography.headlineMedium?.copyWith(
          fontSize: 14,
          color: isDarkMode ? Colors.grey[300] : Colors.grey[600], // Color del label según el tema
          fontWeight: FontWeight.w500,
        ),
        filled: true,
        fillColor: isDarkMode ? Colors.grey[850] : Colors.grey[200], // Fondo según el tema
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDarkMode ? Colors.grey[600]! : Colors.grey[400]!, // Borde cuando no está enfocado
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDarkMode ? Colors.lightBlueAccent : Colors.blue, // Borde cuando está enfocado
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 2.0,
          ),
        ),
        prefixIcon: Icon(
          Icons.person,
          color: isDarkMode ? Colors.grey[300] : Colors.grey[600], // Color del icono según el tema
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 20,
        ),
      ),
      validator: fieldValidator,
    );
  }
}
