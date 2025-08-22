import 'package:formz/formz.dart';

enum NombreComercialError { empty, invalid }

class NombreComercial extends FormzInput<String, NombreComercialError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const NombreComercial.pure() : super.pure('');
  const NombreComercial.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == NombreComercialError.empty) return '* El campo es requerido';
    if (displayError == NombreComercialError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  NombreComercialError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return NombreComercialError.empty;
    if (!_letrasRegExp.hasMatch(value)) return NombreComercialError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
