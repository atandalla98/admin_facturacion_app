// import 'package:blue_thermal_printer/blue_thermal_printer.dart';
// import 'package:flutter/services.dart';

// import '../../../../domain/entity/entity.dart';
// import '../../../facturacion/utils/obtener_fecha_formato.dart';

// //import 'package:http/http.dart' as http;
// class TestPrintOrder {
//   BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;

//   Future<void> printFactura(
//       Factura factura, Empresa empresa, String imageUrl) async {
//     final fecha = obtenerFechaFormatoCompleto(factura.timestamp);

//     ByteData bytesAsset =
//         await rootBundle.load("assets/icons/logo_medicam.jpg");
//     Uint8List imageBytes = bytesAsset.buffer
//         .asUint8List(bytesAsset.offsetInBytes, bytesAsset.lengthInBytes);

//     bluetooth.isConnected.then((isConnected) {
//       if (isConnected == true) {
//         bluetooth.printCustom(empresa.nombreComercial, 2, 1); // Título de la empresa
//         bluetooth.printNewLine();
//         bluetooth.printCustom('Factura', 2, 1); // Título de la empresa
//         bluetooth.printCustom('N: ${factura.numeroFactura}', 1, 0);
//         bluetooth.printCustom('Fecha: ${fecha}', 1, 0);
//         bluetooth.printCustom("=".padRight(32, '='), 1, 0);

//         // Detalles de los productos
//         for (var item in factura.detallesPago) {
//           // Nombre del producto en una línea
//           bluetooth.printCustom(item.nombre, 1, 0);

//           // Precio x Cantidad y Total en otra línea
//           bluetooth.printLeftRight(
//             "${item.precio.toStringAsFixed(4)} x ${item.cantidad}",
//             "${(double.parse(item.total).toStringAsFixed(4))}",
//             0,
//           );
//         }

//         bluetooth.printNewLine();
//         bluetooth.printLeftRight("TOTAL:", "${double.parse(factura.total).toStringAsFixed(4)}", 1);
//         bluetooth.printCustom("=".padRight(32, '='), 1, 0);
//         bluetooth.printNewLine();

//         // Mensaje de agradecimiento
//         bluetooth.printCustom("Gracias por su compra!", 1, 1);
//         bluetooth.printNewLine();
//         bluetooth.printCustom("=".padRight(32, '='), 1, 0);
//         bluetooth.paperCut();
//       } else {
//         print("Impresora no conectada");
//       }
//     });
//   }
// }

// String reemplazarCaracteres(String input) {
//   const replacements = {
//     'á': 'a',
//     'é': 'e',
//     'í': 'i',
//     'ó': 'o',
//     'ú': 'u',
//     'Á': 'A',
//     'É': 'E',
//     'Í': 'I',
//     'Ó': 'O',
//     'Ú': 'U',
//     'ñ': 'n',
//     'Ñ': 'N'
//   };

//   final output = input.split('').map((c) => replacements[c] ?? c).join();
//   return output;
// }


// // Future<Uint8List> getPrintableImage(String? imageUrl) async {
// //   try {
// //     Uint8List imageBytes;

// //     if (imageUrl != null && imageUrl.startsWith('http')) {
// //       // Descargar imagen desde URL
// //       final response = await http.get(Uri.parse(imageUrl));
// //       if (response.statusCode == 200) {
// //         imageBytes = response.bodyBytes;
// //       } else {
// //         throw Exception('Error al descargar la imagen: ${response.statusCode}');
// //       }
// //     } else {
// //       // Cargar imagen predeterminada desde assets
// //       final ByteData bytesAsset = await rootBundle.load("assets/icons/logo_medicam.jpg");
// //       imageBytes = bytesAsset.buffer.asUint8List(bytesAsset.offsetInBytes, bytesAsset.lengthInBytes);
// //     }

// //     // Convertir a blanco y negro y ajustar tamaño
// //     final img.Image? originalImage = img.decodeImage(imageBytes);
// //     if (originalImage != null) {
// //       // Ajustar tamaño para impresora térmica
// //       final img.Image resizedImage = img.copyResize(originalImage, width: 384); // Ajusta al ancho de la impresora
// //       final img.Image bwImage = img.grayscale(resizedImage);
// //       return Uint8List.fromList(img.encodePng(bwImage)); // Devuelve en formato PNG
// //     } else {
// //       throw Exception("No se pudo procesar la imagen");
// //     }
// //   } catch (e) {
// //     throw Exception("Error al procesar la imagen: $e");
// //   }
// // }
