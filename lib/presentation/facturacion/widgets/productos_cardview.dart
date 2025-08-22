// import 'package:dotted_border/dotted_border.dart';
// import 'package:facturacion_app/common/widgets/buttons.dart';
// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:facturacion_app/presentation/administrador/productos/widgets/show_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../domain/domain.dart';
// import '../state/factura_state.dart';

// class ProductosCardView extends ConsumerStatefulWidget {
//   const ProductosCardView({super.key});

//   @override
//   ProductosCardViewState createState() => ProductosCardViewState();
// }

// class ProductosCardViewState extends ConsumerState<ProductosCardView> {
//   bool isEditing = false;
//   bool isExpanded = false;

//   @override
//   Widget build(BuildContext context) {
//     final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
//     final cantidades = ref.watch(cantidadesProvider);
//     double containerHeight = isExpanded ? 400 : 220;

//     const String defaultImage =
//         'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg'; // Imagen por defecto

//     final productosConStock = productosSeleccionados.where((producto) => int.parse(producto.stock) > 0).toList();

//     return productosConStock.isNotEmpty
//         ? Column(
//             children: [
//               AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 height: containerHeight,
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(3.0),
//                   itemCount: productosSeleccionados.length,
//                   itemBuilder: (context, index) {
//                     final producto = productosSeleccionados[index];
//                     final cantidad = cantidades[producto] ?? 1;
//                     final total = _calculateTotal(producto, cantidad);

//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 3.0),
//                       child: Card(
//                         elevation: 3,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               // Imagen del Producto
//                               // Imagen del Producto usando ProductoImagen
//                               ShowImage(
//                                 imageUrl: producto.imagen,
//                                 width: 60,
//                                 height: 60,
//                                 fit: BoxFit.cover,
//                               ),

//                               const SizedBox(width: 12),

//                               // Información del Producto
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       producto.nombre.toUpperCase(),
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .headlineMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 16,
//                                           ),
//                                     ),

//                                     Text(
//                                       producto.codigo.toUpperCase(),
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .headlineMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             color: Theme.of(context)
//                                                 .colorScheme
//                                                 .primary
//                                                 .withOpacity(0.8),
//                                             fontSize: 10,
//                                           ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'Stock: ${producto.stock}',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium
//                                           ?.copyWith(
//                                             color: const Color.fromARGB(
//                                                 255, 245, 94, 80),
//                                           ),
//                                     ),
//                                     //  GestureDetector(
//                                     //   onTap: () {
//                                     //     setState(() {
//                                     //       isEditing = !isEditing;
//                                     //     });
//                                     //   },
//                                     //   child: Text(
//                                     //     isEditing ? 'Aceptar' : 'Editar',
//                                     //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                                     //           color: const Color.fromARGB(255, 244, 167, 72),
//                                     //           fontSize: 12,
//                                     //         ),
//                                     //   ),
//                                     // ),

//                                     _buildQuantitySelector(
//                                         context, producto, cantidad),
//                                   ],
//                                 ),
//                               ),

//                               // Precio y Total
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   Text(
//                                     '\$${producto.precio}',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .titleMedium
//                                         ?.copyWith(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16,
//                                         ),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     'IVA: ${producto.impuestoId}%',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodyMedium
//                                         ?.copyWith(
//                                           color: const Color.fromARGB(
//                                               255, 244, 167, 72),
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 12,
//                                         ),
//                                   ),
//                                   //const SizedBox(height: 4),
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 0.0),
//                                     child: Container(
//                                       width: 50,
//                                       child: const Divider(
//                                         thickness: 1,
//                                       ),
//                                     ),
//                                   ),
//                                   Text(
//                                     'Total',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodyMedium
//                                         ?.copyWith(
//                                           fontWeight: FontWeight.bold,
//                                           color: const Color.fromARGB(
//                                               255, 93, 251, 57),
//                                           fontSize: 10,
//                                         ),
//                                   ),
//                                   Text(
//                                     '\$${total.toStringAsFixed(2)}',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodyMedium
//                                         ?.copyWith(
//                                           fontWeight: FontWeight.bold,
//                                           color: const Color.fromARGB(255, 99, 213, 74),
//                                           fontSize: 14,
//                                         ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               // Botón para expandir o colapsar el contenedor

//             ],
//           )
//         : Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: Container(child: Text('No has agregado productos')),
//               )
//             ],
//           );
//   }

// Widget _buildQuantitySelector(BuildContext context, Producto producto, int cantidad) {

//   final int stockProducto = int.parse(producto.stock);

//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 4.0), // Reducir padding general
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         // Botón de disminuir cantidad
//         DottedBorder(
//           padding: const EdgeInsets.all(0), // Reducir el padding interno
//           radius: const Radius.circular(8), // Ajustar el radio
//           borderType: BorderType.Circle,
//           color: Theme.of(context).colorScheme.onSurface, // Color del borde
//           dashPattern: const [3, 2], // Reducir el patrón del borde entrecortado
//           strokeWidth: 1.0, // Reducir el grosor del borde
//           child: IconButton(
//             visualDensity: VisualDensity.compact, // Menor densidad para botones más pequeños
//             iconSize: 18, // Tamaño reducido del ícono
//             icon: Icon(
//               Icons.remove,
//               color: Theme.of(context).colorScheme.onSurface,
//             ),
//             onPressed: () {
//               if (cantidad > 1) {
//                 ref.read(cantidadesProvider.notifier).setCantidad(producto, cantidad - 1);
//               } else {
//                 ref.read(productosSeleccionadosProvider.notifier).removeProducto(producto);
//                 ref.read(cantidadesProvider.notifier).removeProducto(producto);
//               }
//             },
//           ),
//         ),
//         const SizedBox(width: 12), // Reducir el espaciado entre el botón y el texto

//         // Texto de la cantidad
//         Text(
//           '$cantidad',
//           style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                 fontSize: 16, // Tamaño más pequeño del texto
//                 fontWeight: FontWeight.bold,
//               ),
//         ),
//         const SizedBox(width: 12), // Reducir el espaciado entre el texto y el botón

//         // Botón de aumentar cantidad
//         DottedBorder(
//           padding: const EdgeInsets.all(0), // Reducir el padding interno
//           radius: const Radius.circular(8), // Ajustar el radio
//           borderType: BorderType.Circle,
//           color: stockProducto == cantidad
//               ? Colors.grey // Si se ha alcanzado el límite, cambiar el color
//               : Theme.of(context).colorScheme.onSurface,
//           dashPattern: const [3, 2], // Reducir el patrón del borde entrecortado
//           strokeWidth: 1.0, // Reducir el grosor del borde
//           child: IconButton(
//             visualDensity: VisualDensity.compact, // Menor densidad para botones más pequeños
//             iconSize: 18, // Tamaño reducido del ícono
//             icon: Icon(
//               Icons.add,
//                color: stockProducto == cantidad
//                   ? Colors.grey // Cambia el color del ícono a gris si se alcanzó el stock
//                   : Theme.of(context).colorScheme.onSurface,
//             ),
//            onPressed: stockProducto == cantidad
//                 ? null // Desactivar el botón si se ha alcanzado el stock
//                 : () {
//                     if (cantidad < stockProducto) {
//                       ref.read(cantidadesProvider.notifier).setCantidad(producto, cantidad + 1);
//                     }
//                   },
//           ),
//         ),
//       ],
//     ),
//   );
// }

//   // // Campo de edición para la cantidad
//   // Widget _buildEditRow(BuildContext context, Producto producto) {

//   //   return Row(
//   //                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//   //                           children: [
//   //                             Expanded(
//   //                               flex: 4,
//   //                               child: TextField(
//   //                                 keyboardType: TextInputType.number,
//   //                                 textAlign: TextAlign.center,
//   //                                 onChanged: (value) {
//   //                                   final nuevaCantidad =
//   //                                       int.tryParse(value) ?? 1;
//   //                                   ref
//   //                                       .read(cantidadesProvider.notifier)
//   //                                       .setCantidad(producto, nuevaCantidad);
//   //                                 },
//   //                                 decoration: InputDecoration(
//   //                                   hintText: '1',
//   //                                   hintStyle: TextStyle(
//   //                                       color: Colors
//   //                                           .grey.shade400), // Color del hint
//   //                                   labelStyle: const TextStyle(
//   //                                     fontSize: 16.0,
//   //                                     fontWeight: FontWeight.w500,
//   //                                     color: Colors.white, // Color del label
//   //                                   ),
//   //                                   isDense: true,
//   //                                   isCollapsed: true,
//   //                                   floatingLabelBehavior: FloatingLabelBehavior
//   //                                       .always, // Mantiene el label arriba
//   //                                   contentPadding: const EdgeInsets.symmetric(
//   //                                       vertical: 15.0,
//   //                                       horizontal:
//   //                                           20.0), // Padding interno del campo
//   //                                   enabledBorder: OutlineInputBorder(
//   //                                     borderRadius: BorderRadius.circular(15.0),
//   //                                     borderSide: BorderSide(
//   //                                       color: Colors.grey
//   //                                           .shade400, // Borde cuando no está seleccionado
//   //                                       width: 1.5,
//   //                                     ),
//   //                                   ),
//   //                                   focusedBorder: OutlineInputBorder(
//   //                                     borderRadius: BorderRadius.circular(15.0),
//   //                                     borderSide: const BorderSide(
//   //                                       color: Color.fromARGB(255, 71, 169,
//   //                                           102), // Borde al estar seleccionado
//   //                                       width: 2.0,
//   //                                     ),
//   //                                   ),
//   //                                 ),
//   //                                 style: const TextStyle(
//   //                                   fontSize: 16.0,
//   //                                   fontWeight: FontWeight.w600,
//   //                                   color: Colors.white, // Color del texto
//   //                                 ),
//   //                               ),
//   //                             ),

//   //                           ],
//   //                         );

//   // }

//   // Helper para calcular el total del producto con cantidad
//   double _calculateTotal(Producto producto, int cantidad) {
//     final precio = double.tryParse(producto.precio) ?? 0.0;
//     final iva = double.tryParse(producto.iva) ?? 0.0;
//     final totalSinIva = precio * cantidad;
//     final totalConIva =
//         totalSinIva + (totalSinIva * (iva / 100)); // Aplica IVA al total
//     return totalConIva;
//   }
// }
