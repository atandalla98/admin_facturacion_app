import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/widgets/home_pos_stock_alerta.dart';
import '../state/detalle_factura_state.dart';
import '../state/detalle_product_order_state.dart';
import 'dialogo_eliminar_producto.dart';
import 'dialogo_table_cantidad.dart';

int obtenerStockSeguro(ProductoApiModel producto) {
  if (producto.tipoProducto == 'SERVICIO') {
    return 1; // Los servicios siempre tienen un stock de 1.
  }

  // Verifica si hay datos en stockAgencias antes de acceder
  if (producto.stockAgencias.stockDisponible.toString().isNotEmpty) {
    return double.tryParse(producto.stockAgencias.stockDisponible.toString())
            ?.toInt() ??
        0;
  }

  return 0; // Si no hay stock registrado, retorna 0.
}

class ProductosCardViewTable extends ConsumerStatefulWidget {
  const ProductosCardViewTable({super.key});

  @override
  ProductosCardViewTableState createState() => ProductosCardViewTableState();
}

class ProductosCardViewTableState
    extends ConsumerState<ProductosCardViewTable> {
  @override
  Widget build(BuildContext context) {
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
    final productOrders = ref.watch(productOrderListProvider);

    final productosConStock = productosSeleccionados
        .where((producto) => obtenerStockSeguro(producto) > 0)
        .toList();

    return productosConStock.isNotEmpty
        ? SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255)
                        .withOpacity(0.1),
                  ),
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  child: Center(
                    child: Text(
                      'Tus Productos',
                      style: context.typography.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: ScreenSize.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.01
                            : ScreenSize.isTablet(context)
                                ? MediaQuery.of(context).size.width * 0.025
                                : MediaQuery.of(context).size.width * 0.025,
                      ),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width *
                        (ScreenSize.isMobile(context)
                            ? 1.2
                            : ScreenSize.isTablet(context)
                                ? 1.0
                                : 0.8),
                    child: Column(
                      children: [
                        Table(
                          defaultVerticalAlignment:
                              TableCellVerticalAlignment.middle,
                          columnWidths: _getColumnWidths(context),
                          children: [
                            _buildTableHeader(context),
                            ...productosConStock.map((producto) {
                              final index =
                                  productosSeleccionados.indexOf(producto);
                              // Verificamos si hay datos suficientes en `productOrders`
                              final productOrder =
                                  (index != -1 && index < productOrders.length)
                                      ? productOrders[index]
                                      : null;
                              final total = double.parse(
                                  productOrder?.total.toString() ?? '0');
                              return _buildTableRow(
                                  context,
                                  producto,
                                  cantidades[producto] ?? 1,
                                  total.toStringAsFixed(2) ?? '0' 
                                  );
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        : _buildEmptyState(context);
  }

  Map<int, TableColumnWidth> _getColumnWidths(BuildContext context) {
    if (ScreenSize.isMobile(context)) {
      return {
        0: const FlexColumnWidth(3),
        1: const FlexColumnWidth(3),
        2: const FlexColumnWidth(1),
        3: const FlexColumnWidth(1),
      };
    } else if (ScreenSize.isTablet(context)) {
      return {
        0: const FlexColumnWidth(2.2),
        1: const FlexColumnWidth(2),
        2: const FlexColumnWidth(1),
        3: const FlexColumnWidth(1.2),
      };
    } else {
      return {
        0: const FlexColumnWidth(2),
        1: const FlexColumnWidth(1.5),
        2: const FlexColumnWidth(1.5),
        3: const FlexColumnWidth(1.5),
      };
    }
  }

  TableRow _buildTableHeader(BuildContext context) {
    return TableRow(
      decoration: BoxDecoration(
        color: context.theme.colorScheme.onTertiary,
        boxShadow: [
          const BoxShadow(
            blurRadius: 1,
            spreadRadius: 1,
          )
        ],
      ),
      children: [
        _buildHeaderCell(context, 'Producto'),
        _buildHeaderCell(context, 'Cantidad'),
        _buildHeaderCell(context, 'Precio'),
        _buildHeaderCell(context, 'Total'),
      ],
    );
  }

  Widget _buildHeaderCell(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.theme.colorScheme.onSurface,
                fontSize: MediaQuery.of(context).size.width * 0.025,
              ),
        ),
      ),
    );
  }

  TableRow _buildTableRow(BuildContext context, ProductoApiModel producto,
      int cantidad, String total) {
    return TableRow(
      decoration: BoxDecoration(
        color: context.theme.colorScheme.onInverseSurface,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10),
          child: Text(
            producto.nombre.toUpperCase(),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: MediaQuery.of(context).size.width * 0.020,
                  color: context.theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Center(child: _buildQuantitySelector(context, producto, cantidad)),
        Center(
          child: Text(
            '\$${double.parse(producto.preciosAgencias.precio).toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: context.theme.colorScheme.onSurface,
                  fontSize: MediaQuery.of(context).size.width * 0.025,
                ),
          ),
        ),
        Center(
          child: Text(
            '\$${total}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.theme.colorScheme.onSurface,
                  fontSize: MediaQuery.of(context).size.width * 0.025,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuantitySelector(
      BuildContext context, ProductoApiModel producto, int cantidad) {
    final int stockProducto = obtenerStockSeguro(producto);
    final bool esServicio = producto.tipoProducto == "SERVICIO";

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () {
              mostrarDialogoEliminarProducto(context, producto, () {
                ref
                    .read(productosSeleccionadosProvider.notifier)
                    .removeProducto(producto);
                ref.read(cantidadesProvider.notifier).removeProducto(producto);
                // Navigator.of(context).pop();
              });
            },
            child: Container(
              width: ScreenSize.height(context) * 0.03,
              height: ScreenSize.height(context) * 0.03,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 197, 55, 45),
                borderRadius: const BorderRadius.all(Radius.circular(8)),
              ),
              child: Center(
                child: Icon(
                  Icons.delete_rounded,
                  color: context.theme.colorScheme.surface,
                  size: ScreenSize.height(context) * 0.018,
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),
          // Botón para disminuir la cantidad
          InkWell(
            onTap: () {
              if (cantidad > 1) {
                ref
                    .read(cantidadesProvider.notifier)
                    .setCantidad(producto, cantidad - 1);
              }
            },
            child: Container(
              width: ScreenSize.height(context) * 0.03,
              height: ScreenSize.height(context) * 0.03,
              decoration: BoxDecoration(
                color: context.theme.colorScheme.secondary.withOpacity(0.1),
                borderRadius: const BorderRadius.all(Radius.circular(8)),
              ),
              child: Center(
                child: Icon(
                  Icons.remove,
                  color: context.theme.colorScheme.onSurface,
                  size: ScreenSize.height(context) * 0.018,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () =>
                mostrarDialogoCantidad(ref, context, producto, cantidad),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                cantidad.toString(),
                style: TextStyle(
                  color: context.theme.colorScheme.onSurface,
                  fontSize: ScreenSize.height(context) * 0.018,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Botón para aumentar la cantidad
          InkWell(
            onTap: () {
              if (esServicio || cantidad < stockProducto) {
                ref
                    .read(cantidadesProvider.notifier)
                    .setCantidad(producto, cantidad + 1);
              } else {
                homePosStockAlerta(context, producto);
              }
            },
            child: Container(
              width: ScreenSize.height(context) * 0.03,
              height: ScreenSize.height(context) * 0.03,
              decoration: BoxDecoration(
                color: context.theme.colorScheme.secondary.withOpacity(0.1),
                borderRadius: const BorderRadius.all(Radius.circular(8)),
              ),
              child: Center(
                child: Icon(
                  esServicio || stockProducto > cantidad
                      ? Icons.add
                      : Icons.block,
                  color: esServicio || stockProducto > cantidad
                      ? context.theme.colorScheme.onSurface
                      : Color.fromARGB(255, 197, 55, 45),
                  size: ScreenSize.height(context) * 0.018,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      color: context.theme.cardColor,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Lottie.asset(
              'assets/animations/bee-lottie2.json',
              width: ScreenSize.width(context) * 0.3,
              repeat: true,
            ),
            const SizedBox(height: 8),
            Text(
              'No has agregado productos',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.black54,
                    fontSize: ScreenSize.height(context) * 0.02,
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
