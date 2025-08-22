import 'package:formz/formz.dart';

enum SucursalNombreError { empty, invalid }

class SucursalNombre extends FormzInput<String, SucursalNombreError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
  static final RegExp _letrasRegExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+( [a-zA-ZáéíóúÁÉÍÓÚñÑ]+)* *$');

  const SucursalNombre.pure(super.value) : super.pure();
  const SucursalNombre.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == SucursalNombreError.empty) return '* El campo es requerido';
    if (displayError == SucursalNombreError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  SucursalNombreError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SucursalNombreError.empty;
    if (!_letrasRegExp.hasMatch(value)) return SucursalNombreError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
