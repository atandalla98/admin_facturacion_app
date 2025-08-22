// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identificacion_cliente.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdentificacionClienteDataModel _$IdentificacionClienteDataModelFromJson(
        Map<String, dynamic> json) =>
    IdentificacionClienteDataModel(
      uid: json['uid'] as String,
      identificacion: json['identificacion'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$IdentificacionClienteDataModelToJson(
        IdentificacionClienteDataModel instance) =>
    <String, dynamic>{
      'identificacion': instance.identificacion,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
