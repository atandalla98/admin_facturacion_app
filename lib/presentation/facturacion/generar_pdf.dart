import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:intl/intl.dart';

import '../../data/data.dart';
import '../../domain/domain.dart';
import '../administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart'; // Para formatear la fecha

Future<Uint8List> _getImageBytes(String imageUrl) async {
  if (imageUrl.startsWith('http')) {
    // Descargar la imagen desde la URL
    final response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Error al descargar la imagen: ${response.statusCode}');
    }
  } else {
    // Cargar imagen desde los assets
    final ByteData data = await rootBundle.load(imageUrl);
    return data.buffer.asUint8List();
  }
}
Future<void> generatePdf(
  FacturaDataModel factura,
  Empresa empresa,
  ClienteDataModel cliente,
  Sucursal sucursal,
  List<PuntosEmision> puntosEmision,
  String selectedPuntoEmisionId,
  List<DetallePagoModelo> detallesPago, // Detalles de pago
  String userImage,
) async {
  final pdf = pw.Document();

  // Obtener el punto de emisión seleccionado
  final puntoSeleccionado = puntosEmision.firstWhere(
    (punto) => punto.uid == selectedPuntoEmisionId,
    orElse: () => puntosEmision.first,
  );
  final secuencialResto = int.parse(puntoSeleccionado.secuencial) - 1;

  // Generar el número de factura
  final numeroFactura = '${sucursal.establecimiento}-${puntoSeleccionado.numero}-00000000$secuencialResto';

  // Formatear la fecha
  final fechaEmision = DateFormat('dd/MM/yyyy HH:mm:ss').format(factura.timestamp);
  // final imageLogo = await _loadAsset('assets/images/deuna_logo.jpg');
  // Obtener los bytes de la imagen
  final imageBytes = await _getImageBytes(userImage);

  final imageLogo = pw.MemoryImage(imageBytes);

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Encabezado
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Logo y datos del emisor con fondo oscuro
              pw.Expanded(
                flex: 2,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Center(
                      child: pw.Container(
                        width: 100,
                        height: 100,
                        decoration: pw.BoxDecoration(
                          shape: pw.BoxShape.circle, // Forma circular
                          image: pw.DecorationImage(
                            image: imageLogo, // Tu imagen cargada
                            fit: pw.BoxFit
                                .cover, // Ajustar la imagen para cubrir el círculo
                          ),
                        ),
                      ),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(8),
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('#f0f0f0'), // Fondo oscuro
                        borderRadius: pw.BorderRadius.circular(8),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _buildRichText(
                            'Emisor',
                            empresa.nombreComercial,
                          ),
                          _buildRichText('RUC', empresa.ruc),
                          _buildRichText(
                            'Agencia',
                            sucursal.nombre,
                          ),
                          _buildRichText(
                            'Correo',
                            empresa.email,
                          ),
                          _buildRichText(
                            'Teléfono',
                            empresa.celular,
                          ),
                          _buildRichText(
                            'Obligado a llevar contabilidad',
                            empresa.obligadoLlevarContabilidad == true
                                ? 'SI'
                                : 'NO',
                          ),
                          if (empresa.contribuyenteEspecial != null &&
                              empresa.contribuyenteEspecial!.isNotEmpty)
                            _buildRichText(
                              'Contribuyente Especial',
                              empresa.contribuyenteEspecial!,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Datos de la factura
              pw.Expanded(
                flex: 2,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      'FACTURA',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text('No. ${factura.guiaRemision}'),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(8),
                      decoration: pw.BoxDecoration(
                        border:
                            pw.Border.all(color: PdfColors.black, width: 0.5),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _buildRichText(
                              'Número de Autorización', factura.claveAcceso),
                          _buildRichText(
                            'Fecha y hora',
                            DateFormat('dd/MM/yyyy HH:mm:ss')
                                .format(factura.timestamp),
                          ),
                          _buildRichText('Ambiente', factura.tipoAmbiente),
                          _buildRichText('Emisión', factura.tipoEmision),
                          pw.Text('Clave de Acceso:',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                          pw.Text(factura.claveAcceso),
                          pw.BarcodeWidget(
                            data: factura.claveAcceso,
                            barcode: pw.Barcode.code128(),
                            width: 200,
                            height: 40,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 10),

          // Información del cliente
          pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.black, width: 0.5),
              ),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                          _buildClientInfoRow('Razón Social',
                              '${cliente.nombre} ${cliente.apellido}'),
                          _buildClientInfoRow('RUC', cliente.identificacion),
                          _buildClientInfoRow('Dirección', cliente.direccion),
                        ]
                        
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                        _buildClientInfoRow('Teléfono', cliente.celular),
                        _buildClientInfoRow('Correo', cliente.correo),
                        _buildClientInfoRow(
                          'Fecha de Emisión',
                          DateFormat('dd/MM/yyyy').format(factura.timestamp),
                        ),
                        ]
                        
                        ),
                      ],
                    ),
          
                  ])),
          pw.SizedBox(height: 10),

          // Detalles de pago
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.black, width: 0.5),
            children: [
              pw.TableRow(
                children: [
                  _buildTableCell('Código', isBold: true),
                  _buildTableCell('Cantidad', isBold: true),
                  _buildTableCell('Descripción', isBold: true),
                  _buildTableCell('Precio Unit.',
                      isBold: true, alignRight: true),
                  _buildTableCell('Descuento', isBold: true, alignRight: true),
                  _buildTableCell('Total', isBold: true, alignRight: true),
                ],
              ),
              ...factura.listaProductosConCantidad.map((producto) {
                final detalle = detallesPago.firstWhere(
                  (detalle) =>
                      detalle.nombre.trim().toLowerCase() ==
                      producto.nombre.trim().toLowerCase(),
                  orElse: () => DetallePagoModelo(
                    uid: '',
                    nombre: producto.nombre,
                    precio: 0.0,
                    iva: 0.0,
                    ice: 0.0,
                    irbpnr: 0.0,
                  ),
                );

                return pw.TableRow(
                  children: [
                    _buildTableCell(producto.codigo),
                    _buildTableCell(producto.cantidad.toString()),
                    _buildTableCell(producto.nombre),
                    _buildTableCell(
                        '\$${producto.precioUnitario.toStringAsFixed(2)}',
                        alignRight: true),
                    _buildTableCell('\$0.00', alignRight: true),
                    _buildTableCell('\$${detalle.total}', alignRight: true),
                  ],
                );
              }).toList(),
            ],
          ),
          pw.SizedBox(height: 10),

          // Formas de pago y totales
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Formas de pago
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(8),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.black, width: 0.5),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('Formas de Pago:',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                            pw.Text('${factura.formaPago}'),
                            pw.Text('\$${factura.total}'),
                            ]
                          )
                      
                    ],
                  ),
                ),
              ),
              pw.SizedBox(width: 10),

              // Totales
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(8),

                  child: pw.Table(
                    border:
                        pw.TableBorder.all(color: PdfColors.black, width: 0.5),
                    children: [
                      _buildTotalRow('Subtotal sin Impuestos:', '\$${double.parse(factura.pvpReal).toStringAsFixed(4)}'),
                      _buildTotalRow('Subtotal con IVA:','\$${double.parse(factura.subtotalConIVA).toStringAsFixed(4)}'),
                      _buildTotalRow('Subtotal sin IVA:','\$${double.parse(factura.subtotalSinIVA).toStringAsFixed(4)}'),
                      _buildTotalRow('Descuentos:','\$0.0000'),
                      _buildTotalRow('ICE:','\$${double.parse(factura.impuestoICE).toStringAsFixed(4)}'),
                      _buildTotalRow('IVA 15%:','\$${double.parse(factura.impuestoIVA).toStringAsFixed(4)}'),
                      _buildTotalRow('Total:','\$${double.parse(factura.total).toStringAsFixed(4)}'),

                      
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  // Guardar el PDF
  final output = await getTemporaryDirectory();
  final file = File('${output.path}/factura_$numeroFactura.pdf');
  await file.writeAsBytes(await pdf.save());

  // Compartir el archivo PDF
  await Share.shareXFiles([XFile(file.path)], text: 'Factura $numeroFactura');
}

Future<void> sharePdf() async {
  final output = await getTemporaryDirectory();
  final file = File('${output.path}/factura.pdf');

  if (await file.exists()) {
    await Share.shareXFiles(
      [XFile(file.path, name: 'factura.pdf')],
      text: 'Aquí está tu factura en formato PDF.',
    );
  } else {
    // Manejar el error si el archivo no existe
    print('Error: El archivo no existe.');
  }
}

pw.TableRow _buildTotalRow(String label, String value, {bool isBold = false}) {
  return pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.all(4),
        child: pw.Text(
          label,
          style: pw.TextStyle(
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.all(4),
        child: pw.Text(
          value,
          textAlign: pw.TextAlign.right,
          style: pw.TextStyle(
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
      ),
    ],
  );
}

// Helper functions for reusable components
pw.Widget _buildRichText(String label, String value, {PdfColor? color}) {
  return pw.RichText(
    text: pw.TextSpan(
      text: '$label: ',
      style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: color),
      children: [
        pw.TextSpan(
          text: value,
          style: pw.TextStyle(fontWeight: pw.FontWeight.normal, color: color),
        ),
      ],
    ),
  );
}

pw.Widget _buildClientInfoRow(String label, String value) {
  return pw.Row(
    children: [
      pw.Text('$label: ', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      pw.Text(value),
    ],
  );
}

pw.Widget _buildTableCell(String text,
    {bool isBold = false, bool alignRight = false}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.all(4),
    child: pw.Align(
      alignment:
          alignRight ? pw.Alignment.centerRight : pw.Alignment.centerLeft,
      child: pw.Text(
        text,
        style: pw.TextStyle(
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal),
      ),
    ),
  );
}
// Formatear la fecha
