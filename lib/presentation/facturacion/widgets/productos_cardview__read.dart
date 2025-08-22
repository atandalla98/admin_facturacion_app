import 'package:admin_facturacion_app/core/design/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../state/detalle_factura_state.dart';
import '../state/detalle_product_order_state.dart';

class ProductosCardViewContainerRead extends ConsumerStatefulWidget {
  const ProductosCardViewContainerRead({super.key});

  @override
  ProductosCardViewContainerReadState createState() =>
      ProductosCardViewContainerReadState();
}

class ProductosCardViewContainerReadState
    extends ConsumerState<ProductosCardViewContainerRead> {
  @override
  Widget build(BuildContext context) {
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
    final productOrders = ref.watch(productOrderListProvider);
    final productosConStock = productosSeleccionados
        .where((producto) => obtenerStockSeguro(producto) > 0)
        .toList();

    // Calcular la cantidad total de todos los productos seleccionados
    int cantidadTotal = productosConStock.fold<int>(0, (sum, producto) {
      final cantidad = cantidades[producto] ?? 1;
      return sum + cantidad;
    });

    return productosConStock.isNotEmpty
        ? SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    // color: Colors.blueGrey[50],
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tu lista de Productos',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.025,
                            ),
                      ),
                      Text(
                        'Items Totales: $cantidadTotal',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.025,
                              color: context.theme.colorScheme.onSurface,
                            ),
                      ),
                    ],
                  ),
                ),
                // Lista de productos
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: productosConStock.length,
                  itemBuilder: (context, index) {
                    final producto = productosConStock[index];

                    final productOrder =
                        (index != -1 && index < productOrders.length)
                            ? productOrders[index]
                            : null;
                    final total =
                        double.parse(productOrder?.total.toString() ?? '0');

                    return _buildProductoRow(
                        context,
                        producto,
                        cantidades[producto] ?? 1,
                        total.toStringAsFixed(2) ?? '0' 
                        );
                  },
                ),
              ],
            ),
          )
        : _buildEmptyState(context);
  }

  // Widget para construir una fila de producto

  Widget _buildProductoRow(
    BuildContext context,
    ProductoApiModel producto,
    int cantidad,
    dynamic total,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
      decoration: BoxDecoration(
        // color: const Color.fromARGB(255, 255, 255, 255)!,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Nombre del producto
          Expanded(
            flex: 2,
            child: Text(
              producto.nombre,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.02,
                  ),
            ),
          ),
          Spacer(),
          // Cantidad
          Column(
            children: [
              Text(
                'x $cantidad',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: MediaQuery.of(context).size.width * 0.025,
                    ),
              ),
              Text(
                ' \$ ${total.toString()}',
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: MediaQuery.of(context).size.width * 0.024,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Estado vacío
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          'No hay productos seleccionados',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }

  // Obtener stock seguro
  int obtenerStockSeguro(ProductoApiModel producto) {
    if (producto.tipoProducto == 'SERVICIO') {
      return 1; // Los servicios siempre tienen un stock de 1.
    }
    return double.tryParse(producto.stockAgencias.stockDisponible.toString())
            ?.toInt() ??
        0;
  }
}
