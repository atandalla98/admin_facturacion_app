// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../domain/domain.dart';
// import '../state/factura_state.dart';

// class ProductosTable extends ConsumerWidget {
//   const ProductosTable({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
//     final cantidades = ref.watch(cantidadesProvider);
//     final isEditing = ref.watch(isEditingProvider);

//     return Container(
//       decoration: BoxDecoration(
//           color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.5),
//           borderRadius: BorderRadius.circular(14)),
//       child: SizedBox(
//         height: 300,
//         child: Scrollbar(
//           thickness: 8.0,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: SingleChildScrollView(
//               child: Table(
//                 border: TableBorder.all(
//                     style: BorderStyle.solid,
//                     color: Colors.white30,
//                     width: 2,
//                     borderRadius: BorderRadius.circular(10)),
//                 defaultColumnWidth: const IntrinsicColumnWidth(),
//                 children: [
//                   _buildTableHeader(context, isEditing),
//                   ...productosSeleccionados.map((producto) {
//                     final cantidad = cantidades[producto] ?? 1;
//                     final total = _calculateTotal(producto, cantidad);

//                     return TableRow(
//                       children: [
//                         TableCell(
//                           child: IconButton(
//                             icon: const Icon(Icons.info),
//                             onPressed: () {
//                               _showCodigoDialog(context, producto.codigo);
//                             },
//                           ),
//                         ),
//                         TableCell(
//                             child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Text(producto.nombre,
//                                     style: context.typography.headlineMedium
//                                         ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14)))),
//                         TableCell(
//                             child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Text(producto.precio,
//                                     style: context.typography.headlineMedium
//                                         ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14)))),
//                         TableCell(
//                             child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Text(producto.iva,
//                                     style: context.typography.headlineMedium
//                                         ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14)))),
//                         TableCell(
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: TextField(
//                               keyboardType: TextInputType.number,
//                               textAlign: TextAlign.center, // Centrar el texto
//                               onChanged: (value) {
//                                 final nuevaCantidad = int.tryParse(value) ?? 1;
//                                 ref
//                                     .read(cantidadesProvider.notifier)
//                                     .setCantidad(producto, nuevaCantidad);
//                               },
//                               decoration: InputDecoration(
//                                 hintText: '1',
//                                 hintStyle: TextStyle(
//                                     color:Colors.grey.shade400), // Color del hint
//                                 labelStyle: const TextStyle(
//                                   fontSize: 16.0,
//                                   fontWeight: FontWeight.w500,
//                                   color: Color.fromARGB(
//                                       255, 255, 255, 255), // Color del label
//                                 ),

//                                 isDense: true,
//                                 isCollapsed: true,
//                                 floatingLabelBehavior: FloatingLabelBehavior
//                                     .always, // Mantiene el label arriba
//                                 contentPadding: const EdgeInsets.symmetric(
//                                     vertical: 15.0,
//                                     horizontal:
//                                         20.0), // Padding interno del campo
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15.0),
//                                   borderSide: BorderSide(
//                                     color: Colors.grey
//                                         .shade400, // Borde cuando no está seleccionado
//                                     width: 1.5,
//                                   ),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15.0),
//                                   borderSide: const BorderSide(
//                                     color: Color.fromARGB(255, 71, 169,
//                                         102), // Borde al estar seleccionado
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 errorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15.0),
//                                   borderSide: const BorderSide(
//                                     style: BorderStyle.solid,
//                                     color: Colors.red, // Borde si hay un error
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 focusedErrorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(15.0),
//                                   borderSide: const BorderSide(
//                                     color: Colors
//                                         .redAccent, // Borde si hay un error y está enfocado
//                                     width: 2.0,
//                                   ),
//                                 ),
//                                 filled: true,
//                                 //fillColor: Colors.grey.shade100, // Color de fondo cuando está habilitado
//                               ),
//                               style: const TextStyle(
//                                 fontSize: 16.0,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color.fromARGB(
//                                     255, 255, 255, 255), // Color del texto
//                               ),
//                             ),
//                           ),
//                         ),
//                         TableCell(
//                             child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Text(total.toStringAsFixed(2),
//                                     style: context.typography.headlineMedium
//                                         ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14)))),
//                         if (isEditing)
//                           IconButton(
//                             icon: const Icon(Icons.delete),
//                             onPressed: () {
//                               ref
//                                   .read(productosSeleccionadosProvider.notifier)
//                                   .removeProducto(producto);
//                               ref
//                                   .read(cantidadesProvider.notifier)
//                                   .removeProducto(producto);
//                             },
//                           ),
//                       ],
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   TableRow _buildTableHeader(BuildContext context, bool isEditing) {
//     return TableRow(
//       children: [
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Código',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Nombre',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Precio',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('IVA',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Cantidad',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         TableCell(
//             child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text('Total',
//                     style: context.typography.headlineMedium?.copyWith(
//                         fontWeight: FontWeight.bold, fontSize: 14)))),
//         if (isEditing)
//           const TableCell(
//               child: Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: Text('Acciones'))), // Columna de acciones
//       ],
//     );
//   }

//   double _calculateTotal(Producto producto, int cantidad) {
//     final precio = double.parse(producto.precio);
//     final iva = double.parse(producto.iva) / 100;
//     return (precio + (precio * iva)) * cantidad;
//   }
// }

// void _showCodigoDialog(BuildContext context, String codigo) {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: const Text('Código del Producto'),
//         content: Text('El código del producto es: $codigo'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//             },
//             child: const Text('Cerrar'),
//           ),
//         ],
//       );
//     },
//   );
// }
