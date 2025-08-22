import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/factura_api_model.dart';
import 'provider/factura_api_provider.dart';

class CreateFacturaScreen extends ConsumerWidget {
  const CreateFacturaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facturaNotifier = ref.read(facturaNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Crear Factura')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            final nuevaFactura = FacturaApiModel(
              informacion: Informacion(
                idFirebase: 'abc123',
                idEmpresa: '2',
                idAgencia: '14',
                idPuntoEmision: '47',
              ),
              factura: Factura(
                fechaEmision: "19/02/2025 10:43:54",
                subtotal: 0.63,
                subtotalConIva: 0.0,
                subtotalSinIva: 0.63,
                valorIva: 0.0,
                descuento: 0.0,
                total: 0.63,
                valorNeto: 0.63,
                usuarioCreacion: "0952838381",
                ivaCodigo: "4",
                cliente: Cliente(
                  cedulaCliente: "1716457724",
                  nombreCliente: "CARLOS ALBERTO",
                  apellidoCliente: "EGAS HIDALGO",
                  emailCliente: "",
                  direccionCliente: "VILLAFLORA",
                  celularCliente: "999",
                ),
                detalles: [
                  Detalle(
                    idProducto: "1710",
                    cantidadProducto: 2.0,
                    precioProducto: 0.3125,
                    ivaPorcentaje: 0,
                    valorSubtotalProducto: 0.625,
                    valorDescuentoProducto: 0.0,
                    valorImpuestoProducto: 0.0,
                    valorTotalProducto: 0.625,
                    porcentajeDescuentoProducto: 0.0,
                    costoProducto: 0.2308,
                    precioFinalProducto: 0.3125,
                    tipoPromocion: "P",
                    codigoPromocion: "1",
                  ),
                ],
                pagos: [
                  Pago(
                    idFormaPago: 13,
                    valorCancelado: 0.63,
                    numeroDocumento: "DFG546FGH54",
                    idServicioBancario: 1,
                  ),
                ],
              ),
            );

            facturaNotifier.addFactura(nuevaFactura);
          },
          child: const Text('Guardar Factura'),
        ),
      ),
    );
  }
}
