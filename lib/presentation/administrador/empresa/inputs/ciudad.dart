import 'package:formz/formz.dart';

enum CiudadError { empty, invalid }

class Ciudad extends FormzInput<String, CiudadError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const Ciudad.pure(super.value) : super.pure();
  const Ciudad.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == CiudadError.empty) return '* El campo es requerido';
    if (displayError == CiudadError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  CiudadError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return CiudadError.empty;
    if (!_letrasRegExp.hasMatch(value)) return CiudadError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
