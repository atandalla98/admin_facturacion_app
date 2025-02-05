import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/presentation/administrador/home/models/producto_api_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import '../../productos/state/producto_state.dart';
import '../state/home_state.dart';
import '../utils/stock_real_time_text.dart';

class HomeProductosResultados extends ConsumerStatefulWidget {
  final List<ProductoApiModel> productosResultados;

  const HomeProductosResultados({
    super.key,
    required this.productosResultados,
  });

  @override
  HomeProductosResultadosState createState() => HomeProductosResultadosState();
}

class HomeProductosResultadosState
    extends ConsumerState<HomeProductosResultados>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward(); // Iniciar la animación al abrir el widget
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onItemTap(ProductoApiModel producto) {
    final cantidades = ref.read(cantidadesProvider);
    final cantidadActual = cantidades[producto] ?? 0;
    final stockDisponible =
        double.tryParse(producto.stockAgencias.first.stockDisponible)
                ?.toInt() ??
            0;

    if (cantidadActual < stockDisponible) {
      // Incrementar cantidad si no excede el stock
      ref
          .read(cantidadesProvider.notifier)
          .setCantidad(producto, cantidadActual + 1);

      // Agregar el producto al carrito si aún no está
      if (!ref
          .read(productosSeleccionadosProvider)
          .any((p) => p.idProducto == producto.idProducto)) {
        ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
        ref.read(showProductosResultadosProvider.notifier).state = false;
        ref.read(searchProductoQueryProvider.notifier).state = '';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final empresa = ref.watch(empresaProvider);
    final idAgencia = empresa?.idAgencia;
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          // color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: widget.productosResultados.map((producto) {
            final isSelected = ref
                .read(productosSeleccionadosProvider)
                .any((p) => p.idProducto == producto.idProducto);
            // 🔹 Validación eficiente de `stockAgencias`
            final int stockProducto = producto.tipoProducto == 'SERVICIO'
                ? 1
                : (producto.stockAgencias.isNotEmpty
                    ? double.tryParse(
                                producto.stockAgencias.first.stockDisponible)
                            ?.toInt() ??
                        0
                    : 0);

            // 🔹 Validación eficiente de `preciosAgencias`
            final String precioProducto = producto.preciosAgencias.isNotEmpty
                ? producto.preciosAgencias.first.precio
                : 'N/A'; // Si no hay precios, mostrar "N/A"

            // 🔹 Validación eficiente de `impuestos`
            final String impuestosTexto = producto.impuestos.isNotEmpty
                ? producto.impuestos
                    .map((impuesto) =>
                        '${impuesto.nombreImpuesto}: ${impuesto.valorImpuesto}%')
                    .join(', ')
                : 'Sin Impuestos';

            return GestureDetector(
              onTap: stockProducto > 0 ? () => _onItemTap(producto) : null,
              child: AnimatedContainer(
                margin:
                    const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6),
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color.fromARGB(255, 229, 229, 229)
                      : context.theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: isSelected
                      ? Border.all(
                          color: Color.fromARGB(255, 179, 179, 179),
                          width: 2,
                        )
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? context.theme.colorScheme.primary.withOpacity(0.2)
                          : Colors.black26,
                      blurRadius: 2,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            producto.nombre.toUpperCase(),
                            style: context.typography.headlineMedium?.copyWith(
                              fontSize: ScreenSize.width(context) * 0.02,
                              fontWeight: FontWeight.w600,
                              color: context.theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (producto.tipoProducto !=
                              'SERVICIO') // Oculta el stock si es un servicio
                            Text(
                              'Stock: ${producto.stockAgencias.isNotEmpty ? producto.stockAgencias.first.stockDisponible : "Sin Stock"}',
                              style: TextStyle(
                                fontSize: ScreenSize.width(context) * 0.015,
                                color: stockProducto > 0
                                    ? Colors.grey[700]
                                    : Colors.redAccent,
                                decoration: stockProducto > 0
                                    ? null
                                    : TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          'Cantidad: ${ref.watch(cantidadesProvider)[producto] ?? 0}',
                          style: TextStyle(
                            fontSize: ScreenSize.width(context) * 0.018,
                            fontWeight: FontWeight.bold,
                            color: context.theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          '\$${precioProducto}',
                          style: TextStyle(
                            fontSize: ScreenSize.width(context) * 0.02,
                            fontWeight: FontWeight.bold,
                            color: context.theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: Icon(
                        Icons.add_circle_outline,
                        color: stockProducto > 0 ? Colors.green : Colors.grey,
                      ),
                      onPressed:
                          stockProducto > 0 ? () => _onItemTap(producto) : null,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
