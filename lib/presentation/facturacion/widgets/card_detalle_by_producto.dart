import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../administrador/home/models/product_order.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../state/detalle_factura_state.dart';

class CardDetalleProducto extends ConsumerWidget {
  final ProductoApiModel producto;

  const CardDetalleProducto({super.key, required this.producto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cantidad = ref.watch(
        cantidadesProvider.select((cantidades) => cantidades[producto] ?? 1));
    final detallesAsync = ref.watch(detallesPagoProvider);

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(producto.nombre.toUpperCase(),
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.025,
                        fontWeight: FontWeight.bold)),
                Text('x ${cantidad.toString()}',
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.03,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(
              height: 6,
            ),
            detallesAsync.when(
              data: (detalles) {
                final detalleProducto = detalles.firstWhere(
                  (detalle) => detalle.producto == producto.nombre,
                  orElse: () => ProductOrder(
                      codigo: '',
                      producto: '',
                      cantidadCaja: '',
                      bonificacionCaja: '',
                      precioCaja: '',
                      precioFinal: '',
                      desc: '',
                      descVal: '',
                      impuestos: '',
                      subtotal: '',
                      total: '',
                      costo: '',
                      utilidad: '',
                      div: '',
                      pvpr: ''),
                );

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // DetalleProductoItem(
                    //   label: 'Subtotal con IVA:',
                    //   value: '\$${detalleProducto.subtotalConIVA.toStringAsFixed(4)}',
                    // ),
                    // DetalleProductoItem(
                    //   label: 'Subtotal sin IVA:',
                    //   value: '\$${detalleProducto.subtotalSinIVA.toStringAsFixed(4)}',
                    // ),
                    // DetalleProductoItem(
                    //   label: 'Impuesto IVA:',
                    //   value: '\$${detalleProducto.impuestoIVA.toStringAsFixed(4)}',
                    // ),
                    // DetalleProductoItem(
                    //   label: 'Impuesto ICE:',
                    //   value: '\$${detalleProducto.impuestoICE.toStringAsFixed(4)}',
                    // ),
                    // DetalleProductoItem(
                    //   label: 'Impuesto IRBPNR:',
                    //   value: '\$${detalleProducto.impuestoIRBPNR.toStringAsFixed(4)}',
                    // ),
                    // Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Etiqueta a la izquierda
                          Text(
                            "Total:",
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.026,
                                fontWeight: FontWeight.w400),
                          ),
                          // Valor a la derecha
                          Text(
                            '\$${detalleProducto.total}',
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.026,
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (error, _) =>
                  const Text('Error en el cálculo del producto'),
            ),
          ],
        ),
      ),
    );
  }
}

class DetalleProductoItem extends StatelessWidget {
  final String label;
  final String value;

  const DetalleProductoItem(
      {Key? key, required this.label, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Etiqueta a la izquierda
          Text(
            label,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.02,
                fontWeight: FontWeight.w400),
          ),
          // Valor a la derecha
          Text(
            value,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.02,
                fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
