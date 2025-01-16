
  // Función para buscar un producto por código ingresado manualmente
  import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/data.dart';
import '../../../domain/domain.dart';
import '../state/detalle_factura_state.dart';

Future<void> buscarProductoPorCodigo(String codigoProducto, WidgetRef ref, BuildContext context) async {
  try {
    final productoStream = ref
        .read(productoRepositoryProvider)
        .getProductoByCodigo(codigoProducto);

    productoStream.listen((productoDataModel) {
      final producto = Producto.fromDataModel(productoDataModel);

      // Verificamos si el producto tiene stock mayor a 0 antes de agregarlo
      if (int.parse(producto.stock) > 0) {
        ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
        ref.read(cantidadesProvider.notifier).setCantidad(producto, 1); // Asignar cantidad inicial de 1
      } else {
        // Solo mostrar el SnackBar si el widget está montado y el contexto es válido
        if (ScaffoldMessenger.maybeOf(context) != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('El producto ${producto.nombre} no tiene stock disponible')),
          );
        }
      }
    }, onError: (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Producto no encontrado')),
      );
    });
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Error al buscar el producto')),
    );
  }
}

