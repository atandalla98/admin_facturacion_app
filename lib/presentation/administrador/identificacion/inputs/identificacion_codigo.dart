import 'package:formz/formz.dart';

enum IdentificacionCodigoError { empty, invalid }

class IdentificacionCodigo extends FormzInput<String, IdentificacionCodigoError> {
  // Expresión regular para validar solo números con 1 o 2 dígitos
  static final RegExp _numerosRegExp = RegExp(r'^\d{1,2}$');

  const IdentificacionCodigo.pure() : super.pure('');
  const IdentificacionCodigo.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == IdentificacionCodigoError.empty) return '* El campo es requerido';
    if (displayError == IdentificacionCodigoError.invalid) return '* Solo se permiten números de 1 a 2 dígitos';
    return null;
  }

  @override
  IdentificacionCodigoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return IdentificacionCodigoError.empty;
    if (!_numerosRegExp.hasMatch(value)) return IdentificacionCodigoError.invalid; // Verifica que haya entre 1 y 2 dígitos
    return null;
  }
}
