
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

import '../../../../../../data/models/producto/producto_impuesto.dart';
import '../../../../../../domain/entity/producto_impuesto.dart';
import '../../../../../../domain/usecases/producto_impuesto_usecase.dart';
import '../../../inputs/inputs.dart';

final productoImpuestoFormProvider = StateNotifierProvider.autoDispose.family<
    ProductoImpuestoFormNotifier,
    ProductoImpuestoFormState,
    ProductoImpuesto>((ref, productoImpuesto) {
  final crearProductoImpuestoCallback =
      ref.watch(productoImpuestosUseCaseProvider).createProductoImpuesto;
  final editProductoImpuestoCallback =
      ref.watch(productoImpuestosUseCaseProvider).editProductoImpuesto;
  return ProductoImpuestoFormNotifier(
      productoImpuesto: productoImpuesto,
      crearProductoImpuestoCallback: crearProductoImpuestoCallback,
      editProductoImpuestoCallback: editProductoImpuestoCallback);
});

class ProductoImpuestoFormNotifier
    extends StateNotifier<ProductoImpuestoFormState> {
  Future<void> Function(ProductoImpuestoDataModel)
      crearProductoImpuestoCallback;
  Future<void> Function(ProductoImpuestoDataModel) editProductoImpuestoCallback;

  ProductoImpuestoFormNotifier({
    required this.crearProductoImpuestoCallback,
    required this.editProductoImpuestoCallback,
    required ProductoImpuesto productoImpuesto,
  }) : super(ProductoImpuestoFormState(
          id: productoImpuesto.uid,
          nombre: ProductoNombre.dirty(productoImpuesto.nombre),
          sriCodigo: ProductoCodigo.dirty(productoImpuesto.sriCodigo),
          valor: ProductoPrecio.dirty(productoImpuesto.valor),
          sriImpuestoId: productoImpuesto.sriImpuestoId,
          tipo: productoImpuesto.tipo,
          isFormValid: false,
        ));

  void onNombreChanged(String value) {
    state = state.copyWith(
        nombre: ProductoNombre.dirty(value),
        isFormValid: Formz.validate([
          ProductoNombre.dirty(value),
          ProductoPrecio.dirty(state.valor.value),
          ProductoCodigo.dirty(state.sriCodigo.value)
        ]));
  }

  void onValorChanged(String value) {
    state = state.copyWith(
        valor: ProductoPrecio.dirty(value),
        isFormValid: Formz.validate([
          ProductoNombre.dirty(state.valor.value),
          ProductoPrecio.dirty(value),
          ProductoCodigo.dirty(state.sriCodigo.value)
        ]));
  }

  void onCodigoSRIChanged(String value) {
    state = state.copyWith(
        sriCodigo: ProductoCodigo.dirty(value),
        isFormValid: Formz.validate([
          ProductoNombre.dirty(state.nombre.value),
          ProductoPrecio.dirty(state.valor.value),
          ProductoCodigo.dirty(value)
        ]));
  }

  void onTipoChanged(String value) {
      state = state.copyWith(tipo: value);
    }

    void onSriImpuestoIdChanged(String value) {
      state = state.copyWith(sriImpuestoId: value);
    }


Future<bool> onFormSubmit() async {
  _validarForm();

  // Verificar que los campos obligatorios estén seleccionados
  if (state.tipo.isEmpty || state.sriImpuestoId.isEmpty) {
    state = state.copyWith(
      errorMessage: 'Tipo de impuesto y SRI impuesto son obligatorios.',
    );
    return false;
  }

  if (!state.isFormValid) return false;

  state = state.copyWith(isPosting: true);

  final sriImpuestoDataModel = ProductoImpuestoDataModel(
    uid: (state.id == 'new') ? '' : state.id!,
    nombre: state.nombre.value,
    sriCodigo: state.sriCodigo.value,
    sriImpuestoId: state.sriImpuestoId,
    tipo: state.tipo,
    valor: state.valor.value,
    isEnabled: true,
  );

  try {
    if (state.id == 'new' || state.id == null) {
      await crearProductoImpuestoCallback(sriImpuestoDataModel);
    } else {
      editProductoImpuestoCallback(sriImpuestoDataModel);
    }

    if (state.id == 'new') {
      onNombreChanged('');
    }

    state = state.copyWith(isPosting: false);

    return true;
  } catch (e) {
    state = state.copyWith(isPosting: false, errorMessage: e.toString());
    return false;
  }
}


  void _validarForm() {
    state = state.copyWith(
        isFormValid: Formz.validate([
      ProductoNombre.dirty(state.nombre.value),
    ]));
  }
}

class ProductoImpuestoFormState {
  final bool isFormValid;
  final String? id;
  final ProductoNombre nombre;
  final ProductoPrecio valor;
  final ProductoCodigo sriCodigo;

  final String tipo;
  final String sriImpuestoId;

  final bool isPosting;
  final String? errorMessage;

  ProductoImpuestoFormState({
    this.isFormValid = false,
    this.id,
    this.nombre = const ProductoNombre.dirty(''),
    this.valor = const ProductoPrecio.dirty(''),
    this.sriCodigo = const ProductoCodigo.dirty(''),
    this.tipo = '',
    this.sriImpuestoId = '',
    this.isPosting = false,
    this.errorMessage = '',
  });

  ProductoImpuestoFormState copyWith({
    bool? isFormValid,
    String? id,
    ProductoNombre? nombre,
    ProductoPrecio? valor,
    ProductoCodigo? sriCodigo,
    String? tipo,
    String? sriImpuestoId,
    bool? isPosting,
    String? errorMessage,
  }) {
    return ProductoImpuestoFormState(
      isFormValid: isFormValid ?? this.isFormValid,
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      sriCodigo: sriCodigo ?? this.sriCodigo,
      sriImpuestoId: sriImpuestoId ?? this.sriImpuestoId,
      tipo: tipo ?? this.tipo,
      valor: valor ?? this.valor,
      isPosting: isPosting ?? this.isPosting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
