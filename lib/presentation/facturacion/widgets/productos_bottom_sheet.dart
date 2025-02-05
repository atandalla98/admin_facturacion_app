import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../administrador/home/state/productos_state.dart';
import '../state/detalle_factura_state.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ProductosBottomSheet extends ConsumerWidget {
  const ProductosBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productosState = ref.watch(productoNotifierProvider);

    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);

    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    const String defaultImage =
        'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg';

    final totalGeneral = ref.watch(totalPagoProvider);

    // double totalPrice = productosSeleccionados.fold(
    //   0.0,
    //   (previousValue, producto) {
    //     final double precio = double.tryParse(producto.precio) ?? 0;
    //     return previousValue + precio;
    //   },
    // );

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Lista de Productos',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: ScreenSize.height(context) * 0.018,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: productosState.when(
                  data: (productos) {
                    if (productos.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("No hay productos disponibles."),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () async {
                                await ref
                                    .read(productoNotifierProvider.notifier)
                                    .fetchAndSaveProductos();
                              },
                              child: const Text("Cargar Productos"),
                            ),
                          ],
                        ),
                      );
                    }

                    return MasonryGridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      itemCount: productos.length,
                      itemBuilder: (context, index) {
                        final producto = productos[index];
                        final isSelected = productosSeleccionados
                            .any((p) => p.idProducto == producto.idProducto);

                        final int stockProducto = (() {
                          try {
                            final stockStr = producto.stockAgencias.isNotEmpty
                                ? producto.stockAgencias.first.stockDisponible
                                : '0';

                            final double stockDouble =
                                double.tryParse(stockStr) ?? 0.0;
                            return stockDouble
                                .round(); // Redondea al entero más cercano
                          } catch (e) {
                            return 0; // En caso de error, retorna 0 como valor seguro
                          }
                        })();

                        return GestureDetector(
                          onTap: stockProducto > 0
                              ? () {
                                  if (isSelected) {
                                    ref
                                        .read(productosSeleccionadosProvider
                                            .notifier)
                                        .removeProducto(producto);
                                    ref
                                        .read(cantidadesProvider.notifier)
                                        .removeProducto(producto);
                                  } else {
                                    ref
                                        .read(productosSeleccionadosProvider
                                            .notifier)
                                        .addProducto(producto);
                                    ref
                                        .read(cantidadesProvider.notifier)
                                        .setCantidad(producto, 1);
                                  }
                                }
                              : null,
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: isSelected
                                  ? const BorderSide(
                                      color: Color.fromARGB(255, 215, 161, 68),
                                      width: 6,
                                    )
                                  : BorderSide.none,
                            ),
                            elevation: isSelected ? 8 : 4,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      producto.codigoFranquicia.isNotEmpty
                                          ? producto.codigoFranquicia
                                          : defaultImage,
                                      width: double.infinity,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.18,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.network(
                                          defaultImage,
                                          width: double.infinity,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.18,
                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    producto.nombre.toUpperCase(),
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.016,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Precio: \$${producto.preciosAgencias.isNotEmpty ? producto.preciosAgencias.first.precio : 'N/A'}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurfaceVariant,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.014,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    stockProducto > 0
                                        ? 'Stock: $stockProducto'
                                        : 'Sin Stock',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: stockProducto == 0
                                              ? const Color.fromARGB(
                                                  255, 220, 61, 61)
                                              : Theme.of(context)
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                          fontWeight: FontWeight.bold,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Error: $e"),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () async {
                            await ref
                                .read(productoNotifierProvider.notifier)
                                .fetchAndSaveProductos();
                          },
                          child: const Text("Reintentar"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: productosSeleccionados.isNotEmpty ? 65 : 0),
            ],
          ),
        ),
        if (productosSeleccionados.isNotEmpty)
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 87, 140, 89).withOpacity(1),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${productosSeleccionados.length} productos seleccionados',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.surface,
                              fontWeight: FontWeight.bold,
                              fontSize: ScreenSize.height(context) * 0.018,
                            ),
                      ),
                    ),
                    Text(
                      'Total: \$${totalGeneral.total}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.surface,
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenSize.height(context) * 0.018,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Positioned(
          top: 12,
          right: 12,
          child: IconButton(
            icon: CircleAvatar(
                radius: ScreenSize.height(context) * 0.018,
                backgroundColor: Colors.grey.shade400,
                child: Icon(
                  Icons.close,
                  size: ScreenSize.height(context) * 0.02,
                )),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );
  }
}
