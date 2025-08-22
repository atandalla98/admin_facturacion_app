import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import '../../productos/state/producto_state.dart';
import '../models/producto_api_model.dart';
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
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();

    _scrollController = ScrollController(); // Controlador del scroll
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTap(ProductoApiModel producto) {
    final cantidades = ref.read(cantidadesProvider);
    final cantidadActual = cantidades[producto] ?? 0;
    final stockDisponible =
        double.tryParse(producto.stockAgencias.stockDisponible.toString())
                ?.toInt() ??
            0;

    if (cantidadActual < stockDisponible) {
      ref
          .read(cantidadesProvider.notifier)
          .setCantidad(producto, cantidadActual + 1);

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
    // 🔹 Animación del título
    Widget title = const Text(
      'Lista de Productos',
      style: TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 32,
        color: Color(0xFF666870),
        height: 1,
        letterSpacing: -1,
      ),
    );

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        height: 600,
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: title,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Scrollbar(
                controller: _scrollController,
                thickness: 6,
                radius: const Radius.circular(10),
                thumbVisibility: true,
                child: ListView.builder(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: widget.productosResultados.length,
                  cacheExtent:
                      1000.0, // Ajusta este valor según tus necesidades
                  itemBuilder: (context, index) {
                    final producto = widget.productosResultados[index];
                    final cantidad =
                        ref.watch(cantidadesProvider)[producto] ?? 0;
                    final isSelected = ref
                        .read(productosSeleccionadosProvider)
                        .any((p) => p.idProducto == producto.idProducto);

                    final int stockProducto =
                        producto.tipoProducto == 'SERVICIO'
                            ? 1
                            : (producto.stockAgencias.stockDisponible
                                    .toString()
                                    .isNotEmpty
                                ? producto.stockAgencias.stockDisponible.toInt()
                                : 0);

                    final String precioProducto =
                        producto.preciosAgencias.precio.isNotEmpty
                            ? producto.preciosAgencias.precio
                            : 'N/A';

                    return GestureDetector(
                      onTap:
                          stockProducto > 0 ? () => _onItemTap(producto) : null,
                      child: AnimatedContainer(
                        margin: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 6),
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 30),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color.fromARGB(255, 229, 229, 229)
                              : context.theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: isSelected
                              ? Border.all(
                                  color:
                                      const Color.fromARGB(255, 179, 179, 179),
                                  width: 2,
                                )
                              : null,
                          boxShadow: [
                            BoxShadow(
                              color: isSelected
                                  ? context.theme.colorScheme.primary
                                      .withOpacity(0.2)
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
                                    style: context.typography.headlineMedium
                                        ?.copyWith(
                                      fontSize:
                                          ScreenSize.width(context) * 0.02,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          context.theme.colorScheme.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  if (producto.tipoProducto != 'SERVICIO')
                                    Text(
                                      'Stock: ${stockProducto > 0 ? stockProducto : "Sin Stock"}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize:
                                            ScreenSize.width(context) * 0.015,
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
                                  '\$${precioProducto}',
                                  style: TextStyle(
                                    fontSize: ScreenSize.width(context) * 0.02,
                                    fontWeight: FontWeight.bold,
                                    color: context.theme.colorScheme.onSurface,
                                  ),
                                ),
                                if (cantidad > 0)
                                  Text(
                                    'Agregado: ${cantidad}',
                                    style: TextStyle(
                                      fontSize:
                                          ScreenSize.width(context) * 0.014,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          context.theme.colorScheme.onSurface,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 800.ms, curve: Curves.easeOutQuad)
                          .shimmer(duration: 1000.ms, color: Colors.white12)
                          .move(
                              begin: const Offset(-16, 0),
                              curve: Curves.easeOutQuad)
                          .scaleXY(
                              begin: 0.95,
                              end: 1.0,
                              duration: 300.ms), // Efecto de crecimiento sutil
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
