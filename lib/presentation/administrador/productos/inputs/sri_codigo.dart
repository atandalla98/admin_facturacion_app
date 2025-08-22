import 'package:formz/formz.dart';

enum SRICodigoError { empty, invalid }

class SRICodigo extends FormzInput<String, SRICodigoError> {
  // Expresión regular para validar solo números con 1 o 2 dígitos
  static final RegExp _numerosRegExp = RegExp(r'^\d{1,2}$');

  const SRICodigo.pure() : super.pure('');
  const SRICodigo.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == SRICodigoError.empty) return '* El campo es requerido';
    if (displayError == SRICodigoError.invalid) return '* Solo se permiten números de 1 a 2 dígitos';
    return null;
  }

  @override
  SRICodigoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return SRICodigoError.empty;
    if (!_numerosRegExp.hasMatch(value)) return SRICodigoError.invalid; // Verifica que haya entre 1 y 2 dígitos
    return null;
  }
}
