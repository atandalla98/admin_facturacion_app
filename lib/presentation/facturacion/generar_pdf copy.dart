// import 'dart:io';

// import 'package:facturacion_app/data/data.dart';
// import 'package:flutter/services.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:path_provider/path_provider.dart';
// import 'package:share_plus/share_plus.dart';

// import 'package:intl/intl.dart';

// import '../../domain/domain.dart';
// import '../pos/home/widgets/detalle_pago/detalle_pago_modelo.dart'; // Para formatear la fecha

// Future<Uint8List> _loadAsset(String path) async {
//   final ByteData data = await rootBundle.load(path);
//   return data.buffer.asUint8List();
// }

// Future<void> generatePdf(
//   FacturaDataModel factura,
//   ClienteDataModel cliente,
//   Sucursal sucursal,
//   List<PuntosEmision> puntosEmision,
//   String selectedPuntoEmisionId,
//   List<DetallePagoModelo> detallesPago, // Detalles de pago
// ) async {
//   final pdf = pw.Document();

//   // Obtener el punto de emisión seleccionado
//   final puntoSeleccionado = puntosEmision.firstWhere(
//     (punto) => punto.uid == selectedPuntoEmisionId,
//     orElse: () => puntosEmision.first,
//   );
//   final secuencialResto = int.parse(puntoSeleccionado.secuencial) - 1;

//   // Generar el número de factura
//   final numeroFactura =
//       '${sucursal.establecimiento}-${puntoSeleccionado.numero}-00000000$secuencialResto';

//   // Formatear la fecha
//   final DateFormat formatter = DateFormat('dd/MM/yyyy');
//   final String fecha = formatter.format(DateTime.now());
//   final imageLogo = await _loadAsset('assets/images/deuna_logo.jpg');

//   pdf.addPage(
//     pw.Page(
//       build: (pw.Context context) => pw.Column(
//         children: [
//           // Encabezado con logo o nombre de la empresa
//           pw.Row(
//             children: [
//               pw.Image(pw.MemoryImage(imageLogo), width: 80),
//               pw.SizedBox(width: 20),
//               pw.Text(
//                 'Factura',
//                 style:
//                     pw.TextStyle(fontSize: 30, fontWeight: pw.FontWeight.bold),
//               ),
//             ],
//           ),
//           pw.SizedBox(height: 10),
//           // Información del cliente y número de factura
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Column(
//                 crossAxisAlignment: pw.CrossAxisAlignment.start,
//                 children: [
//                   pw.Text(
//                     'Cliente:',
//                     style: pw.TextStyle(
//                         fontSize: 12, fontWeight: pw.FontWeight.bold),
//                   ),
//                   pw.Text('${cliente.nombre} ${cliente.apellido}',
//                       style: pw.TextStyle(fontSize: 12)),
//                   pw.Text(
//                     'Dirección: ${cliente.direccion.isNotEmpty ? cliente.direccion : 'Desconocido'}',
//                     style: pw.TextStyle(fontSize: 12),
//                   ),
//                   pw.Text(
//                     'Celular: ${cliente.celular.isNotEmpty ? cliente.celular : 'Desconocido'}',
//                     style: pw.TextStyle(fontSize: 12),
//                   ),
//                 ],
//               ),
//               pw.Column(
//                 crossAxisAlignment: pw.CrossAxisAlignment.end,
//                 children: [
//                   pw.Text('Fecha: $fecha', style: pw.TextStyle(fontSize: 12)),
//                   pw.Text('Número de factura: $numeroFactura',
//                       style: pw.TextStyle(fontSize: 12)),
//                 ],
//               ),
//             ],
//           ),
//           pw.SizedBox(height: 20),
//           // Tabla de productos con detalles de pago
//           pw.Table.fromTextArray(
//             headers: [
//               'Producto',
//               'Cantidad',
//               'Precio Unitario',
//               'Subtotal con IVA',
//               'Subtotal sin IVA',
//               'Impuesto IVA',
//               'Total'
//             ],
//             data: [
//               ...factura.listaProductosConCantidad.map((producto) {
//                 // Buscar el detalle correspondiente al producto
//                 final detalle = detallesPago.firstWhere(
//                   (detalle) =>
//                       detalle.nombre.trim().toLowerCase() ==
//                       producto.nombre.trim().toLowerCase(),
//                   orElse: () => DetallePagoModelo(
//                     nombre: producto.nombre,
//                     precio: 0.0,
//                     iva: 0.0,
//                     ice: 0.0,
//                     irbpnr: 0.0,
//                   ),
//                 );

//                 return [
//                   detalle.nombre,
//                   producto.cantidad.toString(),
//                   '\$${producto.precioUnitario.toStringAsFixed(2)}',
//                   '\$${detalle.subtotalConIVA}',
//                   '\$${detalle.subtotalSinIVA}',
//                   '\$${detalle.impuestoIVA}',
//                   '\$${detalle.total}',
//                 ];
//               }).toList(),
//             ],
//             cellStyle: pw.TextStyle(fontSize: 12),
//             headerStyle:
//                 pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
//             border: pw.TableBorder.all(width: 0.5),
//             cellAlignment: pw.Alignment.centerLeft,
//             columnWidths: {
//               0: pw.FlexColumnWidth(2), // Producto
//               1: pw.FlexColumnWidth(1), // Cantidad
//               2: pw.FlexColumnWidth(1), // Precio Unitario
//               3: pw.FlexColumnWidth(1), // Subtotal con IVA
//               4: pw.FlexColumnWidth(1), // Subtotal sin IVA
//               5: pw.FlexColumnWidth(1), // Impuesto IVA
//               6: pw.FlexColumnWidth(1), // Total
//             },
//           ),
//           pw.SizedBox(height: 20),

//           // Totales
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('Subtotal con IVA:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.subtotalConIVA}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('Subtotal sin IVA:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.subtotalSinIVA}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('ImpuestoIVA:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.impuestoIVA}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('ImpuestoICE:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.impuestoICE}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('ImpuestoIRBPNR:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.impuestoIRBPNR}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('Subtotal:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.subtotalSinIVA}',
//                   style: pw.TextStyle(fontSize: 14)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text('Total:',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//               pw.Text('\$${factura.total}',
//                   style: pw.TextStyle(
//                       fontSize: 14, fontWeight: pw.FontWeight.bold)),
//             ],
//           ),
//           pw.SizedBox(height: 20),

//           // Pie de página
//           pw.Divider(),
//           pw.SizedBox(height: 5),
//           pw.Text(
//             'Gracias por su compra.',
//             style: pw.TextStyle(fontSize: 12, fontStyle: pw.FontStyle.italic),
//           ),
//         ],
//       ),
//     ),
//   );

//   // Guardar el PDF
//   final output = await getTemporaryDirectory();
//   final file = File('${output.path}/factura_$numeroFactura.pdf');
//   await file.writeAsBytes(await pdf.save());

//   // Compartir el archivo PDF
//   await Share.shareXFiles([XFile(file.path)], text: 'Factura $numeroFactura');
// }

// Future<void> sharePdf() async {
//   final output = await getTemporaryDirectory();
//   final file = File('${output.path}/factura.pdf');

//   if (await file.exists()) {
//     await Share.shareXFiles(
//       [XFile(file.path, name: 'factura.pdf')],
//       text: 'Aquí está tu factura en formato PDF.',
//     );
//   } else {
//     // Manejar el error si el archivo no existe
//     print('Error: El archivo no existe.');
//   }
// }
