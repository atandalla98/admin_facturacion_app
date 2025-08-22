import 'package:formz/formz.dart';

enum RolNombreError { empty, invalid }

class RolNombre extends FormzInput<String, RolNombreError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const RolNombre.pure() : super.pure('');
  const RolNombre.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == RolNombreError.empty) return '* El campo es requerido';
    if (displayError == RolNombreError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  RolNombreError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return RolNombreError.empty;
    if (!_letrasRegExp.hasMatch(value)) return RolNombreError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
