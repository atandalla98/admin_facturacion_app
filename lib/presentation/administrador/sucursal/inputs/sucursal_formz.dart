// Define input validation errors
import 'package:formz/formz.dart';

enum SucursalFormzError { empty, invalid }

// Extend FormzInput and provide the input type and error type.
class SucursalFormz extends FormzInput<String, SucursalFormzError> {
  // Expresión regular para letras, números y algunos caracteres adicionales como guiones, comas y puntos.
  static final RegExp _letrasNumerosRegExp = RegExp(r'^[a-zA-Z0-9áéíóúÁÉÍÓÚñÑ.,\- ]+$');

  // Call super.pure to represent an unmodified form input.
  const SucursalFormz.pure() : super.pure('');
  // Call super.dirty to represent a modified form input.
  const SucursalFormz.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;

    if (displayError == SucursalFormzError.empty) return '* El campo es requerido';
    if (displayError == SucursalFormzError.invalid) return '* Solo se permiten letras, números y caracteres válidos.';

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  SucursalFormzError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SucursalFormzError.empty;
    if (!_letrasNumerosRegExp.hasMatch(value)) return SucursalFormzError.invalid; 
    return null;
  }
}
