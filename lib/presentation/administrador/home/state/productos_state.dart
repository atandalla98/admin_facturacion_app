
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/producto_api_model.dart';
import '../repository/producto_repository.dart';


final productosApiProvider = StateProvider<List<ProductoApiModel?>>((ref) => []);

final productoNotifierProvider = StateNotifierProvider<ProductoNotifier, AsyncValue<List<ProductoApiModel>>>((ref) {
  return ProductoNotifier(ref.read(productoApiRepositoryProvider), ref);
});
class ProductoNotifier extends StateNotifier<AsyncValue<List<ProductoApiModel>>> {
  ProductoNotifier(this._repository, this._ref) : super(const AsyncValue.loading()) {
    loadProductos();
  }

  final ProductoRepository _repository;
  final Ref _ref; // Se necesita para actualizar el estado global de productosApiProvider

  /// **Cargar productos desde Firestore y guardarlos en productosApiProvider**
  Future<void> loadProductos() async {
    try {
      final productos = await _repository.getProductos();
      state = AsyncValue.data(productos);
      _ref.read(productosApiProvider.notifier).state = productos; // Guardar en productosApiProvider
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

//   /// **Obtener productos de la API, guardarlos en Firestore y en productosApiProvider**
//  Future<bool> fetchAndSaveProductos() async {
//     state = const AsyncValue.loading();
//     try {
//       // Llamamos al repositorio y obtenemos el resultado
//       final bool success = await _repository.fetchAndSaveProductos();
//       if (!success) {
//         throw Exception("Error al obtener o guardar productos.");
//       }
//       // Una vez sincronizados, recargamos los productos (por ejemplo, desde Firestore)
//       await loadProductos();
//       return true;
//     } catch (e, stack) {
//       state = AsyncValue.error(e, stack);
//       return false;
//     }
//   }
}

// final productosProvider = FutureProvider.autoDispose<List<ProductoInfoApi>>((ref) async {
//   final empresa = ref.watch(empresaProvider);
//   if (empresa == null) return [];

//   return ref.read(productosServiceProvider).obtenerProductos(empresa.idEmpresa, empresa.idAgencia);
// });

// class ProductosNotifier extends StateNotifier<ProductosState> {
//   final Ref ref;
//   bool _initialized = false; // ✅ Evita recargar datos innecesariamente

//   ProductosNotifier(this.ref) : super(ProductosState(productos: [])) {
//     // cargarProductos();
//   }

//   /// **Cargar productos solo si no se ha inicializado antes**
//   Future<void> cargarProductos() async {
//     if (_initialized) return;
//     _initialized = true; // ✅ Evita múltiples llamadas innecesarias

//     final empresa = ref.read(empresaProvider);
//     if (empresa == null) return;

//     state = state.copyWith(isLoading: true, error: null);

//     try {
//       final productos = await ref
//           .read(productosServiceProvider)
//           .obtenerProductos(empresa.idEmpresa, empresa.idAgencia);
//       state = state.copyWith(productos: productos, isLoading: false);
//     } catch (e) {
//       state = state.copyWith(error: e.toString(), isLoading: false);
//     }
//   }
// }

// /// **📌 Provider para manejar el estado de productos**
// final productosNotifierProvider =
//     StateNotifierProvider<ProductosNotifier, ProductosState>((ref) {
//   return ProductosNotifier(ref);
// });

// /// **Estado de los productos**
// class ProductosState {
//   final List<ProductoApiModel> productos;
//   final bool isLoading;
//   final String? error;

//   ProductosState({
//     required this.productos,
//     this.isLoading = false,
//     this.error,
//   });

//   ProductosState copyWith({
//     List<ProductoApiModel>? productos,
//     bool? isLoading,
//     String? error,
//   }) {
//     return ProductosState(
//       productos: productos ?? this.productos,
//       isLoading: isLoading ?? this.isLoading,
//       error: error,
//     );
//   }
// }
