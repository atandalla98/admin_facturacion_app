import 'package:formz/formz.dart';

enum IdentificacionError { empty, invalid }

class IdentificacionNombre extends FormzInput<String, IdentificacionError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const IdentificacionNombre.pure() : super.pure('');
  const IdentificacionNombre.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == IdentificacionError.empty) return '* El campo es requerido';
    if (displayError == IdentificacionError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  IdentificacionError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return IdentificacionError.empty;
    if (!_letrasRegExp.hasMatch(value)) return IdentificacionError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
