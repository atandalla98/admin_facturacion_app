import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/entity/entity.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../profile/state/profile_state.dart';
import '../state/producto_state.dart';
import '../widgets/buscar_producto.dart';
import '../widgets/producto_card.dart';

final filtroProductosProvider = StateProvider<String>((ref) => 'Todos');
final searchProductosListQueryProvider = StateProvider.autoDispose<String>((ref) => '');

class ProductosPage extends ConsumerWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = ScrollController();
    final currentUser = ref.watch(currentUserStateProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final productosAsync = ref.watch(productosStateProvider(selectedEmpresaId ?? ''));
    final searchQuery = ref.watch(searchProductosListQueryProvider);
    final filtroSeleccionado = ref.watch(filtroProductosProvider);

    // Función para filtrar productos
List<Producto> filtrarProductos(List<Producto> productos) {
  final query = searchQuery.trim().toLowerCase();

  return productos.where((item) {
    // Normalizar valores para evitar errores por mayúsculas/minúsculas o espacios adicionales
    final nombre = item.nombre.trim().toLowerCase();
    final codigo = item.codigo.trim().toLowerCase();
    final tipoProducto = item.tipoProducto.trim().toLowerCase();

    // Si el filtro es 'Todos', ignorar tipoProducto
    if (filtroSeleccionado == 'Todos') {
      return query.isEmpty || nombre.contains(query) || codigo.contains(query);
    }

    // Si hay un filtro específico, aplicarlo junto con la consulta
    final matchesQuery = nombre.contains(query) || codigo.contains(query);
    if (filtroSeleccionado == 'Producto') {
      return matchesQuery && tipoProducto == 'producto';
    } else if (filtroSeleccionado == 'Servicio') {
      return matchesQuery && tipoProducto == 'servicio';
    }

    // Retorno por defecto (si el filtro es inesperado)
    return false;
  }).toList();
}



    return productosAsync.when(
      data: (productos) {
        final filteredProductos = filtrarProductos(productos);

        return CommonPageScaffold(
          title: 'Lista de Productos y Servicios',
          actions: [
            IconButton(
              icon: const Icon(Icons.upload_file_rounded),
              onPressed: () {
                AppRouter.go(context, RouterNames.uploadProductosPage);
              },
            ),
          ],
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              AppRouter.go(
                context,
                RouterNames.productoDetailPage,
                pathParameters: {
                  'idProducto': 'new',
                },
              );
            },
            child: const Icon(Icons.add_rounded),
          ),
          child: Column(
            children: [
              // Botones de filtro
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        offset: const Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FiltroBoton(
                        label: 'Todos',
                        isSelected: filtroSeleccionado == 'Todos',
                        onTap: () =>
                            ref.read(filtroProductosProvider.notifier).state = 'Todos',
                      ),
                      FiltroBoton(
                        label: 'Productos',
                        isSelected: filtroSeleccionado == 'Producto',
                        onTap: () =>
                            ref.read(filtroProductosProvider.notifier).state = 'Producto',
                      ),
                      FiltroBoton(
                        label: 'Servicios',
                        isSelected: filtroSeleccionado == 'Servicio',
                        onTap: () =>
                            ref.read(filtroProductosProvider.notifier).state = 'Servicio',
                      ),
                    ],
                  ),
                ),
              ),

              // Campo de búsqueda
              const BuscarProducto(),

              // Lista de productos
              Expanded(
                child: filteredProductos.isEmpty
                    ? const Center(
                        child:
                            Text('No hay productos o servicios que coincidan.'))
                    : ListView.builder(
                        controller: scrollController,
                        itemCount: filteredProductos.length,
                        itemBuilder: (context, index) {
                          return ProductoCard(
                            currentUserId: currentUser.value?.uid ?? '',
                            producto: filteredProductos[index],
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
      loading: () => const CommonPageScaffold(
        title: 'Cargando productos...',
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) {
        debugPrint('Error cargando productos: $error');
        debugPrintStack(stackTrace: stackTrace);
        return CommonPageScaffold(
          title: 'Error',
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Error cargando productos: $error\n\n$stackTrace',
              style: const TextStyle(color: Colors.red),
            ),
          ),
        );
      },
    );
  }
}


class FiltroBoton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FiltroBoton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0),
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.shade600 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8), // Menos redondeo
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: Colors.green.shade300.withOpacity(0.6),
                offset: const Offset(0, 4),
                blurRadius: 6,
              ),
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade800,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
