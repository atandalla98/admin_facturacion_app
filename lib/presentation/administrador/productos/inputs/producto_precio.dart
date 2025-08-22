
// Define input validation errors
import 'package:formz/formz.dart';

enum ProductoPrecioError { empty, invalid, nonNumeric }

class ProductoPrecio extends FormzInput<String, ProductoPrecioError> {
  const ProductoPrecio.pure() : super.pure('');
  const ProductoPrecio.dirty(super.value) : super.dirty();

  @override
  ProductoPrecioError? validator(String value) {
    if (value.isEmpty) {
      return ProductoPrecioError.empty;
    }

    // Verifica si el valor contiene solo números y puntos
    final isValidFormat = RegExp(r'^\d*\.?\d*$').hasMatch(value);
    if (!isValidFormat) {
      return ProductoPrecioError.nonNumeric;
    }

    final number = double.tryParse(value);
    if (number == null || number < 0) {
      return ProductoPrecioError.invalid;
    }

    return null;
  }

  String? get errorMessage {
    switch (error) {
      case ProductoPrecioError.empty:
        return 'El campo es requerido';
      case ProductoPrecioError.invalid:
        return 'Tiene que ser un número mayor o igual a cero';
      case ProductoPrecioError.nonNumeric:
        return 'Formato de campo Incorrecto';
      default:
        return null;
    }
  }
}
