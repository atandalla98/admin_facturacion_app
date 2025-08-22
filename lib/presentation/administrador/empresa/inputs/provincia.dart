import 'package:formz/formz.dart';

enum ProvinciaError { empty, invalid }

class Provincia extends FormzInput<String, ProvinciaError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const Provincia.pure(super.value) : super.pure();
  const Provincia.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ProvinciaError.empty) return '* El campo es requerido';
    if (displayError == ProvinciaError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  ProvinciaError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ProvinciaError.empty;
    if (!_letrasRegExp.hasMatch(value)) return ProvinciaError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
