import 'package:formz/formz.dart';

enum SucursalEstablecimientoError { empty, invalidFormat, tooLong }

class SucursalEstablecimiento extends FormzInput<String, SucursalEstablecimientoError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d{1,3}$'); // Solo números con máximo de 3 dígitos

  const SucursalEstablecimiento.pure() : super.pure('');
  const SucursalEstablecimiento.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case SucursalEstablecimientoError.empty:
        return '* El campo es requerido';
      case SucursalEstablecimientoError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      case SucursalEstablecimientoError.tooLong:
        return '* Máximo de 3 dígitos';
      default:
        return null;
    }
  }

  @override
  SucursalEstablecimientoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SucursalEstablecimientoError.empty;
    if (!_numberRegExp.hasMatch(value)) {
      return value.length > 3
          ? SucursalEstablecimientoError.tooLong
          : SucursalEstablecimientoError.invalidFormat;
    }
    return null;
  }
}
