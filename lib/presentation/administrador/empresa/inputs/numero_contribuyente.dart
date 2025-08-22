import 'package:formz/formz.dart';

enum NumeroContribuyenteError { empty, invalid }

class NumeroContribuyente extends FormzInput<String, NumeroContribuyenteError> {
  // Expresión regular para validar solo números
  static final RegExp _numerosRegExp = RegExp(r'^\d+$');

  const NumeroContribuyente.pure(super.value) : super.pure();
  const NumeroContribuyente.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == NumeroContribuyenteError.empty) return '* El campo es requerido';
    if (displayError == NumeroContribuyenteError.invalid) return '* Solo se permiten números';
    return null;
  }

  @override
  NumeroContribuyenteError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return NumeroContribuyenteError.empty;
    if (!_numerosRegExp.hasMatch(value)) return NumeroContribuyenteError.invalid; // Verifica que solo haya números
    return null;
  }
}
