

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/data.dart';
import '../../../domain/domain.dart';
import '../state/detalle_factura_state.dart';
import '../state/factura_state.dart';

// Función para escanear código de barras y buscar el producto
Future<void> scanBarcodeProductos(WidgetRef ref, BuildContext context) async {
  try {
    var scanResult = await BarcodeScanner.scan();
    if (scanResult.rawContent.isNotEmpty) {
      String barcodeScanRes = scanResult.rawContent;
      final productoStream = ref
          .read(productoRepositoryProvider)
          .getProductoByCodigo(barcodeScanRes);
          
      productoStream.listen((productoDataModel) {
        final producto = Producto.fromDataModel(productoDataModel);

        // Verificamos si el producto tiene stock mayor a 0 antes de agregarlo
        if (int.parse(producto.stock) > 0) {
          ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
          ref.read(cantidadesProvider.notifier).setCantidad(producto, 1); // Asignar cantidad inicial de 1
        } else {
          // Mostrar mensaje si el producto no tiene stock
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('El producto ${producto.nombre} no tiene stock disponible')),
          );
        }
      }, onError: (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Producto no encontrado')),
        );
      });
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Error al escanear el código de barras')),
    );
  }
}
