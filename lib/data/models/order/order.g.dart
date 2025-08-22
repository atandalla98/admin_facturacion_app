// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDataModel _$OrderDataModelFromJson(Map<String, dynamic> json) =>
    OrderDataModel(
      uid: json['uid'] as String,
      idCliente: json['idCliente'] as String,
      numeroFactura: json['numeroFactura'] as String,
      idUsuario: json['idUsuario'] as String,
      listaProductosConCantidad: (json['listaProductosConCantidad']
              as List<dynamic>)
          .map(
              (e) => ProductoOrderDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subtotal: json['subtotal'] as String,
      pvpReal: json['pvpReal'] as String,
      totalImpuestos: json['totalImpuestos'] as String,
      total: json['total'] as String,
      idEmpresa: json['idEmpresa'] as String,
      formaPago: json['formaPago'] as String,
      isEnabled: json['isEnabled'] as bool,
      detallesPago: (json['detallesPago'] as List<dynamic>)
          .map((e) => ProductoDetalleOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$OrderDataModelToJson(OrderDataModel instance) =>
    <String, dynamic>{
      'idCliente': instance.idCliente,
      'idUsuario': instance.idUsuario,
      'listaProductosConCantidad': instance.listaProductosConCantidad,
      'detallesPago': instance.detallesPago,
      'subtotal': instance.subtotal,
      'pvpReal': instance.pvpReal,
      'totalImpuestos': instance.totalImpuestos,
      'total': instance.total,
      'idEmpresa': instance.idEmpresa,
      'numeroFactura': instance.numeroFactura,
      'formaPago': instance.formaPago,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
