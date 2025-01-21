import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../administrador/productos/state/producto_state.dart';
import '../state/detalle_factura_state.dart';

class ProductosBottomSheet extends ConsumerWidget {
  const ProductosBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final productosAsyncValue =
        ref.watch(productosStateProvider(selectedEmpresaId ?? ''));
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    const String defaultImage =
        'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg'; // Imagen por defecto

    double totalPrice = productosSeleccionados.fold(
      0.0,
      (previousValue, producto) {
        final double precio = double.tryParse(producto.precio) ?? 0;
        return previousValue + precio;
      },
    );

    return productosAsyncValue.when(
      data: (productosData) {
        if (productosData.isEmpty) {
          return const Center(
            child: Text('No hay productos disponibles'),
          );
        }

        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Lista de Productos',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: ScreenSize.height(context) * 0.02,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: productosData.length,
                      itemBuilder: (context, index) {
                        final producto = productosData[index];
                        final isSelected = productosSeleccionados
                            .any((p) => p.uid == producto.uid);
                        final int stockProducto =
                            int.tryParse(producto.stock) ?? 0;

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
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: isSelected
                                  ? BorderSide(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      width: 2,
                                    )
                                  : BorderSide.none,
                            ),
                            color: stockProducto == 0
                                ? Colors.grey.shade900
                                : Theme.of(context).cardColor,
                            elevation: isSelected ? 8 : 4,
                            shadowColor: Colors.black45,
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Stack(
                                  children: [
                                    // Contenedor de carga mientras se carga la imagen
                                    Container(
                                      width: 60,
                                      height: 60,
                                      color: Colors.grey.shade300,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                    // Imagen del producto o imagen por defecto
                                    Image.network(
                                      producto.imagen ?? defaultImage,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null)
                                          return child;
                                        return Container(
                                          width: 60,
                                          height: 60,
                                          color: Colors.grey.shade300,
                                          child: const Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.network(
                                          defaultImage,
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              title: Text(
                                producto.nombre,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          ScreenSize.height(context) * 0.018,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                    ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Precio: \$${producto.precio}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurfaceVariant,
                                          fontSize: ScreenSize.height(context) *
                                              0.016,
                                        ),
                                  ),
                                  Text(
                                    stockProducto > 0
                                        ? 'Stock: ${producto.stock}'
                                        : 'Sin Stock',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: stockProducto == 0
                                              ? Colors.redAccent
                                              : Theme.of(context)
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                          fontSize: ScreenSize.height(context) *
                                              0.016,
                                        ),
                                  ),
                                ],
                              ),
                              trailing: isSelected
                                  ? Icon(
                                      Icons.check_circle,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    )
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Espacio condicional basado en si hay productos seleccionados
                  SizedBox(height: productosSeleccionados.isNotEmpty ? 65 : 0),
                ],
              ),
            ),

            // Resumen flotante para mostrar el total seleccionado
            if (productosSeleccionados.isNotEmpty)
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color:
                        const Color.fromARGB(255, 87, 140, 89).withOpacity(1),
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
                          style: context.typography.headlineMedium?.copyWith(
                            color: Theme.of(context).colorScheme.surface,
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenSize.height(context) * 0.018,
                          ),
                        ),
                      ),
                      Text(
                        'Total: \$${totalPrice.toStringAsFixed(2)}',
                        style: context.typography.headlineMedium?.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenSize.height(context) * 0.018,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          const Center(child: Text('Error cargando productos')),
    );
  }
}
