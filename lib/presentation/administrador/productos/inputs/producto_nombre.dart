import 'package:formz/formz.dart';

enum ProductoNombreError { empty, invalid }

class ProductoNombre extends FormzInput<String, ProductoNombreError> {
  

  const ProductoNombre.pure() : super.pure('');
  const ProductoNombre.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ProductoNombreError.empty) return '* El campo es requerido';
    
    return null;
  }

  @override
  ProductoNombreError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ProductoNombreError.empty;
    
    return null;
  }
}
