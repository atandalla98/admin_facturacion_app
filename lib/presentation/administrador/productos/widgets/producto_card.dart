import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../state/producto_impuesto/producto_impuesto_state.dart';

class ProductoCard extends ConsumerWidget {
  final Producto producto;
  final String currentUserId;
  final bool onTapEnable;

  const ProductoCard({
    super.key,
    required this.producto,
    required this.currentUserId,
    this.onTapEnable = true,
  });

  @override
  Widget build(BuildContext context, ref) {
    const String defaultImage =
        'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg'; // Imagen por defecto
    final isService = producto.tipoProducto == 'Servicio';

    return InkWell(
      onTap: onTapEnable
          ? () {
              AppRouter.go(
                context,
                RouterNames.productoDetailPage,
                pathParameters: {
                  'idProducto': producto.uid,
                },
              );
            }
          : null,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Stack(
          children: [
        
            Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    
                    Expanded(
                      flex: 2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: producto.imagen?.isNotEmpty == true
                              ? producto.imagen!
                              : defaultImage,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const SizedBox(
                            width: 100,
                            height: 100,
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2.0,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Image.network(
                            defaultImage,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            producto.nombre.toUpperCase(),
                            style: context.typography.bodyMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: !isService ? context.theme.colorScheme.onSurface :context.theme.colorScheme.onSurface
                            ),
                          ),
                          Text(
                            '#${producto.codigo}',
                            style: context.typography.bodyMedium?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[400] 
                            ),
                          ),
                          Wrap(
                            spacing: 6.0, // Espacio horizontal entre chips
                            runSpacing:
                                0.0, // Espacio vertical entre chips si se envuelven en otra línea
                            children: [
                              // Mapeamos cada impuestoId en un Chip, adaptado para mostrar múltiples impuestos
                              ...producto.impuestosIds.map((id) {
                                final impuesto = ref
                                    .watch(productoImpuestosStateProvider)
                                    .whenData((impuestos) => impuestos.firstWhere(
                                        (imp) => imp.uid == id,
                                        orElse: () => impuestos.first));
            
                                return impuesto.when(
                                  data: (impuesto) {
                                    // ignore: unnecessary_null_comparison
                                    return impuesto != null
                                        ? Chip(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 1),
                                            visualDensity: VisualDensity.compact,
                                            elevation: 3,
                                            side: BorderSide(
                                                color: context.theme.colorScheme
                                                    .secondary),
                                            backgroundColor: context
                                                .theme.colorScheme.secondary,
                                            label: Text(
                                              impuesto.nombre,
                                              style: context.typography.bodyMedium
                                                  ?.copyWith(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: context.theme.colorScheme.surface,
                                              ),
                                            ),
                                          )
                                        : const SizedBox(); // Manejo de caso donde no se encuentra el impuesto
                                  },
                                  loading: () =>
                                      const CircularProgressIndicator(),
                                  error: (_, __) =>
                                      const Text('Error al cargar impuestos'),
                                );
                              }),
            
                              // Chip de Stock (si el tipoProducto es Producto)
                              if (producto.tipoProducto == 'Producto')
                                Chip(
                                  visualDensity: VisualDensity.compact,
                                  elevation: 3,
                                  side: BorderSide(
                                    color: producto.stock != '0'
                                        ? context.theme.colorScheme.primary
                                        : const Color.fromARGB(255, 205, 66, 66),
                                  ),
                                  backgroundColor: producto.stock != '0'
                                      ? context.theme.colorScheme.primary
                                      : const Color.fromARGB(255, 190, 70, 70),
                                  label: Text(
                                    producto.stock != '0'
                                        ? 'Stock: ${producto.stock}'
                                        : 'Sin Stock',
                                    style:
                                        context.typography.bodyMedium?.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: context.theme.colorScheme.surface,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  children: [
                                    Icon(
                                      Icons.monetization_on_rounded,
                                      color: context.theme.iconTheme.color,
                                      size: 20,
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text(
                                  '\$${producto.precio}',
                                  style:
                                      context.typography.headlineMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: context.theme.iconTheme.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
                 
                 
        
            // Etiqueta en la esquina superior izquierda
            Positioned(
              top: 0,
              
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 4.0, horizontal: 12.0),
                decoration: BoxDecoration(
                  color: isService ? Colors.orange.shade600 : Colors.green.shade500,
                  borderRadius: const BorderRadius.only(
                    
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(8),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Text(
                  isService ? 'SERVICIO' : 'PRODUCTO',
                  style: context.typography.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
