import 'dart:math';

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/home/data/productos_datasource.dart';
import '../../administrador/home/models/producto_api_model.dart';

import '../../administrador/home/state/home_state.dart';
import '../state/detalle_factura_state.dart';

// Función para escanear código de barras y buscar el producto
Future<void> scanBarcodeProductos(WidgetRef ref, BuildContext context) async {
  try {
    // 📡 Obtener empresaId y sucursalId desde el provider
    final empresa = ref.read(empresaProvider);
    final String empresaId = empresa?.idEmpresa ?? '';
    final String sucursalId = empresa?.idSucursal ?? '';

    if (empresaId.isEmpty || sucursalId.isEmpty) {
      throw Exception("⚠️ No se encontró información de la empresa.");
    }

    var scanResult = await BarcodeScanner.scan();
    if (scanResult.rawContent.isNotEmpty) {
      String barcodeScanRes = scanResult.rawContent;

      final productoDataModel = await ref
          .read(productoApiDataSourceProvider)
          .getProductoByCodigo(barcodeScanRes, empresaId, sucursalId);

      if (productoDataModel == null) {
        mostrarMensaje(context, '⚠️ Producto no encontrado');
        return;
      }
      // 🎯 Convertir el resultado a `ProductoInfoApi`
      final producto = ProductoApiModel.fromJson(productoDataModel);

      // ✅ Verificar stock antes de agregar
      final int stockProducto = producto.stockAgencias.stockDisponible.toString().isNotEmpty
          ? int.tryParse(producto.stockAgencias.stockDisponible.toString()) ?? 0
          : 0;

      if (stockProducto > 0) {
        ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
        ref.read(cantidadesProvider.notifier).setCantidad(producto, 1);
        mostrarMensaje(context, '✅ Producto agregado: ${producto.nombre}');
      } else {
        mostrarMensaje(context,
            '⚠️ El producto ${producto.nombre} no tiene stock disponible');
      }
    }
  } catch (e) {
    mostrarMensaje(context, '❌ Error al buscar el producto: $e');
  }
}

/// **🔹 Función para mostrar mensajes SnackBar**
void mostrarMensaje(BuildContext context, String mensaje) {
  if (ScaffoldMessenger.maybeOf(context) != null) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensaje)));
  }
}
