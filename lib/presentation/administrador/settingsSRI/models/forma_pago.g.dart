// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forma_pago.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FormaPagoSRIDataModel _$FormaPagoSRIDataModelFromJson(
        Map<String, dynamic> json) =>
    FormaPagoSRIDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$FormaPagoSRIDataModelToJson(
        FormaPagoSRIDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
