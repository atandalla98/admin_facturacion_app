import 'package:formz/formz.dart';

enum ProductoTipoProductoError { empty }

class ProductoTipoProducto extends FormzInput<String, ProductoTipoProductoError> {
  const ProductoTipoProducto.pure() : super.pure('');
  const ProductoTipoProducto.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ProductoTipoProductoError.empty) return '* El campo es requerido';
    return null;
  }

  @override
  ProductoTipoProductoError? validator(String value) {
    return value.isNotEmpty ? null : ProductoTipoProductoError.empty;
  }
}
