// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_emision.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TipoEmisionSRIDataModel _$TipoEmisionSRIDataModelFromJson(
        Map<String, dynamic> json) =>
    TipoEmisionSRIDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$TipoEmisionSRIDataModelToJson(
        TipoEmisionSRIDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
