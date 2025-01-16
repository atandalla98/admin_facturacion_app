// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detalle_pago_modelo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetallePagoModelo _$DetallePagoModeloFromJson(Map<String, dynamic> json) =>
    DetallePagoModelo(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      precio: (json['precio'] as num).toDouble(),
      iva: (json['iva'] as num).toDouble(),
      ice: (json['ice'] as num).toDouble(),
      irbpnr: (json['irbpnr'] as num).toDouble(),
      cantidad: (json['cantidad'] as num?)?.toInt() ?? 1,
    )
      ..subtotalConIVA = json['subtotalConIVA'] as String
      ..subtotalSinIVA = json['subtotalSinIVA'] as String
      ..subtotal = json['subtotal'] as String
      ..pvpReal = json['pvpReal'] as String
      ..impuestoIVA = json['impuestoIVA'] as String
      ..impuestoICE = json['impuestoICE'] as String
      ..impuestoIRBPNR = json['impuestoIRBPNR'] as String
      ..totalImpuestos = json['totalImpuestos'] as String
      ..total = json['total'] as String;

Map<String, dynamic> _$DetallePagoModeloToJson(DetallePagoModelo instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nombre': instance.nombre,
      'precio': instance.precio,
      'iva': instance.iva,
      'ice': instance.ice,
      'irbpnr': instance.irbpnr,
      'cantidad': instance.cantidad,
      'subtotalConIVA': instance.subtotalConIVA,
      'subtotalSinIVA': instance.subtotalSinIVA,
      'subtotal': instance.subtotal,
      'pvpReal': instance.pvpReal,
      'impuestoIVA': instance.impuestoIVA,
      'impuestoICE': instance.impuestoICE,
      'impuestoIRBPNR': instance.impuestoIRBPNR,
      'totalImpuestos': instance.totalImpuestos,
      'total': instance.total,
    };
