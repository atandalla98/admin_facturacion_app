// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../administrador/home/models/producto_api_model.dart';
// import '../../administrador/home/service/plan_comercial_service.dart';

// class ProductosFiltradosScreen extends ConsumerWidget {
//   const ProductosFiltradosScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final productosYPlanesState = ref.watch(productosFiltradosNotifierProvider);

//     return Column(
//       children: [
//         Text(
//           'Lista de Productos',
//           style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                 fontSize: MediaQuery.of(context).size.height * 0.018,
//                 fontWeight: FontWeight.bold,
//                 color: Theme.of(context).colorScheme.onSurface,
//               ),
//         ),
//         Expanded(
//           child: productosYPlanesState.when(
//               data: (data) {
//                 // Se obtiene la lista completa de productos
//                 final List<ProductoApiModel> productos = data.productos;

//  final List<ProductoApiModel> productosConPlan = productos
//     .where(
//       (producto) {
//         final tienePlan = data.planInfoMap["${producto.idProducto}"]?.isNotEmpty ?? false;
        
//         return tienePlan;
//       },
//     )
//     .toList();

// final List<ProductoApiModel> productosSinPlan = productos
//     .where(
//       (producto) {
//         final sinPlan = data.planInfoMap["${producto.idProducto}"]?.isEmpty ?? true;
        
//         return sinPlan;
//       },
//     )
//     .toList();
//                 // Concatenamos, primero los que tienen plan y luego los que no.
//                 final List<ProductoApiModel> productosOrdenados = [
//                   ...productosConPlan,
//                   ...productosSinPlan
//                 ];

//                 if (productosOrdenados.isEmpty) {
//                   return const Center(
//                     child: Text("No hay productos disponibles."),
//                   );
//                 }

//                 return ListView.builder(
//                   itemCount: productosOrdenados.length,
//                   itemBuilder: (context, index) {
//                     final producto = productosOrdenados[index];
//                     // Verificar si el producto tiene plan
//                     final bool tienePlan =
//                         data.planInfoMap["${producto.idProducto}"]?.isNotEmpty ??
//                             false;

//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 8),
//                       child: ListTile(
//                         title: Text(
//                           producto.nombre,
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text("Código: ${producto.idProducto}"),
//                         trailing: Column(
//                           mainAxisSize: MainAxisSize
//                               .min, // ¡Agregado para evitar overflow!
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             if (tienePlan)
//                               // Chip para indicar que tiene descuento/plan
//                               Chip(
//                                 label: const Text(
//                                   "Con Descuento",
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 backgroundColor: Colors.green,
//                               ),
//                             Text(
//                               "Precio: ${producto.preciosAgencias.precio.isNotEmpty ? producto.preciosAgencias.precio : 'N/A'}",
//                             ),
//                           ],
//                         ),
//                         onTap: () {
//                           _showProductDetails(context, producto, data);
//                         },
//                       ),
//                     );
//                   },
//                 );
//               },
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (error, stack) => Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text("No hay planes disponibles."),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () async {
//                             // await ref
//                             //     .read(planComercialNotifierProvider.notifier)
//                             //     .fetchAndSavePlanesComerciales();
//                           },
//                           child: const Text("Cargar Planes"),
//                         ),
//                       ],
//                     ),
//                   )),
//         ),
//       ],
//     );
//   }

//   void _showProductDetails(
//     BuildContext context,
//     ProductoApiModel producto,
//     ProductosYPlanes data,
//   ) {
//     // Se obtiene la lista de planes para el producto; si no existe, se retorna lista vacía.
//     final List<PlanInfo> planInfos =
//         data.planInfoMap["${producto.idProducto}"] ?? [];

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text(producto.nombre),
//           content: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Datos del producto
//                 Text("ID Producto: ${producto.idProducto}"),
//                 Text("Código Franquicia: ${producto.codigoFranquicia}"),
//                 Text("Observación: ${producto.observacion}"),
//                 if (producto.preciosAgencias.precio.isNotEmpty)
//                   Text("Precio: ${producto.preciosAgencias.precio}"),
//                 const SizedBox(height: 16),
//                 // Información de planes comerciales (si existen)
//                 const Text(
//                   "Planes Comerciales:",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 8),
//                 if (planInfos.isEmpty)
//                   const Text(
//                       "Este producto no tiene planes comerciales asignados.")
//                 else
//                   ...planInfos
//                       .map(
//                         (planInfo) => Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text("Cabecera: ${planInfo.cabeceraNombre}"),
//                             const SizedBox(height: 4),
//                             ...planInfo.promociones.map(
//                               (promo) => Padding(
//                                 padding: const EdgeInsets.only(left: 8.0),
//                                 child: Text(
//                                   "Promoción: ${promo.tipoPromocionProducto} - Precio: ${promo.precioPromocionProducto}",
//                                   style: const TextStyle(fontSize: 12),
//                                 ),
//                               ),
//                             ),
//                             const Divider(),
//                           ],
//                         ),
//                       )
//                       .toList(),
//               ],
//             ),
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


// // List<PlanInfo> getPlanInfoForProducto(ProductoApiModel producto, List<PlanComercialModel> planes) {
// //   final List<PlanInfo> planInfos = [];
  
// //   for (final plan in planes) {
// //     // Construir un mapa: id_cabecera -> CabecerasPlanesComercialesModel
// //     final Map<int, CabecerasPlanesComercialesModel> cabeceraMap = {
// //       for (var cab in plan.cabecerasPlanesComerciales) cab.idCabeceraPlanComercial: cab,
// //     };

// //     // Buscar en los detalles del plan los que correspondan al producto actual
// //     for (final detalle in plan.detallesPlanesComerciales) {
// //       if (detalle.idProducto.toString() == producto.idProducto) {
// //         final cabecera = cabeceraMap[detalle.idCabeceraPlanComercial];
// //         if (cabecera != null) {
// //           planInfos.add(PlanInfo(
// //             cabeceraNombre: cabecera.nombre,
// //             promociones: detalle.promocionProducto,
// //           ));
// //         }
// //       }
// //     }
// //   }

// //   return planInfos;
// // }
