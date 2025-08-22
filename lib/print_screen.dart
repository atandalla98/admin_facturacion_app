// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import 'data/data.dart';
import 'data/models/order/order.dart';
import 'domain/entity/entity.dart';
import 'presentation/administrador/home/models/empresa_info_api.dart';
import 'presentation/facturacion/utils/obtener_fecha_formato.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;

  List<Printer> printers = [];

  StreamSubscription<List<Printer>>? _devicesStreamSubscription;

  // Get Printer List
  void startScan() async {
    _devicesStreamSubscription?.cancel();
    await _flutterThermalPrinterPlugin.getPrinters(connectionTypes: [
      ConnectionType.USB,
      ConnectionType.BLE,
    ]);
    _devicesStreamSubscription = _flutterThermalPrinterPlugin.devicesStream
        .listen((List<Printer> event) {
      log(event.map((e) => e.name).toList().toString());
      setState(() {
        printers = event;
        printers
            .removeWhere((element) => element.name == null || element.name == ''
                //  ||
                // !element.name!.toLowerCase().contains('print')
                );
      });
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      startScan();
    });
  }

  stopScan() {
    _flutterThermalPrinterPlugin.stopScan();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // startScan();
                startScan();
              },
              child: const Text('Get Printers'),
            ),
            ElevatedButton(
              onPressed: () {
                // startScan();
                stopScan();
              },
              child: const Text('Stop Scan'),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: printers.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () async {
                      if (printers[index].isConnected ?? false) {
                        await _flutterThermalPrinterPlugin
                            .disconnect(printers[index]);
                      } else {
                        await _flutterThermalPrinterPlugin
                            .connect(printers[index]);
                      }
                    },
                    title: Text(printers[index].name ?? 'No Name'),
                    subtitle: Text("Connected: ${printers[index].isConnected}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.connect_without_contact),
                      onPressed: () async {
                        // final profile = await CapabilityProfile.load();
                        // final generator = Generator(PaperSize.mm72, profile);
                        // List<int> bytes = [];

                        // bytes += await generateInvoiceContent(
                        //     generator, invoiceModel);
                        // bytes += generator.cut();
                        // await _flutterThermalPrinterPlugin.printData(
                        //   printers[index],
                        //   bytes,
                        //   longData: true,
                        // );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<List<int>> generateInvoiceContent(
    Generator generator,
    OrderDataModel data,
    Cliente selectedClient,
    EmpresaInfoApi empresa) async {
  List<int> bytes = [];

  // Encabezado de la Factura
  bytes += generator.text(
    '${empresa.nombreComercial}',
    styles: PosStyles(
        align: PosAlign.center, bold: true, height: PosTextSize.size2),
  );
  bytes += generator.text(
    'RUC: ${empresa.rucEmpresa}',
    styles: PosStyles(
        align: PosAlign.center, bold: true, height: PosTextSize.size1),
  );


  // bytes += generator.text(
  //   'Clave de Acceso: ${data.claveAcceso}',
  //   styles: PosStyles(),
  // );

  bytes += generator.text(
    'FECHA:  ${obtenerFechaFormatoCompleto(data.timestamp)}',
    styles: PosStyles(),
  );

  bytes += generator.text(
    'N. Comprobante: ${data.numeroFactura}',
    styles: PosStyles(),
  );

  // bytes += generator.row([
  //   PosColumn(width: 6, text: 'N Comprobante: ${data.numeroFactura}'),
  //   PosColumn(
  //       width: 6,
  //       text: 'FECHA: ${obtenerFechaFormatoCompleto(data.timestamp)}',
  //       styles: PosStyles(align: PosAlign.right)),
  // ]);

  bytes += generator.emptyLines(1);

  // Información del Cliente
  bytes += generator.text(
      'Cliente: ${selectedClient.nombre} ${selectedClient.apellido}',
      styles: PosStyles(bold: true));
  bytes += generator.text('RUC/ID: ${selectedClient.identificacion}');
  bytes += generator.text('Forma de Pago: ${data.formaPago}');
  // bytes += generator.text('Telefono: ${selectedClient.celular}');
  // bytes += generator.text('Dirección: ${selectedClient.direccion}');
  bytes += generator.emptyLines(1);

  // Encabezados de los Productos
  bytes += generator.row([
    PosColumn(
        width: 2,
        text: 'Cant.',
        styles: PosStyles(bold: true, align: PosAlign.center)),
    PosColumn(
        width: 4,
        text: 'Descripcion',
        styles: PosStyles(bold: true, align: PosAlign.left)),
    PosColumn(
        width: 3,
        text: 'P. Unit.',
        styles: PosStyles(bold: true, align: PosAlign.right)),
    PosColumn(
        width: 3,
        text: 'Valor',
        styles: PosStyles(bold: true, align: PosAlign.right)),
  ]);

  // Iterar sobre la lista de productos
  for (final product in data.detallesPago) {
    bytes += generator.row([
      PosColumn(
          width: 2,
          text: product.cantidadCaja.toString(),
          styles: PosStyles(align: PosAlign.center)),
      PosColumn(
          width: 5,
          text: product.producto,
          styles: PosStyles(align: PosAlign.left)),
      PosColumn(
          width: 2,
          text: product.precioFinal,
          styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          width: 3,
          text: product.total,
          styles: PosStyles(align: PosAlign.right)),
    ]);
  }

  bytes += generator.emptyLines(1);

  // Totales alineados a la derecha
  bytes += generator.row([
    PosColumn(
        width: 9,
        text: 'Subtotal:',
        styles: PosStyles(align: PosAlign.right, bold: true)),
    PosColumn(
        width: 3,
        text: '${data.subtotal}',
        styles: PosStyles(align: PosAlign.right)),
  ]);
  bytes += generator.row([
    PosColumn(
        width: 9,
        text: 'IVA 15%:',
        styles: PosStyles(align: PosAlign.right, bold: true)),
    PosColumn(
        width: 3,
        text: '${data.totalImpuestos}',
        styles: PosStyles(align: PosAlign.right)),
  ]);
  bytes += generator.row([
    PosColumn(
        width: 9,
        text: 'Descuento:',
        styles: PosStyles(align: PosAlign.right, bold: true)),
    PosColumn(width: 3, text: '0.00', styles: PosStyles(align: PosAlign.right)),
  ]);
  bytes += generator.row([
    PosColumn(
        width: 9,
        text: 'Total:',
        styles: PosStyles(
            align: PosAlign.right, bold: true, height: PosTextSize.size1)),
    PosColumn(
        width: 3,
        text: '${data.total}',
        styles: PosStyles(
            align: PosAlign.right, bold: true, height: PosTextSize.size1)),
  ]);

  bytes += generator.text('Forma de Pago: ${data.formaPago}');

  bytes += generator.emptyLines(2);

  // Mensaje de agradecimiento
  bytes += generator.text(
    '¡Muchas gracias por su compra!',
    styles: PosStyles(align: PosAlign.center, bold: true),
  );
  bytes += generator.text(
    'Cambios presentando este detalle de compra.',
    styles: PosStyles(align: PosAlign.center),
  );
  bytes += generator.text(
    'Su factura electrónica puede encontrarla aquí:',
    styles: PosStyles(align: PosAlign.center),
  );

  // Código QR (pequeño)
  // bytes += generator.qrcode(
  //   '${data.claveAcceso}',
  //   size: QRSize.size4,
  //   align: PosAlign.center,
  // );

  bytes += generator.emptyLines(1);

  return bytes;
}



// Future<List<int>> generateInvoiceContent(
//   Generator generator,
//   FacturaDataModel data,
//   Cliente selectedClient,
//   EmpresaInfoApi empresa
// ) async {
//   List<int> bytes = [];

//   // Encabezado de la Factura
//   bytes += generator.text(
//     '${empresa.nombreComercial}',
//     styles: PosStyles(
//         align: PosAlign.center, bold: true, height: PosTextSize.size2),
//   );
//   // bytes += generator.text(
//   //   '${empresa.direccion}',
//   //   styles: PosStyles(align: PosAlign.center),
//   // );
//   bytes += generator.text(
//     'RUC: ${empresa.rucEmpresa}',
//     styles: PosStyles(align: PosAlign.center),
//   );
//   bytes += generator.text(
//     'Clave de Acceso: ${data.claveAcceso}',
//     styles: PosStyles(align: PosAlign.center),
//   );
//   bytes += generator.emptyLines(1);

//   bytes += generator.row([
//     PosColumn(width: 6, text: 'N Comprobante: ${data.numeroFactura}'),
//     PosColumn(
//         width: 6,
//         text: 'FECHA: ${obtenerFechaFormatoCompleto(data.timestamp)}',
//         styles: PosStyles(align: PosAlign.right)),
//   ]);

//   bytes += generator.emptyLines(1);

//   // Información del Cliente
//   bytes += generator.text('Cliente: ${selectedClient.nombre} ${selectedClient.apellido}',
//       styles: PosStyles(bold: true));
//   bytes += generator.text('RUC/ID: ${selectedClient.identificacion}');
//   // bytes += generator.text('Telefono: ${selectedClient.celular}');
//   // bytes += generator.text('Dirección: ${selectedClient.direccion}');

//   bytes += generator.emptyLines(1);

//   // Encabezados de los Productos
//   bytes += generator.row([
//     PosColumn(width: 2, text: 'Cant.', styles: PosStyles(bold: true)),
//     PosColumn(width: 4, text: 'Descriçion', styles: PosStyles(bold: true)),
//     PosColumn(width: 3, text: 'P. Unit.', styles: PosStyles(bold: true)),
//     PosColumn(width: 3, text: 'Valor', styles: PosStyles(bold: true)),
//   ]);

//   // Iterar sobre la lista de productos
//   for (final product in data.detallesPago) {
//     bytes += generator.row([
//       PosColumn(width: 2, text: product.cantidad.toStringAsFixed(2)),
//       PosColumn(width: 4, text: product.nombre),
//       PosColumn(width: 3, text: product.precio.toStringAsFixed(2)),
//       PosColumn(width: 3, text: product.total.toStringAsFixed(2)),
//     ]);
//   }

//   bytes += generator.emptyLines(1);

//   // Totales
//   bytes += generator.text('Forma de Pago: ${data.formaPago}');
//   bytes += generator.text('Subtotal: ${data.subtotalConIVA}');
//   bytes += generator.text('IVA 15%: ${data.impuestoIVA}');
//   bytes += generator.text('Descuento: 0.00');
//   bytes += generator.text('Total: ${data.total}',
//       styles: PosStyles(bold: true));

//   bytes += generator.emptyLines(2);

//   // Mensaje de agradecimiento
//   bytes += generator.text(
//     '¡Muchas gracias por su compra!',
//     styles: PosStyles(align: PosAlign.center, bold: true),
//   );
//   bytes += generator.text(
//     'Cambios presentando este detalle de compra.',
//     styles: PosStyles(align: PosAlign.center),
//   );
//   bytes += generator.text(
//     'Su factura electrónica puede encontrarla aquí:',
//     styles: PosStyles(align: PosAlign.center),
//   );

//   // Código QR (pequeño)
//   bytes += generator.qrcode('${data.claveAcceso}', size: QRSize.size4, align: PosAlign.center,);

//   bytes += generator.emptyLines(1);

//   return bytes;
// }

class InvoiceModel {
  final String invoiceNumber;
  final String date;
  final String nit;
  final String phone;
  final String address;
  final String email;
  final String customerName;
  final String sellerName;
  final List<ProductItem> productList;

  InvoiceModel({
    required this.invoiceNumber,
    required this.date,
    required this.nit,
    required this.phone,
    required this.address,
    required this.email,
    required this.customerName,
    required this.sellerName,
    required this.productList,
  });
}

class ProductItem {
  final String productName;
  final String quantity;
  final String unitPrice;
  final String totalPrice;

  ProductItem({
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });
}

final invoiceModel = InvoiceModel(
  invoiceNumber: '10012',
  date: '2023-03-20',
  nit: '5255147014',
  phone: '63839411',
  address: 'Dir. Av. Blanco Galindo Km 10',
  email: 'ventas@innovate.bo',
  customerName: 'Guillermo Maximiliano Sanchez',
  sellerName: 'Alejandra Alegre',
  productList: [
    ProductItem(
      productName: 'Impresora DP 23',
      quantity: '1',
      unitPrice: 'Bs. 590.00',
      totalPrice: 'Bs. 590.00',
    ),
    ProductItem(
      productName: 'Cartucho de tinta',
      quantity: '2',
      unitPrice: 'Bs. 150.00',
      totalPrice: 'Bs. 300.00',
    ),
  ],
);
