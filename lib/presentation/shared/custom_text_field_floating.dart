
import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

class CustomTextFieldFloating extends StatefulWidget {
  final bool isTopField;
  final bool isBottomField;
  final String? label;
  final String? initialValue;
  final Function(String) onChanged;
  final String? errorMessage;
  final TextInputType? keyboardType;
  final TextCapitalization? textCapitalization;
  final bool enabled;
  final bool isFloatingAlways;
  final bool obscureText;
  final int maxLines;
  final String? hint;
  final bool showError; 

  const CustomTextFieldFloating({
    super.key, 
    required this.isTopField,
    required this.isBottomField,
    required this.onChanged,
    this.label,
    this.initialValue,
    this.errorMessage,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.isFloatingAlways = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.hint,
    this.showError = false,
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextFieldFloating> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isFieldFocused = false;
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _focusNode = FocusNode();
    _obscureText = widget.obscureText;

    _focusNode.addListener(() {
      setState(() {
        _isFieldFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Definir el color de fondo dependiendo de si el campo está habilitado o enfocado
    final fillColor = widget.enabled
        ? (_controller.text.isEmpty && !_isFieldFocused
            ? Colors.transparent // Fondo cuando no hay foco ni texto
            : Colors.transparent) // Sin fondo cuando hay texto o está enfocado
        : Colors.grey[900]; // Fondo cuando está deshabilitado

    // Definir el borde dependiendo de si el campo tiene el foco o está habilitado
    final border = OutlineInputBorder(
      borderSide: BorderSide(
        width: 1.5,
        color: widget.enabled
            ? (_isFieldFocused
                ? colors.primary // Color del borde cuando tiene foco
                : const Color.fromARGB(71, 155, 155, 155)) // Color del borde cuando no tiene foco
            : Colors.grey, // Color del borde cuando está deshabilitado
      ),
      borderRadius: BorderRadius.circular(10),
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: widget.isTopField ? const Radius.circular(10) : Radius.zero,
          topRight: widget.isTopField ? const Radius.circular(10) : Radius.zero,
          bottomLeft: widget.isBottomField ? const Radius.circular(10) : Radius.zero,
          bottomRight: widget.isBottomField ? const Radius.circular(10) : Radius.zero,
        ),
        boxShadow: [
          if (widget.isBottomField)
            BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 5,
              offset: const Offset(0, 3),
            )
        ],
      ),
      child: TextFormField(
        
        focusNode: _focusNode,
        controller: _controller,
        enabled: widget.enabled,
        textCapitalization: widget.textCapitalization!,
        onChanged: (value) {
          widget.onChanged.call(value);
          setState(() {}); // Actualizar el estado para controlar el fondo dinámico
        },
        obscureText: _obscureText,
        keyboardType: widget.keyboardType,
        maxLines: widget.maxLines,
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor, // Cambiar color de fondo según estado
          errorStyle: const TextStyle(
            color: Color.fromARGB(251, 217, 75, 75),
            fontWeight: FontWeight.bold,
          ),
          floatingLabelBehavior: widget.isFloatingAlways
              ? FloatingLabelBehavior.always
              : FloatingLabelBehavior.auto,
          floatingLabelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: _isFieldFocused ? colors.primary : colors.onSurface,
          ),
          enabledBorder: border,
          focusedBorder: border,
          disabledBorder: border,
          errorBorder: border.copyWith(
            borderSide: const BorderSide(color: Color.fromARGB(71, 155, 155, 155)),
          ),
          focusedErrorBorder: border.copyWith(
            borderSide: const BorderSide(color: Colors.grey,),
          ),
          labelText: widget.label,
          hintText: widget.hint,
          hintStyle: const TextStyle(color: Colors.white24),
          errorText: widget.showError ? widget.errorMessage : null,
          //errorText: widget.errorMessage,
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: colors.onSurface,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
        style: context.typography.bodyMedium!.copyWith(fontSize: 14, ),
      ),
    );
  }
}
