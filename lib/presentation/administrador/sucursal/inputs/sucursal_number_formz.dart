import 'package:formz/formz.dart';

enum SucursalNumberFormzError { empty, invalidFormat, tooShort, tooLong }

class SucursalNumberFormz extends FormzInput<String, SucursalNumberFormzError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d+$');

  const SucursalNumberFormz.pure() : super.pure('');
  const SucursalNumberFormz.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case SucursalNumberFormzError.empty:
        return '* El campo es requerido';
      case SucursalNumberFormzError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      default:
        return null;
    }
  }

  @override
  SucursalNumberFormzError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SucursalNumberFormzError.empty;
    if (!_numberRegExp.hasMatch(value)) return SucursalNumberFormzError.invalidFormat;
    return null;
  }
}
