
// import 'package:barcode_scan2/platform_wrapper.dart';
// import 'package:facturacion_app/common/common.dart';
// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../data/data.dart';
// import '../../domain/domain.dart';
// import '../clientes/state/cliente_state.dart';
// import '../home/widgets/current_user_card.dart';
// import '../productos/pages/payment_page.dart';

// class FacturacionProductosScreen extends ConsumerStatefulWidget {
//   const FacturacionProductosScreen({super.key});

//   @override
//   FacturacionProductosScreenState createState() => FacturacionProductosScreenState();
// }

// class FacturacionProductosScreenState extends ConsumerState<FacturacionProductosScreen> {
//   String? selectedClientId; // Cliente seleccionado
//   List<Producto> productosSeleccionados =[]; // Lista de productos seleccionados
//   Map<Producto, int> cantidades = {}; // Cantidades de productos ingresadas
//   bool isEditing = false; // Estado para controlar si se muestra la columna de edición

//   double get totalSinIva {
//     return productosSeleccionados.fold(
//       0.0,
//       (sum, producto) {
//         final cantidad = cantidades[producto] ?? 1;
//         return sum + (double.parse(producto.precio) * cantidad);
//       },
//     );
//   }

//   double get totalConIva {
//     return productosSeleccionados.fold(
//       0.0,
//       (sum, producto) {
//         final cantidad = cantidades[producto] ?? 1;
//         final precioConIva = double.parse(producto.precio) +
//             (double.parse(producto.precio) *
//                 (double.parse(producto.iva) / 100));
//         return sum + (precioConIva * cantidad);
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final clientes = ref.watch(clientesStateProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Facturación'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               const CurrentUserCard(),
//               Text(
//                 'Selecciona un cliente para continuar',
//                 style: context.typography.headlineSmall,
//               ),

//               // Dropdown para seleccionar cliente
//               clientes.when(
//                 data: (clientesData) {
//                   return Column(
//                     children: [
//                       DropdownButton<String>(
//                         elevation: 3,
//                         isDense: true,
//                         hint: const Text('Seleccionar un Cliente'),
//                         value: selectedClientId,
//                         onChanged: (value) {
//                           setState(() {
//                             selectedClientId = value!;
//                           });
//                         },
//                         items: clientesData.map((cliente) {
//                           return DropdownMenuItem<String>(
//                             value: cliente.uid,
//                             child: Text(
//                                 '${cliente.nombre} ${cliente.apellido}' ??
//                                     'Sin nombre'),
//                           );
//                         }).toList(),
//                       ),

//                       const SizedBox(height: 5),

//                       // Mostrar el CardClientes solo si un cliente ha sido seleccionado
//                       if (selectedClientId != null)
//                         ClienteCard(
//                           currentUserId: selectedClientId ?? '',
//                           cliente: clientesData.firstWhere(
//                             (cliente) => cliente.uid == selectedClientId,
//                           ),
//                         ),
//                     ],
//                   );
//                 },
//                 loading: () => const CircularProgressIndicator(),
//                 error: (error, stackTrace) =>
//                     const Text('Error cargando clientes'),
//               ),

//               const SizedBox(height: 20),

//               // Card que muestra el total a pagar
//               // Botón para ingresar manualmente un código de producto
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: _showCodigoDialog,
//                       icon: const Icon(Icons.add),
//                       label: const Text('Ingresar Código'),
//                     ),
//                   ),

//                   // Botón para escanear código de barras
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: _scanBarcode,
//                       icon: const Icon(Icons.qr_code_scanner),
//                       label: const Text('Escanear Código'),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               if (productosSeleccionados.isNotEmpty) _buildTotalCard(),
//               if (productosSeleccionados.isNotEmpty)
//                 ElevatedButton(
//                   onPressed: () {
//                     setState(() {
//                       isEditing = !isEditing; // Alternar el estado de edición
//                     });
//                   },
//                   child: Text(isEditing ? 'Finalizar edición' : 'Editar'),
//                 ),

//               // Mostrar la tabla de productos si se ha seleccionado un cliente
//               if (selectedClientId != null)
//                 SizedBox(
//                   height: 300, // Ajustar el tamaño de la tabla
//                   child: Scrollbar(
//                     thickness: 8.0,
//                     radius: const Radius.circular(10.0),
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: SingleChildScrollView(
//                         child: buildProductTable(context),
//                       ),
//                     ),
//                   ),
//                 ),

//               const SizedBox(height: 20),

//               // Botón siguiente si hay productos seleccionados
//               if (productosSeleccionados.isNotEmpty)
//                 ElevatedButton.icon(
//                   onPressed: _goToPayment,
//                   icon: const Icon(Icons.arrow_forward),
//                   label: const Text('Siguiente: Ir a Pagar'),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Construir el Card que muestra el total
//   Widget _buildTotalCard() {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Detalles del Total',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const Divider(),
//             _buildDetailRow('Total sin IVA', totalSinIva),
//             _buildDetailRow('Total con IVA', totalConIva),
//             _buildDetailRow('Descuento (0%)', 0.0),
//             _buildDetailRow('Total a Pagar', totalConIva),
//           ],
//         ),
//       ),
//     );
//   }

//   // Construir una fila de detalles dentro del card
//   Widget _buildDetailRow(String label, double amount) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label),
//           Text('\$${amount.toStringAsFixed(2)}'),
//         ],
//       ),
//     );
//   }

//   // Mostrar un diálogo para ingresar el código del producto manualmente
//   void _showCodigoDialog() {
//     final TextEditingController codigoController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Ingresar Código de Producto'),
//           content: TextField(
//             controller: codigoController,
//             decoration: const InputDecoration(hintText: 'Ingrese el código'),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text('Cancelar'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 final codigoProducto = codigoController.text.trim();
//                 if (codigoProducto.isNotEmpty) {
//                   _buscarProductoPorCodigo(codigoProducto);
//                 }
//                 Navigator.pop(context);
//               },
//               child: const Text('Buscar'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // Buscar producto por código ingresado manualmente
//   void _buscarProductoPorCodigo(String codigoProducto) {
//     final productoStream = ref
//         .read(productoRepositoryProvider)
//         .getProductoByCodigo(codigoProducto);

//     productoStream.listen((productoDataModel) {
//       final producto = Producto.fromDataModel(productoDataModel);
//       setState(() {
//         productosSeleccionados.add(producto);
//         cantidades[producto] = 1; // Asignar cantidad inicial de 1
//       });
//     }, onError: (error) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Producto no encontrado')),
//       );
//     });
//   }

//   // Navegar al proceso de pago
// void _goToPayment() {
//   if (selectedClientId == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Por favor, seleccione un cliente')),
//     );
//     return;
//   }

//   // Accede al valor del cliente seleccionado usando `ref.read`
//   final clientesAsyncValue = ref.read(clientesStateProvider);

//   clientesAsyncValue.when(
//     data: (clientesData) {
//       final clienteSeleccionado = clientesData.firstWhere(
//         (cliente) => cliente.uid == selectedClientId,
//       );

//       if (clienteSeleccionado == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Error al seleccionar el cliente')),
//         );
//         return;
//       }

//       final ClienteDataModel clienteDataModel = clienteSeleccionado.toDataModel();


//       // Navegar a la pantalla de pago pasando el cliente seleccionado
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => PaymentScreen(
//             cliente: clienteDataModel, // Pasar el cliente completo
//             cantidades: cantidades,
//             productosSeleccionados: productosSeleccionados,
//             total: totalConIva,
//           ),
//         ),
//       );
//     },
//     loading: () => ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Cargando facturas, por favor espere')),
//     ),
//     error: (error, stackTrace) => ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Error al cargar facturas: $error')),
//     ),
//   );
// }


//   // Tabla de productos
//   Widget buildProductTable(BuildContext context) {
//     return Table(
//       border: TableBorder.all(),
//       defaultColumnWidth: const IntrinsicColumnWidth(),
//       children: [
//         // Cabecera de la tabla
//         TableRow(
//           children: [
//             const TableCell(
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0), child: Text('Código', ))),
//             const TableCell(
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0), child: Text('Nombre'))),
//             const TableCell(
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0), child: Text('Precio'))),
//             const TableCell(
//                 child:
//                     Padding(padding: EdgeInsets.all(8.0), child: Text('IVA'))),
//             const TableCell(
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0), child: Text('Cantidad'))),
//             const TableCell(
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0), child: Text('Total'))),
//             if (isEditing)
//               const TableCell(
//                   child: Padding(
//                       padding: EdgeInsets.all(8.0),
//                       child: Text('Acciones'))), // Columna de acciones
//           ],
//         ),
//         // Filas de la tabla
//         ...productosSeleccionados.map((producto) {
//           final cantidad = cantidades[producto] ?? 1;
//           // Convertir el precio y el iva a números
//           final precio = double.parse(producto.precio);
//           final iva = double.parse(producto.iva) /
//               100; // Convertir el IVA al porcentaje

//           // Calcular el valor del IVA y el total
//           final ivaValor = precio * iva; // Valor del IVA por cada unidad
//           final total = (precio + ivaValor) * cantidad; // Total precio

//           return TableRow(
//             children: [
//               TableCell(
//                   child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(producto.codigo))),
//               TableCell(
//                   child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(producto.nombre))),
//               TableCell(
//                   child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(producto.precio))),
//               TableCell(
//                   child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(producto.iva))),
//               TableCell(
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextField(
//                     keyboardType: TextInputType.number,
//                     onChanged: (value) {
//                       setState(() {
//                         cantidades[producto] = int.tryParse(value) ?? 1;
//                       });
//                     },
//                     decoration: const InputDecoration(hintText: '1'),
//                   ),
//                 ),
//               ),
//               TableCell(
//                   child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(total.toStringAsFixed(2)))),

//               if (isEditing)
//                 TableCell(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.edit),
//                         onPressed: () {
//                           // Aquí puedes implementar la lógica para editar el producto
//                         },
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.delete),
//                         onPressed: () {
//                           setState(() {
//                             productosSeleccionados.remove(producto);
//                             cantidades.remove(producto);
//                           });
//                         },
//                       ),
//                     ],
//                   ),
//                 ), // Columna de edición y eliminación
//             ],
//           );
//         }).toList(),
//       ],
//     );
//   }

//   // Función para escanear un código de barras
//   Future<void> _scanBarcode() async {
//     try {
//       var scanResult = await BarcodeScanner.scan();
//       if (scanResult.rawContent.isNotEmpty) {
//         String barcodeScanRes = scanResult.rawContent;
//         final productoStream = ref
//             .read(productoRepositoryProvider)
//             .getProductoByCodigo(barcodeScanRes);
//         productoStream.listen((productoDataModel) {
//           final producto = Producto.fromDataModel(productoDataModel);
//           setState(() {
//             productosSeleccionados.add(producto);
//             cantidades[producto] = 1; // Asignar cantidad inicial de 1
//           });
//         }, onError: (error) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Producto no encontrado')),
//           );
//         });
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error al escanear el código de barras')),
//       );
//     }
//   }
// }
