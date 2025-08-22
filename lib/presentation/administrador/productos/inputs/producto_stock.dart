import 'package:formz/formz.dart';

enum ProductoStockError { empty, invalidFormat, tooShort, tooLong }

class ProductoStock extends FormzInput<String, ProductoStockError> {
  // Expresión regular para validar que el valor sea solo dígitos.
  static final RegExp _numberRegExp = RegExp(r'^\d+$');

  const ProductoStock.pure() : super.pure('');
  const ProductoStock.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    switch (displayError) {
      case ProductoStockError.empty:
        return '* El campo es requerido';
      case ProductoStockError.invalidFormat:
        return '* Formato inválido. Solo se permiten números';
      // case ProductoCantidadError.tooShort:
      //   return '* El número debe tener 10 dígitos';
      // case ProductoCantidadError.tooLong:
      //   return '* El número no debe exceder los 10 dígitos';
      default:
        return null;
    }
  }

  @override
  ProductoStockError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ProductoStockError.empty;
    if (!_numberRegExp.hasMatch(value)) return ProductoStockError.invalidFormat;
    // if (value.length < 10) return ProductoCantidadError.tooShort;
    // if (value.length > 10) return ProductoCantidadError.tooLong;
    return null;
  }
}
