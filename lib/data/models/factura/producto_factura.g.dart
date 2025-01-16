// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_factura.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoFacturaDataModel _$ProductoFacturaDataModelFromJson(
        Map<String, dynamic> json) =>
    ProductoFacturaDataModel(
      productoId: json['productoId'] as String,
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      cantidad: (json['cantidad'] as num).toInt(),
      precioUnitario: (json['precioUnitario'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductoFacturaDataModelToJson(
        ProductoFacturaDataModel instance) =>
    <String, dynamic>{
      'productoId': instance.productoId,
      'codigo': instance.codigo,
      'nombre': instance.nombre,
      'cantidad': instance.cantidad,
      'precioUnitario': instance.precioUnitario,
    };
