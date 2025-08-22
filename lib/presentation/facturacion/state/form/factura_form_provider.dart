// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:formz/formz.dart';

// import '../../../../../data/data.dart';
// import '../../../../../domain/domain.dart';


// final facturaFormProvider = StateNotifierProvider.autoDispose
//     .family<FacturaFormNotifier, FacturaFormState, Factura>((ref, factura) {
//   final crearFacturaCallback = ref.watch(facturasUseCaseProvider).createFactura;
//   final editFacturaCallback = ref.watch(facturasUseCaseProvider).editFactura;
//   return FacturaFormNotifier(
//       factura: factura,
//       crearFacturaCallback: crearFacturaCallback,
//       editFacturaCallback: editFacturaCallback);
// });

// class FacturaFormNotifier extends StateNotifier<FacturaFormState> {
//   Future<void> Function(FacturaDataModel) crearFacturaCallback;
//   Future<void> Function(FacturaDataModel) editFacturaCallback;

//   FacturaFormNotifier({
//     required this.crearFacturaCallback,
//     required this.editFacturaCallback,
//     required Factura factura,
//   }) : super(FacturaFormState(
//           id: factura.uid,
//           isFormValid: false,
//         ));


//   // void onTipoIdentificacionChanged(String tipoIdentificacion) {
//   //   state = state.copyWith(tipoIdentificacion: tipoIdentificacion);
//   // }

//   Future<bool> onFormSubmit() async {
//     _validarForm();

//     if (!state.isFormValid || crearFacturaCallback == null) return false;

//     state = state.copyWith(isPosting: true);

//     // Convertimos los datos del formulario en un ClienteDataModel
//     final facturaDataModel = FacturaDataModel(
//       uid: (state.id == 'new') ? '' : state.id!,
//       idCliente: '',
//       idUsuario: '',
//       listaProductosConCantidad: [],
//       subtotal: 12.50,
//       iva: 12,
//       total: 10.50,
//       timestamp: DateTime.now(),
//       isEnabled: true,
//     );

//     try {
//       // Lógica para determinar si crear o actualizar
//       if (state.id == 'new' || state.id == null) {
//         // Crear cliente si el cliente no tiene un ID
//         await crearFacturaCallback(
//             facturaDataModel); // Suponemos que el callback es createCliente
//       } else {
//         // Actualizar cliente si ya tiene un ID
//         editFacturaCallback(facturaDataModel);
//       }

//       state = state.copyWith(isPosting: false);

//       return true;
//     } catch (e) {
//       state = state.copyWith(isPosting: false, errorMessage: e.toString());
//       return false;
//     }
//   }

//   void _validarForm() {
//     state = state.copyWith(
//         isFormValid: Formz.validate([

//     ]));
//   }
// }

// class FacturaFormState {
//   final String? id;
//   final ProductoCodigo codigo;
//   final ProductoNombre nombre;
//   final ProductoStock stock;
//   final ProductoPrecio precio;

//   final bool isFormValid;
//   final bool isPosting;
//   final String? errorMessage;

//   FacturaFormState({
//     this.isFormValid = false,
//     this.id,
//     this.codigo = const ProductoCodigo.dirty(''),
//     this.nombre = const ProductoNombre.dirty(''),
//     this.stock = const ProductoStock.dirty(''),
//     this.precio = const ProductoPrecio.dirty(''),
//     this.isPosting = false,
//     this.errorMessage = '',
//   });

//   FacturaFormState copyWith({
//     bool? isFormValid,
//     String? id,
//     ProductoCodigo? codigo,
//     ProductoNombre? nombre,
//     ProductoStock? stock,
//     ProductoPrecio? precio,
//     bool? isPosting,
//     String? errorMessage,
//   }) {
//     return FacturaFormState(
//       isFormValid: isFormValid ?? this.isFormValid,
//       id: id ?? this.id,
//       codigo: codigo ?? this.codigo,
//       nombre: nombre ?? this.nombre,
//       precio: precio ?? this.precio,
//       stock: stock ?? this.stock,
//       isPosting: isPosting ?? this.isPosting,
//       errorMessage: errorMessage ?? this.errorMessage,
//     );
//   }
// }
