import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';

class HomeCustomTextFieldCliente extends StatefulWidget {
  final String label;
  final bool isMandatory;
  final TextCapitalization? textCapitalization;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  final String? errorMessage;
  final String initialValue;
  final Function(String)? onChanged;
  final bool enabled;
  final bool showError;

  const HomeCustomTextFieldCliente({
    super.key,
    required this.label,
    this.isMandatory = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.errorMessage,
    this.initialValue = '',
    this.onChanged,
    this.enabled = true,
    this.showError = false,
  });

  @override
  State<HomeCustomTextFieldCliente> createState() =>
      _HomeCustomTextFieldClienteState();
}

class _HomeCustomTextFieldClienteState
    extends State<HomeCustomTextFieldCliente> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextFormField(
        //enabled: widget.enabled,
        onChanged: (value) {
          widget.onChanged?.call(value);
          setState(
              () {}); // Actualizar el estado para controlar el fondo dinámico
        },
        enabled: widget.enabled,
        controller: _controller,
        keyboardType: widget.keyboardType,
        style: context.typography.bodyMedium?.copyWith(
          color: context.theme.colorScheme.onSurface,
          fontSize: ScreenSize.width(context) * 0.035,
        ),
        cursorColor: context.theme.colorScheme.primary,
        textCapitalization: widget.textCapitalization!,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: ScreenSize.width(context) * 0.03,
            vertical: ScreenSize.height(context) * 0.01,
          ),
          labelText: widget.label + (widget.isMandatory ? '*' : ''),
          labelStyle: context.typography.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
            fontSize: ScreenSize.width(context) * 0.03,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade600),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color:  const Color.fromARGB(255, 65, 100, 139),
              width: 3.5
            ),
          ),
          errorText: widget.showError ? widget.errorMessage : null,
        ),
      ),
    );
  }
}
