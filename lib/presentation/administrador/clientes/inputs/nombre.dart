import 'package:formz/formz.dart';

enum NombreError { empty, invalid }

class Nombre extends FormzInput<String, NombreError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const Nombre.pure(super.value) : super.pure();
  const Nombre.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == NombreError.empty) return '* El campo es requerido';
    if (displayError == NombreError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  NombreError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return NombreError.empty;
    if (!_letrasRegExp.hasMatch(value)) return NombreError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
