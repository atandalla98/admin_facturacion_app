// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_impuesto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoImpuestoDataModel _$ProductoImpuestoDataModelFromJson(
        Map<String, dynamic> json) =>
    ProductoImpuestoDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      valor: json['valor'] as String,
      sriImpuestoId: json['sriImpuestoId'] as String,
      sriCodigo: json['sriCodigo'] as String,
      tipo: json['tipo'] as String,
      isEnabled: json['isEnabled'] as bool,
    );

Map<String, dynamic> _$ProductoImpuestoDataModelToJson(
        ProductoImpuestoDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'valor': instance.valor,
      'sriImpuestoId': instance.sriImpuestoId,
      'sriCodigo': instance.sriCodigo,
      'tipo': instance.tipo,
      'isEnabled': instance.isEnabled,
    };
