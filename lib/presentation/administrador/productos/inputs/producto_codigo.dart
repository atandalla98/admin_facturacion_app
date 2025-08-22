import 'package:formz/formz.dart';

enum ProductoCodigoError { empty, invalid }

class ProductoCodigo extends FormzInput<String, ProductoCodigoError> {
  // Expresión regular para validar letras, tildes, espacios entre palabras y opcionalmente espacios al final
static final RegExp _letrasNumerosYCaracteresEspecialesRegExp = RegExp(r'^[a-zA-Z0-9._-]+$');

  const ProductoCodigo.pure() : super.pure('');
  const ProductoCodigo.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ProductoCodigoError.empty) return '* El campo es requerido';
    if (displayError == ProductoCodigoError.invalid) return '* Solo se permiten letras';
    return null;
  }

  @override
  ProductoCodigoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ProductoCodigoError.empty;
    if (!_letrasNumerosYCaracteresEspecialesRegExp.hasMatch(value)) return ProductoCodigoError.invalid; // Verifica que solo haya letras, tildes y espacios entre palabras
    return null;
  }
}
