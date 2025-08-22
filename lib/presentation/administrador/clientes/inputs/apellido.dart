import 'package:formz/formz.dart';

enum ApellidoError { empty, invalid }

class Apellido extends FormzInput<String, ApellidoError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const Apellido.pure(super.value) : super.pure();
  const Apellido.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ApellidoError.empty) return '* El campo es requerido';
    if (displayError == ApellidoError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  ApellidoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ApellidoError.empty;
    if (!_letrasRegExp.hasMatch(value)) return ApellidoError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
