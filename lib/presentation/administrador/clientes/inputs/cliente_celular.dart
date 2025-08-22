import 'package:formz/formz.dart';

enum ClienteCelularError { empty, invalidFormat, tooShort, tooLong }

class ClienteCelular extends FormzInput<String, ClienteCelularError> {
  static final RegExp _localRegExp = RegExp(r'^0\d{9}$'); // 10 dígitos que comienzan con 0
  static final RegExp _internationalRegExp = RegExp(r'^\+593\d{9}$'); // +593 seguido de 9 dígitos

  const ClienteCelular.pure() : super.pure('');
  const ClienteCelular.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case ClienteCelularError.empty:
        return '* El campo es requerido';
      case ClienteCelularError.invalidFormat:
        return '* Formato inválido. Use 0999843386 o +593999843386';
      case ClienteCelularError.tooShort:
        return '* El número debe tener 10 dígitos locales o +593 seguido de 9 dígitos';
      case ClienteCelularError.tooLong:
        return '* El número excede el formato permitido';
      default:
        return null;
    }
  }

  @override
  ClienteCelularError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ClienteCelularError.empty;
    if (_localRegExp.hasMatch(value)) return null; // Formato local válido
    if (_internationalRegExp.hasMatch(value)) return null; // Formato internacional válido
    return ClienteCelularError.invalidFormat; // Si no coincide con ningún formato
  }

  /// Transforma el valor a formato estándar (+593 seguido de 9 dígitos)
  String get standardizedValue {
    if (_localRegExp.hasMatch(value)) {
      // Transformar de formato local a internacional
      return '+593${value.substring(1)}';
    }
    return value; // Si ya está en formato internacional, se retorna como está
  }
}
