import 'package:formz/formz.dart';

// Define input validation errors
enum DireccionError { empty }

// Extend FormzInput and provide the input type and error type.
class Direccion extends FormzInput<String, DireccionError> {
  // Call super.pure to represent an unmodified form input.
  const Direccion.pure() : super.pure('');
  // Call super.dirty to represent a modified form input.
  const Direccion.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;

    if (displayError == DireccionError.empty) return '* El campo es requerido';

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  DireccionError? validator(String value) {
    // Verificar si el campo está vacío o solo contiene espacios en blanco
    if (value.trim().isEmpty) return DireccionError.empty;
    return null;
  }
}
