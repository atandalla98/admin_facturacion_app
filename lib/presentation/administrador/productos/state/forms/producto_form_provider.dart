import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../data/data.dart';
import '../../../../../domain/domain.dart';
import '../../inputs/inputs.dart';
import '../../inputs/producto_tipo.dart';

final productoFormProvider = StateNotifierProvider.autoDispose
    .family<ProductoFormNotifier, ProductoFormState, Producto>((ref, producto) {
  final crearProductoCallback =
      ref.watch(productosUseCaseProvider).createProducto;
  final editProductoCallback = ref.watch(productosUseCaseProvider).editProducto;
  final existeProductoPorCodigo = ref.watch(productosUseCaseProvider).existeProductoPorCodigo;
  return ProductoFormNotifier(
      producto: producto,
      existeProductoPorCodigo:existeProductoPorCodigo,
      crearProductoCallback: crearProductoCallback,
      editProductoCallback: editProductoCallback);
});

class ProductoFormNotifier extends StateNotifier<ProductoFormState> {
  Future<void> Function(ProductoDataModel) crearProductoCallback;
  Future<void> Function(ProductoDataModel) editProductoCallback;
Future<bool> Function(String, String) existeProductoPorCodigo;

  ProductoFormNotifier({
    required this.crearProductoCallback,
    required this.editProductoCallback,
    required this.existeProductoPorCodigo,
    required Producto producto,
  }) : super(ProductoFormState(
            id: producto.uid,
            isFormValid: false,
            codigo: ProductoCodigo.dirty(producto.codigo),
            nombre: ProductoNombre.dirty(producto.nombre),
            precio: ProductoPrecio.dirty(producto.precio),
            stock: ProductoStock.dirty(producto.stock),
            tipoProducto: ProductoTipoProducto.dirty(producto.tipoProducto),
            imagen: producto.imagen,
            productoImpuestosIds: producto.impuestosIds,
            //idSucursales: franquiciado.idSucursales
            ));

  void clearErrorMessage() {
  state = state.copyWith(errorMessage: '');
}
  void onCodigoChanged(String value) {
    state = state.copyWith(
        codigo: ProductoCodigo.dirty(value),
        isFormValid: Formz.validate([
          ProductoCodigo.dirty(value),
          ProductoNombre.dirty(state.nombre.value),
          ProductoStock.dirty(state.stock.value),
          ProductoPrecio.dirty(state.precio.value),
          ProductoTipoProducto.dirty(state.tipoProducto.value),
        ]));
  }

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: ProductoNombre.dirty(value),
        isFormValid: Formz.validate([
          ProductoCodigo.dirty(state.codigo.value),
          ProductoNombre.dirty(value),
          ProductoStock.dirty(state.stock.value),
          ProductoPrecio.dirty(state.precio.value),
          ProductoTipoProducto.dirty(state.tipoProducto.value),
        ]));
  }

  void onStockChanged(String value) {
    state = state.copyWith(
        stock: ProductoStock.dirty(value),
        isFormValid: Formz.validate([
          ProductoCodigo.dirty(state.codigo.value),
          ProductoNombre.dirty(state.nombre.value),
          ProductoStock.dirty(value),
          ProductoPrecio.dirty(state.precio.value),
          ProductoTipoProducto.dirty(state.tipoProducto.value),
        ]));
  }

  void onPrecioChanged(String value) {
    state = state.copyWith(
        precio: ProductoPrecio.dirty(value),
        isFormValid: Formz.validate([
          ProductoCodigo.dirty(state.codigo.value),
          ProductoNombre.dirty(state.nombre.value),
          ProductoStock.dirty(state.stock.value),
          ProductoPrecio.dirty(value),
          ProductoTipoProducto.dirty(state.tipoProducto.value),
        ]));
  }

  void onTipoProductoChanged(String value) {
    state = state.copyWith(
        tipoProducto: ProductoTipoProducto.dirty(value),
        isFormValid: Formz.validate([
          ProductoCodigo.dirty(state.codigo.value),
          ProductoNombre.dirty(state.nombre.value),
          ProductoStock.dirty(state.stock.value),
          ProductoPrecio.dirty(state.precio.value),
          ProductoTipoProducto.dirty(value),
        ]));
  }

  void onImageChanged(String imageUrl) {
    state = state.copyWith(imagen: imageUrl);
  }

  void onProductoImpuestoIdChanged(String id) {
    List<String> updatedIds = List.from(state.productoImpuestosIds);

    if (updatedIds.contains(id)) {
      updatedIds.remove(id); // Si el ID ya está en la lista, lo quita
    } else {
      updatedIds.add(id); // Si el ID no está, lo agrega
    }

    state = state.copyWith(productoImpuestosIds: updatedIds);
  }

  // void onTipoIdentificacionChanged(String tipoIdentificacion) {
  //   state = state.copyWith(tipoIdentificacion: tipoIdentificacion);
  // }

  Future<bool> onFormSubmit(idEmpresa) async {
    _validarForm();

    if (!state.isFormValid ||  state.productoImpuestosIds.isEmpty) return false;


// Verificar si el código ya existe solo cuando se crea un producto nuevo
  if (state.id == null || state.id == 'new' || state.id == '') {
    final codigoExistente = await existeProductoPorCodigo(state.codigo.value, idEmpresa);
    if (codigoExistente) {
      state = state.copyWith(
        errorMessage: 'El código del producto ya existe. Por favor, ingrese uno diferente.',
      );
      return false;
    }
  }
    state = state.copyWith(isPosting: true);

    // Convertimos los datos del formulario en un ClienteDataModel
    final productoDataModel = ProductoDataModel(
      uid: (state.id == 'new') ? '' : state.id!,
      idEmpresa: idEmpresa,
      codigo: state.codigo.value,
      nombre: state.nombre.value.toLowerCase(),
      precio: state.precio.value,
      stock: state.stock.value,
      impuestosIds: state.productoImpuestosIds,
      imagen: state.imagen,
      tipoProducto: state.tipoProducto.value,
      timestamp: DateTime.now(),
      isEnabled: true,
    );

    try {
      // Lógica para determinar si crear o actualizar
      if (state.id == 'new' || state.id == null) {
        // Crear cliente si el cliente no tiene un ID
        await crearProductoCallback(
            productoDataModel); // Suponemos que el callback es createCliente
      } else {
        // Actualizar cliente si ya tiene un ID
        editProductoCallback(productoDataModel);
      }

      if (state.id == 'new') {
        onNombreChanged('');
        onPrecioChanged('');
        onStockChanged('');
        onTipoProductoChanged('Producto');
      }

      state = state.copyWith(isPosting: false);

      return true;
    } catch (e) {
      state = state.copyWith(isPosting: false, errorMessage: e.toString());
      return false;
    }
  }

  void _validarForm() {
    List<FormzInput> fields = [
      ProductoNombre.dirty(state.nombre.value),
      ProductoPrecio.dirty(state.precio.value),
      ProductoTipoProducto.dirty(state.tipoProducto.value),
    ];

    if (state.tipoProducto.value != 'Servicio') {
      fields.add(ProductoStock.dirty(state.stock.value));
    }

     final isValid = Formz.validate(fields) && state.productoImpuestosIds.isNotEmpty;
    state = state.copyWith(isFormValid: isValid);
  }


}

class ProductoFormState {
  final String? id;
  final ProductoCodigo codigo;
  final ProductoNombre nombre;
  final ProductoStock stock;
  final ProductoPrecio precio;
  final ProductoTipoProducto tipoProducto;
  final String? imagen;

  final List<String> productoImpuestosIds;

  final bool isFormValid;
  final bool isPosting;
  final String? errorMessage;

  ProductoFormState({
    this.isFormValid = false,
    this.id,
    this.codigo = const ProductoCodigo.dirty(''),
    this.nombre = const ProductoNombre.dirty(''),
    this.stock = const ProductoStock.dirty(''),
    this.precio = const ProductoPrecio.dirty(''),
    this.tipoProducto = const ProductoTipoProducto.dirty(''),
    this.productoImpuestosIds = const [],
    this.imagen = '',
    this.isPosting = false,
    this.errorMessage = '',
  });

  ProductoFormState copyWith({
    bool? isFormValid,
    String? id,
    ProductoCodigo? codigo,
    ProductoNombre? nombre,
    ProductoStock? stock,
    ProductoPrecio? precio,
    ProductoTipoProducto? tipoProducto,
    List<String>? productoImpuestosIds,
    String? imagen,
    bool? isPosting,
    String? errorMessage,
  }) {
    return ProductoFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      nombre: nombre ?? this.nombre,
      precio: precio ?? this.precio,
      tipoProducto: tipoProducto ?? this.tipoProducto,
      productoImpuestosIds: productoImpuestosIds ?? this.productoImpuestosIds,
      imagen: imagen ?? this.imagen,
      stock: stock ?? this.stock,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
