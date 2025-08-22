import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../data.dart';
import '../data/facturacion_data_source.dart';
import '../models/factura/producto_factura.dart';

class _FacturaRepository implements FacturaRepository {
  const _FacturaRepository(
    this.contentDataSource,
  );
  final FacturaRepository contentDataSource;

  @override
  Future<FacturaDataModel?> createFactura({
    required String userId,
    required String numeroFactura,
    required String idCliente,
    required String idUsuario,
    required List<ProductoFacturaDataModel> listaProductosConCantidad,
    required List<DetallePagoModelo> detallesPago,
    required String subtotalConIVA,
    required String subtotalSinIVA,
    required String pvpReal,
    required String impuestoIVA,
    required String impuestoICE,
    required String impuestoIRBPNR,
    required String totalImpuestos,
    required String total,
    required String idEmpresa,
    required String claveAcceso,
    required String guiaRemision,
    required String tipoAmbiente,
    required String tipoEmision,
    required String formaPago,
    required bool isEnabled,
  }) {
    return contentDataSource.createFactura(
        userId: userId,
        numeroFactura: numeroFactura,
        idCliente: idCliente,
        idUsuario: idUsuario,
        listaProductosConCantidad: listaProductosConCantidad,
        subtotalConIVA: subtotalConIVA,
        subtotalSinIVA: subtotalSinIVA,
        impuestoICE: impuestoICE,
        impuestoIRBPNR: impuestoIRBPNR,
        impuestoIVA: impuestoIVA,
        pvpReal: pvpReal,
        totalImpuestos: totalImpuestos,
        total: total,
        claveAcceso: claveAcceso,
        guiaRemision: guiaRemision,
        tipoAmbiente: tipoAmbiente,
        tipoEmision: tipoEmision,
        formaPago: formaPago,
        idEmpresa: idEmpresa,
        detallesPago: detallesPago,
        isEnabled: isEnabled,

        );
  }

  @override
  Future<void> deleteFactura(String facturaId) {
    return contentDataSource.deleteFactura(facturaId);
  }

  @override
  Stream<FacturaDataModel> getFactura(String facturaId) {
    return contentDataSource.getFactura(facturaId);
  }

  @override
  Future<List<FacturaDataModel>> getUserFacturas(String uid) {
    return contentDataSource.getUserFacturas(uid);
  }

  @override
  Future<void> updateFactura(FacturaDataModel factura) {
    return contentDataSource.updateFactura(factura);
  }

  @override
  Stream<List<FacturaDataModel>> getFacturasStream(String idEmpresa) {
    return contentDataSource.getFacturasStream(idEmpresa);
  }
}

final facturaRepositoryProvider = Provider<FacturaRepository>(
  (ref) => _FacturaRepository(
    ref.watch(facturaDataSourceProvider),
  ),
);
