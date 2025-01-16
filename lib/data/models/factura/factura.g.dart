// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'factura.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FacturaDataModel _$FacturaDataModelFromJson(Map<String, dynamic> json) =>
    FacturaDataModel(
      uid: json['uid'] as String,
      idCliente: json['idCliente'] as String,
      numeroFactura: json['numeroFactura'] as String,
      idUsuario: json['idUsuario'] as String,
      listaProductosConCantidad:
          (json['listaProductosConCantidad'] as List<dynamic>)
              .map((e) =>
                  ProductoFacturaDataModel.fromJson(e as Map<String, dynamic>))
              .toList(),
      subtotalConIVA: json['subtotalConIVA'] as String,
      subtotalSinIVA: json['subtotalSinIVA'] as String,
      pvpReal: json['pvpReal'] as String,
      impuestoIVA: json['impuestoIVA'] as String,
      impuestoICE: json['impuestoICE'] as String,
      impuestoIRBPNR: json['impuestoIRBPNR'] as String,
      totalImpuestos: json['totalImpuestos'] as String,
      total: json['total'] as String,
      idEmpresa: json['idEmpresa'] as String,
      claveAcceso: json['claveAcceso'] as String,
      guiaRemision: json['guiaRemision'] as String,
      tipoAmbiente: json['tipoAmbiente'] as String,
      tipoEmision: json['tipoEmision'] as String,
      formaPago: json['formaPago'] as String,
      isEnabled: json['isEnabled'] as bool,
      detallesPago: (json['detallesPago'] as List<dynamic>)
          .map((e) => DetallePagoModelo.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$FacturaDataModelToJson(FacturaDataModel instance) =>
    <String, dynamic>{
      'idCliente': instance.idCliente,
      'idUsuario': instance.idUsuario,
      'listaProductosConCantidad': instance.listaProductosConCantidad,
      'detallesPago': instance.detallesPago,
      'subtotalConIVA': instance.subtotalConIVA,
      'subtotalSinIVA': instance.subtotalSinIVA,
      'pvpReal': instance.pvpReal,
      'impuestoIVA': instance.impuestoIVA,
      'impuestoICE': instance.impuestoICE,
      'impuestoIRBPNR': instance.impuestoIRBPNR,
      'totalImpuestos': instance.totalImpuestos,
      'total': instance.total,
      'idEmpresa': instance.idEmpresa,
      'numeroFactura': instance.numeroFactura,
      'claveAcceso': instance.claveAcceso,
      'guiaRemision': instance.guiaRemision,
      'tipoAmbiente': instance.tipoAmbiente,
      'tipoEmision': instance.tipoEmision,
      'formaPago': instance.formaPago,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
