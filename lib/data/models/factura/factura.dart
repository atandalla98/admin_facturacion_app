import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../../utils/convertors.dart';
import 'producto_factura.dart';

part 'factura.g.dart';

@JsonSerializable()
class FacturaDataModel {
  FacturaDataModel({
    required this.uid,
    required this.idCliente,
    required this.numeroFactura,
    required this.idUsuario, // Nuevo: ID del usuario que realiza la compra
    required this.listaProductosConCantidad,
    required this.subtotalConIVA,
    required this.subtotalSinIVA,
    required this.pvpReal,
    required this.impuestoIVA,
    required this.impuestoICE,
    required this.impuestoIRBPNR,
    required this.totalImpuestos,
    required this.total,
    required this.idEmpresa,
    required this.claveAcceso,
    required this.guiaRemision,
    required this.tipoAmbiente,
    required this.tipoEmision,
    required this.formaPago,
    required this.isEnabled,
    required this.detallesPago,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;

  final String idCliente; // ID del cliente que realiza la compra
  final String idUsuario; // ID del usuario que realiza la transacción
  final List<ProductoFacturaDataModel> listaProductosConCantidad;
  final List<DetallePagoModelo> detallesPago;

  String subtotalConIVA = '0.0';
  String subtotalSinIVA = '0.0';
  String pvpReal = '0.0';
  String impuestoIVA = '0.0';
  String impuestoICE = '0.0';
  String impuestoIRBPNR = '0.0';
  String totalImpuestos = '0.0';
  String total = '0.0';
  String idEmpresa;
  String numeroFactura;
  String claveAcceso;
  String guiaRemision;
  String tipoAmbiente;
  String tipoEmision;
  String formaPago;

  final bool isEnabled;

  @JsonKey(
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory FacturaDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return FacturaDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory FacturaDataModel.fromJson(Map<String, dynamic> json) =>
      _$FacturaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$FacturaDataModelToJson(this);
}
