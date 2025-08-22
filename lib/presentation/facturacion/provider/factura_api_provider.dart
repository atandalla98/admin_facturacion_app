import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/factura_api_model.dart';
import '../service/factura_api_service.dart';

/// StateNotifier para manejar las facturas
class FacturaNotifier extends StateNotifier<AsyncValue<List<FacturaApiModel>>> {
  final FacturaApiService _facturaService;

  FacturaNotifier(this._facturaService) : super(const AsyncValue.loading()) {
    _loadFacturas();
  }

  /// Cargar las facturas en tiempo real
  void _loadFacturas() {
    _facturaService.getFacturasStream().listen(
      (facturas) {
        state = AsyncValue.data(facturas);
      },
      onError: (error) {
        state = AsyncValue.error(error, StackTrace.current);
      },
    );
  }

  /// Agregar una nueva factura a Firebase y actualizar estado
  Future<void> addFactura(FacturaApiModel factura) async {
    try {
      await _facturaService.saveFactura(factura);

      // Asegurar que la nueva factura se refleje en la UI
      state = state.whenData((facturas) => [...facturas, factura]);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

/// Provider para el `StateNotifier`
final facturaNotifierProvider =
    StateNotifierProvider<FacturaNotifier, AsyncValue<List<FacturaApiModel>>>(
        (ref) {
  final facturaService = ref.read(facturaServiceProvider);
  return FacturaNotifier(facturaService);
});
