import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/factura_api_model.dart';
import 'provider/factura_api_provider.dart';

class FacturaListScreen extends ConsumerWidget {
  const FacturaListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facturasState = ref.watch(facturaNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Facturas')),
      body: facturasState.when(
        data: (facturas) {
          if (facturas.isEmpty) {
            return const Center(child: Text("No hay facturas disponibles"));
          }
          return ListView.builder(
            itemCount: facturas.length,
            itemBuilder: (context, index) {
              final factura = facturas[index];
              return ListTile(
                title: Text('Factura ID: ${factura.informacion.idFirebase}'),
                subtitle: Column(
                  children: [
                    Text(
                        'Total: \$${factura.factura.total.toStringAsFixed(2)}'),
                        Text(
                        'Factura: \$${factura.factura.cliente.apellidoCliente}'),
                        
                  ],
                ),

              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final factura = FacturaApiModel(
            informacion: Informacion(
              idFirebase: "abc123",
              idEmpresa: "2",
              idAgencia: "14",
              idPuntoEmision: "47",
            ),
            factura: Factura(
              fechaEmision: "27/02/2025 14:30:00",
              subtotal: 10.0,
              subtotalConIva: 12.0,
              subtotalSinIva: 10.0,
              valorIva: 2.0,
              descuento: 0.0,
              total: 12.0,
              valorNeto: 12.0,
              usuarioCreacion: "admin",
              ivaCodigo: "4",
              cliente: Cliente(
                cedulaCliente: "1234567890",
                nombreCliente: "Juan",
                apellidoCliente: "Pérez",
                emailCliente: "juan@example.com",
                direccionCliente: "Calle Falsa 123",
                celularCliente: "0987654321",
              ),
              detalles: [
                Detalle(
                  idProducto: "123",
                  cantidadProducto: 1.0,
                  precioProducto: 10.0,
                  ivaPorcentaje: 12.0,
                  valorSubtotalProducto: 10.0,
                  valorDescuentoProducto: 0.0,
                  valorImpuestoProducto: 2.0,
                  valorTotalProducto: 12.0,
                  porcentajeDescuentoProducto: 0.0,
                  costoProducto: 8.0,
                  precioFinalProducto: 10.0,
                  tipoPromocion: "P",
                  codigoPromocion: "1",
                ),
              ],
              pagos: [
                Pago(
                  idFormaPago: 1,
                  valorCancelado: 12.0,
                  numeroDocumento: "XYZ123456",
                  idServicioBancario: 1,
                ),
              ],
            ),
          );

          await ref.read(facturaNotifierProvider.notifier).addFactura(factura);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
