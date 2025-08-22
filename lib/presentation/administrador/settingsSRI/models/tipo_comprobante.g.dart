// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_comprobante.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TipoComprobanteSRIDataModel _$TipoComprobanteSRIDataModelFromJson(
        Map<String, dynamic> json) =>
    TipoComprobanteSRIDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$TipoComprobanteSRIDataModelToJson(
        TipoComprobanteSRIDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
