import 'package:admin_facturacion_app/data/models/factura/producto_factura.dart';

import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../data.dart';

abstract interface class FacturaRepository {
  Stream<List<FacturaDataModel>> getFacturasStream(String idEmpresa);
  Future<List<FacturaDataModel>> getUserFacturas(String uid);
  Stream<FacturaDataModel> getFactura(String facturaId);

  Future<FacturaDataModel?> createFactura({
    required String userId,
    required String numeroFactura,
    required String idCliente,
    required String idEmpresa,
    required String idUsuario,
    required List<ProductoFacturaDataModel> listaProductosConCantidad,
    required String subtotalConIVA,
    required String subtotalSinIVA,
    required String pvpReal,
    required String impuestoIVA,
    required String impuestoICE,
    required String impuestoIRBPNR,
    required String totalImpuestos,
    required String total,
    required String claveAcceso,
    required String guiaRemision,
    required String tipoAmbiente,
    required String tipoEmision,
    required String formaPago,
    required List<DetallePagoModelo> detallesPago,
    required bool isEnabled,
  });

  Future<void> deleteFactura(String facturaId);
  Future<void> updateFactura(FacturaDataModel factura);
}
