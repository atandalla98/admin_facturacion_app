import 'package:formz/formz.dart';

enum UsuarioIdentificacionError { empty, invalidFormat, invalidCedula, invalidRuc, incorrectLength }

class UsuarioIdentificacion extends FormzInput<String, UsuarioIdentificacionError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d+$');

  const UsuarioIdentificacion.pure() : super.pure('');
  const UsuarioIdentificacion.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case UsuarioIdentificacionError.empty:
        return '* El campo es requerido';
      case UsuarioIdentificacionError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      case UsuarioIdentificacionError.invalidCedula:
        return '* Cédula inválida';
      case UsuarioIdentificacionError.invalidRuc:
        return '* RUC inválido';
      case UsuarioIdentificacionError.incorrectLength:
        return '* Debe tener 10 dígitos para cédula o 13 para RUC';
      default:
        return null;
    }
  }



    @override
  UsuarioIdentificacionError? validator(String value) {
    // Verificar si el campo está vacío.
    if (value.isEmpty || value.trim().isEmpty) return UsuarioIdentificacionError.empty;

    // Validar que solo contenga dígitos.
    if (!_numberRegExp.hasMatch(value)) return UsuarioIdentificacionError.invalidFormat;

    // Validar longitud exacta para RUC (13 dígitos).
    if (value.length != 13) return UsuarioIdentificacionError.incorrectLength;

    // Validar RUC.
    if (!isValidRuc(value)) return UsuarioIdentificacionError.invalidRuc;

    return null;
  }


   bool isValidRuc(String ruc) {
    // El RUC debe tener exactamente 13 dígitos.
    if (ruc.length != 13) return false;

    // Los primeros 10 dígitos deben ser una cédula válida.
    if (!isValidCedula(ruc.substring(0, 10))) return false;

    // Los últimos 3 dígitos deben ser "001" (regla general para RUC de personas naturales).
    if (!ruc.endsWith('001')) return false;

    return true;
  }

  bool isValidCedula(String cedula) {
    // Aquí debes implementar la lógica de validación de la cédula ecuatoriana.
    // Por ejemplo, puedes usar el algoritmo de módulo 10.
    // Esta es solo una implementación de ejemplo, asegúrate de usar la lógica correcta.
    int sum = 0;
    for (int i = 0; i < 9; i++) {
      int digit = int.parse(cedula[i]);
      int factor = (i % 2 == 0) ? 2 : 1;
      int product = digit * factor;
      sum += (product > 9) ? product - 9 : product;
    }
    int checkDigit = (sum % 10 == 0) ? 0 : 10 - (sum % 10);
    return checkDigit == int.parse(cedula[9]);
  }


}


// // Define input validation errors
// enum CedulaRucError { empty, invalidFormat, tooLong }

// // Extend FormzInput and provide the input type and error type.
// class Cedula extends FormzInput<String, CedulaRucError> {

//   // Expresión regular para validar que el valor sea solo dígitos.
//   static final RegExp _numberRegExp = RegExp(r'^\d+$');

//   // Call super.pure to represent an unmodified form input.
//   const Cedula.pure() : super.pure('');

//   // Call super.dirty to represent a modified form input.
//   const Cedula.dirty( String value ) : super.dirty(value);

//   String? get errorMessage {
//     if (isValid || isPure) return null;
//     switch (displayError) {
//       case CedulaRucError.empty:
//         return '* El campo es requerido';
//       case CedulaRucError.invalidFormat:
//         return '* Formato inválido. Solo se permiten números';
//       case CedulaRucError.tooLong:
//         return '* El número no debe exceder los 10 dígitos';
//       default:
//         return null;
//     }
//   }

//   // Override validator to handle validating a given input value.
//   @override
//   CedulaRucError? validator(String value) {
    
//     if (value.isEmpty || value.trim().isEmpty) return CedulaRucError.empty;
//     if (!_numberRegExp.hasMatch(value)) return CedulaRucError.invalidFormat;
//     if (value.length > 13) return CedulaRucError.tooLong;

//     return null;
//   }
// }