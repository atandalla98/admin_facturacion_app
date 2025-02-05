import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/presentation/administrador/home/models/producto_api_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../../core/design/screens.dart';
import '../../../domain/domain.dart';
import '../../administrador/home/models/product_order.dart';
import '../../administrador/home/service/plan_comercial_service.dart';
import '../../administrador/home/utils/calcular_planes_productos.dart';
import '../../administrador/home/widgets/home_pos_stock_alerta.dart';
import '../state/detalle_factura_state.dart';
import 'dialogo_eliminar_producto.dart';

int obtenerStockSeguro(ProductoApiModel producto) {
  if (producto.tipoProducto == 'SERVICIO') {
    return 1; // Los servicios siempre tienen un stock de 1.
  }

  // Verifica si hay datos en stockAgencias antes de acceder
  if (producto.stockAgencias.isNotEmpty) {
    return double.tryParse(producto.stockAgencias.first.stockDisponible)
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
// Provider que trae TODOS los productos y planes (con su mapa)
    final productosYPlanesState = ref.watch(productosFiltradosNotifierProvider);
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);

    final productosConStock = productosSeleccionados
        .where((producto) => obtenerStockSeguro(producto) > 0)
        .toList();

    return productosYPlanesState.when(
      data: (data) {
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
                                // Para cada producto en stock se consulta si tiene plan.
                                ...productosConStock.map((producto) {
                                  // Determina si el producto tiene descuento (plan) usando el mapa.
                                  final bool tienePlan = data
                                          .planInfoMap[producto.idProducto]
                                          ?.isNotEmpty ??
                                      false;

                                  final calculoTotales = ref
                                      .watch(calculoTotalesProvider(producto));

                                  return calculoTotales.when(
                                    data: (detalle) {
                                      return _buildTableRow(
                                        context,
                                        producto,
                                        cantidades[producto] ?? 1,
                                        detalle?.total ?? '0',
                                        tienePlan,
                                      );
                                    },
                                    loading: () {
                                      return _buildTableRow(
                                        context,
                                        producto,
                                        cantidades[producto] ?? 1,
                                        'Cargando...',
                                        tienePlan,
                                      );
                                    },
                                    error: (error, stack) {
                                      return _buildTableRow(
                                        context,
                                        producto,
                                        cantidades[producto] ?? 1,
                                        'Error',
                                        tienePlan,
                                      );
                                    },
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
      },
      loading: () => _buildEmptyState(context),
      error: (error, stack) =>
          Center(child: Text("Error al cargar productos: $error")),
    );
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
        3: const FlexColumnWidth(1),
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
      int cantidad, String total, bool tienePlan,) {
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
                  fontSize: MediaQuery.of(context).size.width * 0.025,
                  color: context.theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Center(child: _buildQuantitySelector(context, producto, cantidad, tienePlan)),
        Center(
          child: Text(
            '\$${producto.preciosAgencias.first.precio}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: context.theme.colorScheme.onSurface,
                  fontSize: MediaQuery.of(context).size.width * 0.025,
                ),
          ),
        ),
        Center(
          child: total == 'Cargando...' || total == 'Error'
              ? Text(
                  total,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.theme.colorScheme.onSurface,
                        fontSize: MediaQuery.of(context).size.width * 0.025,
                      ),
                )
              : Text(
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
      BuildContext context, ProductoApiModel producto, int cantidad, bool tienePlan) {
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
          
          if (tienePlan)
          InkWell(
           onTap: () {
              // Usamos el provider de productos y planes para obtener el planInfoMap.
              final productosYPlanes =
                  ref.read(productosFiltradosNotifierProvider);
              // Si el provider ya tiene data, procedemos.
              productosYPlanes.whenData((data) {
                final List<PlanInfo> planInfos =
                    data.planInfoMap[producto.idProducto] ?? [];
                if (planInfos.isNotEmpty) {
                  final order = calcularPlanesProductos(
                    cantidad: cantidad,
                    planInfos: planInfos,
                    producto: producto,
                  );
                  showOrderDialog(context, order);
                  // _mostrarPlanesDialog(context, producto, planInfos);
                } else {
                  // Opcional: mostrar un mensaje si no hay planes
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Este producto no tiene planes asignados.")),
                  );
                }
              });
            },
            child: Container(
              width: ScreenSize.height(context) * 0.03,
              height: ScreenSize.height(context) * 0.03,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: const BorderRadius.all(Radius.circular(8)),
              ),
              child: Center(
                child: Icon(
                  Icons.card_giftcard_rounded,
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
          Container(
            width: ScreenSize.width(context) * 0.06,
            child: Text(
              '$cantidad',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.onSurface,
                    fontSize: ScreenSize.height(context) * 0.018,
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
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

  // Función que muestra el diálogo con la información de la orden
void showOrderDialog(BuildContext context, ProductOrder order) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          // Usamos SingleChildScrollView en caso de que la información sea extensa
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Código: ${order.codigo}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text("Producto: ${order.producto}"),
                const SizedBox(height: 8),
                Text("Cantidad por Caja: ${order.cantidadCaja}"),
                const SizedBox(height: 8),
                if (order.bonificacionCaja != null)
                  Text("Bonificación Caja: ${order.bonificacionCaja}"),
                const SizedBox(height: 8),
                Text("Precio Caja: ${order.precioCaja}"),
                const SizedBox(height: 8),
                Text("Precio Final: ${order.precioFinal}"),
                const SizedBox(height: 8),
                Text("Descuento: ${order.desc}"),
                const SizedBox(height: 8),
                Text("Valor Descuento: ${order.descVal}"),
                const SizedBox(height: 8),
                Text("Impuestos: ${order.impuestos}"),
                const SizedBox(height: 8),
                Text("Subtotal: ${order.subtotal}"),
                const SizedBox(height: 8),
                Text("Total: ${order.total}"),
                const SizedBox(height: 8),
                Text("Costo: ${order.costo}"),
                const SizedBox(height: 8),
                Text("Utilidad: ${order.utilidad}"),
                const SizedBox(height: 8),
                Text("Divisa: ${order.div}"),
                const SizedBox(height: 8),
                Text("PVPR: ${order.pvpr}"),
                const SizedBox(height: 16),
                // Botón para cerrar el diálogo
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("Cerrar"),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

   /// Función que muestra un diálogo con los planes asociados al producto.
  void _mostrarPlanesDialog(BuildContext context, ProductoApiModel producto, List<PlanInfo> planInfos) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Planes para ${producto.nombre}"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: planInfos.map((planInfo) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Cabecera: ${planInfo.cabeceraNombre}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      ...planInfo.promociones.map((promo) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                          child: Text(
                            "Promoción: ${promo.tipoPromocionProducto} - Precio: ${promo.precioPromocionProducto}",
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      }).toList(),
                      const Divider(),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cerrar"),
            ),
          ],
        );
      },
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
