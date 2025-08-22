
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../core/design/design.dart';
// import '../../administrador/home/models/plan_comercial_api_model.dart';
// import '../../administrador/home/state/planes_comerciales_state.dart';

// class PlanesComercialesScreen extends ConsumerWidget {
//   const PlanesComercialesScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final planesComercialesState = ref.watch(planComercialNotifierProvider);

//     return Column(
//         children: [
//           Text(
//                 'Lista de Planes Comerciales',
//                 style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                       fontSize: ScreenSize.height(context) * 0.018,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//               ),
//               const SizedBox(height: 20),
//           Expanded(
//             child: planesComercialesState.when(
//               data: (planes) {
//                 if (planes.isEmpty) {
//                    return Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Text("No hay planes disponibles."),
//                             const SizedBox(height: 10),
//                             ElevatedButton(
//                               onPressed: () async {
//                                 await ref
//                                     .read(planComercialNotifierProvider.notifier)
//                                     .fetchAndSavePlanesComerciales();
//                               },
//                               child: const Text("Cargar Planes"),
//                             ),
//                           ],
//                         ),
//                       );
//                 }
            
//                 // Extraer los productos desde los detalles
//                 final List<DetallesPlanesComercialesModel> productos = planes
//                     .expand((plan) => plan.detallesPlanesComerciales)
//                     .toList();
            
//                 if (productos.isEmpty) {
//                   return const Center(child: Text("No hay productos en los planes comerciales."));
//                 }
            
//                 return ListView.builder(
//                   itemCount: productos.length,
//                   itemBuilder: (context, index) {
//                     final producto = productos[index];
            
//                     return Card(
//                       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                       child: ListTile(
//                         title: Text(
//                           "ID Producto: ${producto.idProducto}",
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text("Tipo: ${producto.tipoPlanComercial}"),
//                         trailing: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text("Estado: ${producto.estado}"),
//                             Text("Agencia: ${producto.idAgencia}"),
//                           ],
//                         ),
//                         onTap: () {
//                           _showProductDetails(context, producto);
//                         },
//                       ),
//                     );
//                   },
//                 );
//               },
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (error, stack) => Center(child: Column(children: [
//                 Text("Error: $error"),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () async {
//                             await ref
//                                 .read(planComercialNotifierProvider.notifier)
//                                 .fetchAndSavePlanesComerciales();
//                           },
//                           child: const Text("Reintentar"),
//                         ),
//               ],)),
//             ),
//           ),
//         ],
//       );
//   }

//   void _showProductDetails(BuildContext context, DetallesPlanesComercialesModel producto) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Detalles del Producto ${producto.idProducto}"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text("Tipo de Plan Comercial: ${producto.tipoPlanComercial}"),
//               Text("Estado: ${producto.estado}"),
//               Text("Orden: ${producto.orden}"),
//               const SizedBox(height: 10),
//               const Text("Promociones:", style: TextStyle(fontWeight: FontWeight.bold)),
//               ...producto.promocionProducto.map((promo) => Text(
//                     "Precio: ${promo.precioPromocionProducto}, "
//                     "Bonificación: ${promo.cantidadBonificacionPromocionProducto}",
//                   )),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cerrar"),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
