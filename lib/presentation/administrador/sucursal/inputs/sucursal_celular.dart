import 'package:formz/formz.dart';

enum SucursalCelularError { empty, invalidFormat, tooShort, tooLong }

class SucursalCelular extends FormzInput<String, SucursalCelularError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d+$');

  const SucursalCelular.pure() : super.pure('');
  const SucursalCelular.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case SucursalCelularError.empty:
        return '* El campo es requerido';
      case SucursalCelularError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      case SucursalCelularError.tooShort:
        return '* El número debe tener 10 dígitos';
      case SucursalCelularError.tooLong:
        return '* El número no debe exceder los 10 dígitos';
      default:
        return null;
    }
  }

  @override
  SucursalCelularError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SucursalCelularError.empty;
    if (!_numberRegExp.hasMatch(value)) return SucursalCelularError.invalidFormat;
    if (value.length < 10) return SucursalCelularError.tooShort;
    if (value.length > 10) return SucursalCelularError.tooLong;
    return null;
  }
}
