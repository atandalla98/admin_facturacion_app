
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';

abstract interface class OrdersUseCase {
  Future<FacturaDataModel?> createFactura(FacturaDataModel factura);
}

class _OrdersUseCase implements OrdersUseCase {
  _OrdersUseCase(this._authRepository, this._facturaRepository,);

  final AuthRepository _authRepository;
  final FacturaRepository _facturaRepository;


  @override
  Future<FacturaDataModel?> createFactura(FacturaDataModel factura) async {
    final user = _authRepository.currentUser;

    // Usar todos los campos del modelo ClienteDataModel para crear el cliente
    return await _facturaRepository.createFactura(
      userId: user.uid,
      numeroFactura: factura.numeroFactura,
      idEmpresa: factura.idEmpresa,
      idCliente: factura.idCliente,
      idUsuario: factura.idUsuario,
      listaProductosConCantidad: factura.listaProductosConCantidad,
      subtotalConIVA: factura.subtotalConIVA,
      subtotalSinIVA: factura.subtotalSinIVA,
      impuestoIVA: factura.impuestoIVA,
      impuestoICE: factura.impuestoICE,
      impuestoIRBPNR: factura.impuestoIRBPNR,
      pvpReal: factura.pvpReal,
      totalImpuestos: factura.totalImpuestos,
      total: factura.total,
      claveAcceso: factura.claveAcceso,
      formaPago: factura.formaPago,
      guiaRemision: factura.guiaRemision,
      tipoAmbiente: factura.tipoAmbiente,
      tipoEmision: factura.tipoEmision,
      detallesPago: factura.detallesPago,
      isEnabled: factura.isEnabled,
    );
  }


}

// 3- Create a provider
final ordersUseCaseProvider = Provider<OrdersUseCase>(
  (ref) => _OrdersUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(facturaRepositoryProvider),
  
  ),
);
