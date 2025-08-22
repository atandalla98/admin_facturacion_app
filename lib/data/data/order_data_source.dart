import 'package:admin_facturacion_app/data/models/order/producto_detalle_order.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../data.dart';
import '../interfaces/order_interface.dart';
import '../models/factura/producto_factura.dart';
import '../models/order/order.dart';
import '../models/order/producto_order.dart';

class _OrderDataSource implements OrderRepository {
  _OrderDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<OrderDataModel?> createOrder({
    required String idCliente,
    required String idUsuario,
    required String numeroFactura,
    required String idEmpresa,
    required String pvpReal,
    required String totalImpuestos,
    required String subtotal,
    required String total,
    required String formaPago,
    required List<ProductoOrderDataModel> listaProductosConCantidad,
    required List<ProductoDetalleOrder> detallesPago,
    required bool isEnabled,
  }) async {
    try {
      final factura = OrderDataModel(
          idCliente: idCliente,
          subtotal: subtotal,
          uid: '',
          numeroFactura: numeroFactura,
          idUsuario: idUsuario,
          idEmpresa: idEmpresa,
          listaProductosConCantidad: listaProductosConCantidad,
          pvpReal: pvpReal,
          totalImpuestos: totalImpuestos,
          total: total,
          formaPago: formaPago,
          detallesPago: detallesPago,
          isEnabled: isEnabled,
          timestamp: DateTime.now());

      // Convertir la factura a JSON antes de enviarla a Firebase
      final facturaJson = factura.toJson();

      // Asegurarte de que 'listaProductosConCantidad' sea una lista de mapas JSON
      facturaJson['listaProductosConCantidad'] =
          factura.listaProductosConCantidad.map((e) => e.toJson()).toList();

      // Asegurar que 'detallesPago' también sea una lista de mapas JSON
      facturaJson['detallesPago'] =
          factura.detallesPago.map((e) => e.toJson()).toList();

      // Guardar en Firestore y obtener referencia del documento
      final document = await firestore
          .collection(CollectionsName.facturas.name)
          .add(facturaJson);

      // Obtener el documento guardado para retornar el UID asignado
      final savedSnapshot = await document.get();

      if (savedSnapshot.exists) {
        return OrderDataModel.fromJson({
          ...savedSnapshot.data()!,
          'uid': savedSnapshot.id,
        });
      } else {
        throw Exception('No se pudo obtener la factura guardada.');
      }
    } catch (e) {
      throw Exception('Failed to create factura: $e');
    }
  }
}

final orderDataSourceProvider = Provider(
  (ref) => _OrderDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
