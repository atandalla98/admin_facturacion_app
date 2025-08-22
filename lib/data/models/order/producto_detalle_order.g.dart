// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_detalle_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoDetalleOrder _$ProductoDetalleOrderFromJson(
        Map<String, dynamic> json) =>
    ProductoDetalleOrder(
      codigo: json['codigo'] as String,
      producto: json['producto'] as String,
      cantidadCaja: json['cantidadCaja'] as String,
      bonificacionCaja: json['bonificacionCaja'] as String?,
      precioCaja: json['precioCaja'] as String,
      precioFinal: json['precioFinal'] as String,
      desc: json['desc'] as String,
      descVal: json['descVal'] as String,
      impuestos: json['impuestos'] as String,
      subtotal: json['subtotal'] as String,
      subtotalConIVA: json['subtotalConIVA'] as String,
      total: json['total'] as String,
      costo: json['costo'] as String,
      utilidad: json['utilidad'] as String,
      div: json['div'] as String,
      pvpr: json['pvpr'] as String,
      ivaCodigo: json['ivaCodigo'] as String,
      ivaPorcentaje: json['ivaPorcentaje'] as String,
    );

Map<String, dynamic> _$ProductoDetalleOrderToJson(
        ProductoDetalleOrder instance) =>
    <String, dynamic>{
      'codigo': instance.codigo,
      'producto': instance.producto,
      'cantidadCaja': instance.cantidadCaja,
      'bonificacionCaja': instance.bonificacionCaja,
      'precioCaja': instance.precioCaja,
      'precioFinal': instance.precioFinal,
      'desc': instance.desc,
      'descVal': instance.descVal,
      'impuestos': instance.impuestos,
      'subtotal': instance.subtotal,
      'subtotalConIVA': instance.subtotalConIVA,
      'total': instance.total,
      'costo': instance.costo,
      'utilidad': instance.utilidad,
      'div': instance.div,
      'pvpr': instance.pvpr,
      'ivaCodigo': instance.ivaCodigo,
      'ivaPorcentaje': instance.ivaPorcentaje,
    };
