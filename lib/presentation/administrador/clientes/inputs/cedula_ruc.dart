import 'package:formz/formz.dart';

enum IdentificacionClienteError { empty, invalidFormat, invalidCedula, invalidRuc, incorrectLength }

class IdentificacionCliente extends FormzInput<String, IdentificacionClienteError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d+$');

  const IdentificacionCliente.pure() : super.pure('');
  const IdentificacionCliente.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case IdentificacionClienteError.empty:
        return '* El campo es requerido';
      case IdentificacionClienteError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      case IdentificacionClienteError.invalidCedula:
        return '* Cédula inválida';
      case IdentificacionClienteError.invalidRuc:
        return '* RUC inválido';
      case IdentificacionClienteError.incorrectLength:
        return '* Debe tener 10 dígitos para cédula o 13 para RUC';
      default:
        return null;
    }
  }

  @override
  IdentificacionClienteError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return IdentificacionClienteError.empty;
    if (!_numberRegExp.hasMatch(value)) return IdentificacionClienteError.invalidFormat;

    // Validar longitud
    if (value.length != 10 && value.length != 13) {
      return IdentificacionClienteError.incorrectLength;
    }

    // Validar cédula
    if (value.length == 10 && !isValidCedula(value)) {
      return IdentificacionClienteError.invalidCedula;
    }

    // Validar RUC (persona natural)
    if (value.length == 13 && !isValidRuc(value)) {
      return IdentificacionClienteError.invalidRuc;
    }

    return null;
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

  bool isValidRuc(String ruc) {
    // Aquí debes implementar la lógica de validación del RUC para personas naturales.
    // Por ejemplo, puedes verificar que los primeros 10 dígitos correspondan a una cédula válida
    // y que los últimos 3 dígitos sean 001.
    return isValidCedula(ruc.substring(0, 10)) && ruc.endsWith('001');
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