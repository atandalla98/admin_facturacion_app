// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tipo_ambiente.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TipoAmbienteSRIDataModel _$TipoAmbienteSRIDataModelFromJson(
        Map<String, dynamic> json) =>
    TipoAmbienteSRIDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$TipoAmbienteSRIDataModelToJson(
        TipoAmbienteSRIDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
