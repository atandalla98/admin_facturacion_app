
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../administrador/clientes/state/cliente_state.dart';

// import '../state/detalle_factura_state.dart';

// import 'widgets.dart';

// class ActionButtons extends ConsumerWidget {
//   const ActionButtons({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final clientes = ref.watch(clientesStateProvider);
//     final selectedClientId = ref.watch(selectedClientIdProvider);
//     final isClienteSeleccionado = selectedClientId != null;

//     return clientes.when(
//       data: (clientesData) {
//         final isClienteSeleccionado = selectedClientId != null;

//         return Column(
//           children: [

//             // Fila con los botones "Escanear" y "Productos"
//             Row(
//               children: [
//                 // Botón de "Código"
//                 Expanded(
//                   flex: 6,
//                   child: ElevatedButton.icon(
//                     onPressed: isClienteSeleccionado
//                         ? () => _showCodigoDialog(context, ref)
//                         : null, // Deshabilitar si no hay cliente seleccionado

//                     label: Column(
//                       children: [
//                         Icon(
//                           isClienteSeleccionado
//                               ? Icons.edit_document
//                               : Icons
//                                   .lock, // Cambiar el icono dependiendo del estado
//                           color: isClienteSeleccionado
//                               ? Theme.of(context).iconTheme.color
//                               : Colors.grey,
//                         ),
//                         Text(
//                           'Código',
//                           style: context.typography.headlineSmall?.copyWith(
//                             fontSize: 12,
//                             color: isClienteSeleccionado
//                                 ? Theme.of(context).primaryColorLight
//                                 : Colors.grey, // Cambiar color del texto
//                           ),
//                         ),
//                       ],
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       //backgroundColor: isClienteSeleccionado ? Theme.of(context).primaryColor : Colors.grey, // Cambiar color del botón
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 12, horizontal: 20),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 3), // Separación entre botones

//                 // Botón de "Escanear"
//                 Expanded(
//                   flex: 6,
//                   child: ElevatedButton.icon(
//                     onPressed: isClienteSeleccionado
//                         ? () => scanBarcodeProductos(ref, context)
//                         : null,
//                     label: Column(
//                       children: [
//                         Icon(
//                           isClienteSeleccionado
//                               ? Icons.qr_code_scanner_rounded
//                               : Icons.lock,
//                           color: isClienteSeleccionado
//                               ? Theme.of(context).iconTheme.color
//                               : Colors.grey,
//                         ),
//                         Text(
//                           'Escanear',
//                           style: context.typography.headlineSmall?.copyWith(
//                             fontSize: 12,
//                             color: isClienteSeleccionado
//                                 ? Theme.of(context).primaryColorLight
//                                 : Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 12, horizontal: 20),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 3), // Separación entre botones

//                 // Botón de "Productos"
//                 Expanded(
//                   flex: 6,
//                   child: ElevatedButton.icon(
//                     onPressed: isClienteSeleccionado
//                         ? () => _showProductosBottomSheet(
//                               context,
//                             )
//                         : null,
//                     label: Column(
//                       children: [
//                         Icon(
//                           isClienteSeleccionado
//                               ? Icons.shopping_cart_rounded
//                               : Icons.lock,
//                           color: isClienteSeleccionado
//                               ? Theme.of(context).iconTheme.color
//                               : Colors.grey,
//                         ),
//                         Text(
//                           'Productos',
//                           style: context.typography.headlineSmall?.copyWith(
//                             fontSize: 12,
//                             color: isClienteSeleccionado
//                                 ? Theme.of(context).primaryColorLight
//                                 : Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 12, horizontal: 20),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         );
//       },
//       loading: () => const CircularProgressIndicator(),
//       error: (error, stackTrace) => const Text('Error cargando clientes'),
//     );
//   }

// // Función para mostrar el BottomSheet personalizado con los productos
//   void _showProductosBottomSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         return const ProductosBottomSheet();
//       },
//     );
//   }
// }

// void showClientesBottomSheet(
//     BuildContext context, WidgetRef ref,) {
//   final scrollController = ScrollController();
//     final clientes = ref.watch(clientesStateProvider);
//     final clientesData = clientes.value ?? [];
//   showModalBottomSheet(
//     context: context,
//     backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//     isScrollControlled:
//         true, // Permite que el BottomSheet ocupe toda la pantalla
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (_) {
//       return DraggableScrollableSheet(
//         expand: false,
//         initialChildSize:
//             0.7, // Tamaño inicial del BottomSheet (70% de la pantalla)
//         minChildSize: 0.5, // Tamaño mínimo del BottomSheet
//         maxChildSize: 1.0, // Tamaño máximo del BottomSheet (pantalla completa)
//         builder: (context, scrollController) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//             child: Column(
//               children: [
//                 // Flecha animada y encabezado
//                 //ArrowAnimation(scrollController: scrollController),
//                 const SizedBox(height: 10),
//                 Text(
//                   'Seleccionar Cliente',
//                   style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Campo de búsqueda
//                 Padding(
//                   padding: const EdgeInsets.only(bottom: 10.0),
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: 'Buscar cliente por nombre o cédula',
//                       prefixIcon: const Icon(Icons.search),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide.none,
//                       ),
//                       filled: true,
//                       fillColor: Theme.of(context).colorScheme.surface,
//                       contentPadding: const EdgeInsets.symmetric(
//                         vertical: 14,
//                         horizontal: 20,
//                       ),
//                     ),
//                     onChanged: (value) {
//                       ref.read(searchClienteQueryProvider.notifier).state =
//                           value;
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 10),

//                 // Lista filtrada de clientes
//                 Expanded(
//                   child: Consumer(
//                     builder: (context, ref, _) {
//                       final searchQuery = ref.watch(searchClienteQueryProvider);
//                       final selectedClientId =
//                           ref.watch(selectedClientIdProvider);
//                       final filteredClientes = clientesData.where((cliente) {
//                         final fullName = '${cliente.nombre} ${cliente.apellido}'
//                             .toLowerCase();
//                         final cedula = cliente.identificacion.toLowerCase();
//                         return fullName.contains(searchQuery.toLowerCase()) ||
//                             cedula.contains(searchQuery.toLowerCase());
//                       }).toList();

//                       if (filteredClientes.isEmpty) {
//                         return const Center(
//                             child:
//                                 Text('No existen clientes con esa búsqueda'));
//                       }

//                       return ListView.builder(
//                         controller: scrollController,
//                         itemCount: filteredClientes.length,
//                         itemBuilder: (context, index) {
//                           final cliente = filteredClientes[index];
//                           final bool isSelected =
//                               cliente.uid == selectedClientId;

//                           return ClienteCard(
//                             cliente: cliente,
//                             onTapEnable: true,
//                             isEdit: false,
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),

//                 // Botón Aceptar solo si hay cliente seleccionado
//                 // Optimización del botón Aceptar para evitar el espacio cuando no hay cliente seleccionado
//                 Consumer(
//                   builder: (context, ref, _) {
//                     final selectedClientId =
//                         ref.watch(selectedClientIdProvider);

//                     // Si no hay un cliente seleccionado, devolver un SizedBox.shrink() para no ocupar espacio
//                     if (selectedClientId == null) {
//                       return const SizedBox.shrink();
//                     }

//                     // Si hay un cliente seleccionado, mostrar el botón "Aceptar"
//                     return Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.black.withOpacity(0.2),
//                             Colors.black.withOpacity(0.4),
//                             // Colors.black.withOpacity(0.6),
//                           ],
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                         ),
//                       ),
//                       //padding: const EdgeInsets.only(top: 10.0),
//                       child: SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             // Confirma la selección y cierra el modal
//                             Navigator.pop(context);
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor:
//                                 Color.fromARGB(255, 208, 140, 44),
//                             padding: const EdgeInsets.symmetric(vertical: 12),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             elevation: 10, // Sombra ligera
//                             shadowColor: const Color.fromARGB(255, 212, 149, 60).withOpacity(0.4),
//                           ),
//                           child: Text(
//                             'Aceptar',
//                             style: context.typography.headlineMedium?.copyWith(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 12,
//                               color: Colors.black87, // Contraste en modo oscuro
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
// }

// // Mostrar diálogo para ingresar código de producto manualmente
// void _showCodigoDialog(BuildContext context, WidgetRef ref) {
//   final TextEditingController codigoController = TextEditingController();

//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: const Text('Ingresar Código de Producto'),
//         content: TextField(
//           textCapitalization: TextCapitalization.characters,
//           controller: codigoController,
//           decoration: const InputDecoration(hintText: 'Ingrese el código'),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancelar'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               final codigoProducto = codigoController.text.trim().toUpperCase();
//               if (codigoProducto.isNotEmpty) {
//                 buscarProductoPorCodigo(codigoProducto, ref, context);
//               }
//               if (Navigator.canPop(context)) {
//                 // Verifica si puede salir
//                 Navigator.pop(context);
//               }
//             },
//             child: const Text('Buscar'),
//           ),
//         ],
//       );
//     },
//   );
// }
