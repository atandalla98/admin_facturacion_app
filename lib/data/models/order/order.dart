import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import 'producto_detalle_order.dart';
import '../../utils/convertors.dart';
import 'producto_order.dart';

part 'order.g.dart';

@JsonSerializable()
class OrderDataModel {
  OrderDataModel({
    required this.uid,
    required this.idCliente,
    required this.numeroFactura,
    required this.idUsuario, // Nuevo: ID del usuario que realiza la compra
    required this.listaProductosConCantidad,
    required this.subtotal,
    required this.pvpReal,
    required this.totalImpuestos,
    required this.total,
    required this.idEmpresa,
    required this.formaPago,
    required this.isEnabled,
    required this.detallesPago,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;

  final String idCliente; // ID del cliente que realiza la compra
  final String idUsuario; // ID del usuario que realiza la transacción
  final List<ProductoOrderDataModel> listaProductosConCantidad;
  final List<ProductoDetalleOrder> detallesPago;

  String subtotal = '0.0';
  String pvpReal = '0.0';
  String totalImpuestos = '0.0';
  String total = '0.0';
  String idEmpresa;
  String numeroFactura;
  String formaPago;

  final bool isEnabled;

  @JsonKey(
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory OrderDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return OrderDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory OrderDataModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDataModelToJson(this);
}
