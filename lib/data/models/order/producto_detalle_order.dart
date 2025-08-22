

import 'package:json_annotation/json_annotation.dart';

part 'producto_detalle_order.g.dart';
@JsonSerializable()
class ProductoDetalleOrder {
  final String codigo;
  final String producto;
  final String cantidadCaja;
  final String? bonificacionCaja;
  final String precioCaja;
  final String precioFinal;
  final String desc;
  final String descVal;
  final String impuestos;
  final String subtotal;
  final String subtotalConIVA;
  final String total;
  final String costo;
  final String utilidad;
  final String div;
  final String pvpr;
  final String ivaCodigo;
  final String ivaPorcentaje;

  ProductoDetalleOrder({
    required this.codigo, 
    required this.producto, 
    required this.cantidadCaja, 
    required this.bonificacionCaja, 
    required this.precioCaja, 
    required this.precioFinal, 
    required this.desc, 
    required this.descVal, 
    required this.impuestos, 
    required this.subtotal, 
    required this.subtotalConIVA,
    required this.total, 
    required this.costo, 
    required this.utilidad, 
    required this.div,
    required this.pvpr,
    required this.ivaCodigo,
    required this.ivaPorcentaje
    });

  //    Map<String, dynamic> toJson() {
  //   return {
  //     'codigo': codigo,
  //     'producto': producto,
  //     'cantidadCaja': cantidadCaja,
  //     'bonificacionCaja': bonificacionCaja,
  //     'precioCaja': precioCaja,
  //     'precioFinal': precioFinal,
  //     'desc': desc,
  //     'descVal': descVal,
  //     'impuestos': impuestos,
  //     'subtotal': subtotal,
  //     'total': total,
  //     'costo': costo,
  //     'utilidad': utilidad,
  //     'div': div,
  //     'pvpr': pvpr,
  //   };
  // }

  //  factory ProductoDetalleOrder.fromJson(Map<String, dynamic> json) {
  //   return ProductoDetalleOrder(
  //     codigo: json['codigo'],
  //     producto: json['producto'],
  //     cantidadCaja: json['cantidadCaja'],
  //     bonificacionCaja: json['bonificacionCaja'],
  //     precioCaja: json['precioCaja'],
  //     precioFinal: json['precioFinal'],
  //     desc: json['desc'],
  //     descVal: json['descVal'],
  //     impuestos: json['impuestos'],
  //     subtotal: json['subtotal'],
  //     total: json['total'],
  //     costo: json['costo'],
  //     utilidad: json['utilidad'],
  //     div: json['div'],
  //     pvpr: json['pvpr'],
  //   );
  // }

  ProductoDetalleOrder copyWith({
    String? codigo,
    String? producto,
    String? cantidadCaja,
    String? bonificacionCaja,
    String? precioCaja,
    String? precioFinal,
    String? desc,
    String? descVal,
    String? impuestos,
    String? subtotal,
    String? subtotalConIVA,
    String? total,
    String? costo,
    String? utilidad,
    String? div,
    String? pvpr,
    String? ivaCodigo,
    String? ivaPorcentaje,
  }) {
    return ProductoDetalleOrder(
      codigo: codigo ?? this.codigo,
      producto: producto ?? this.producto,
      cantidadCaja: cantidadCaja ?? this.cantidadCaja,
      bonificacionCaja: bonificacionCaja ?? this.bonificacionCaja,
      precioCaja: precioCaja ?? this.precioCaja,
      precioFinal: precioFinal ?? this.precioFinal,
      desc: desc ?? this.desc,
      descVal: descVal ?? this.descVal,
      impuestos: impuestos ?? this.impuestos,
      subtotal: subtotal ?? this.subtotal,
      subtotalConIVA: subtotalConIVA ?? this.subtotalConIVA,
      total: total ?? this.total,
      costo: costo ?? this.costo,
      utilidad: utilidad ?? this.utilidad,
      div: div ?? this.div,
      pvpr: pvpr ?? this.pvpr,
      ivaCodigo: ivaCodigo ?? this.ivaCodigo,
      ivaPorcentaje: ivaPorcentaje ?? this.ivaPorcentaje
    );
  }

    factory ProductoDetalleOrder.fromJson(Map<String, dynamic> json) =>
      _$ProductoDetalleOrderFromJson(json);

  Map<String, dynamic> toJson() => _$ProductoDetalleOrderToJson(this);

  
}
