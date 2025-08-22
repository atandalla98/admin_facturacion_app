
import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';


class CustomTextField extends StatefulWidget {
  final bool isTopField;
  final bool isBottomField;
  final String? label;
  final String? hint;
  final String? errorMessage;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int maxLines;
  final String initialValue;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool enabled;
  final FocusNode? focusNode;
  final TextCapitalization textCapitalization;
  final bool isFloatingAlways;

  const CustomTextField({
    super.key,
    this.isTopField = false,
    this.isBottomField = false,
    this.label,
    this.hint,
    this.errorMessage,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.initialValue = '',
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.controller,
    this.enabled = true,
    this.focusNode,
    this.textCapitalization = TextCapitalization.words,
    this.isFloatingAlways = false
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  late FocusNode _focusNode;
  late TextEditingController _controller;
  bool _isFieldFocused = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _focusNode = widget.focusNode ?? FocusNode();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);

    // Listener para detectar cambios en el foco
    _focusNode.addListener(() {
      setState(() {
        _isFieldFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;


    // Definir el color de fondo dependiendo de si el campo está habilitado o enfocado
    final fillColor = widget.enabled
        ? (_controller.text.isEmpty && !_isFieldFocused
            ? const Color.fromARGB(72, 162, 162, 162) // Fondo cuando no hay foco ni texto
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
        //color: fillColor, // Color dinámico según el estado del campo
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
        textCapitalization: widget.textCapitalization,
        onChanged: (value) {
          widget.onChanged?.call(value);
          setState(() {}); // Actualizar el estado para controlar el fondo dinámico
        },
        onFieldSubmitted: widget.onFieldSubmitted,
        validator: widget.validator,
        obscureText: _obscureText,
        keyboardType: widget.keyboardType,
        style: context.typography.bodyMedium!.copyWith(fontSize: 14),
        maxLines: widget.maxLines,
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor, // Cambiar color de fondo según estado
          errorStyle: textStyle.labelSmall!.copyWith(
            color: const Color.fromARGB(251, 217, 75, 75),
            fontWeight: FontWeight.bold,
          ),
          floatingLabelBehavior: widget.isFloatingAlways ? FloatingLabelBehavior.always : FloatingLabelBehavior.auto,
          floatingLabelStyle: context.typography.labelMedium!.copyWith(fontWeight: FontWeight.bold),
          enabledBorder: border,
          focusedBorder: border,
          disabledBorder: border,
          errorBorder: border.copyWith(borderSide: const BorderSide(color: Colors.transparent)),
          focusedErrorBorder: border.copyWith(borderSide: const BorderSide(color: Color.fromARGB(72, 162, 162, 162))),
          isDense: true,
          label: widget.label != null ? Text(widget.label!, style: textStyle.labelMedium!.copyWith(fontWeight: FontWeight.bold)) : null,
          hintText: widget.hint,
          hintStyle: context.typography.bodyMedium!.copyWith(color: Colors.white24),
          errorText: widget.errorMessage,
          focusColor: colors.primary,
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
      ),
    );
  }
}
