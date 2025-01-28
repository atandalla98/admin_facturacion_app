// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sucursal_punto_emision.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SucursalPuntoEmisionDataModel _$SucursalPuntoEmisionDataModelFromJson(
        Map<String, dynamic> json) =>
    SucursalPuntoEmisionDataModel(
      uid: json['uid'] as String,
      numero: json['numero'] as String,
      secuencial: json['secuencial'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
      modoApp: json['modoApp'] as String,
      nombrePersonal: json['nombrePersonal'] as String? ?? '',
      codigoAutorizacion: json['codigoAutorizacion'] as String? ?? '',
      isEnabledModoApp: json['isEnabledModoApp'] as bool? ?? false,
    );

Map<String, dynamic> _$SucursalPuntoEmisionDataModelToJson(
        SucursalPuntoEmisionDataModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'numero': instance.numero,
      'secuencial': instance.secuencial,
      'isEnabled': instance.isEnabled,
      'modoApp': instance.modoApp,
      'nombrePersonal': instance.nombrePersonal,
      'codigoAutorizacion': instance.codigoAutorizacion,
      'isEnabledModoApp': instance.isEnabledModoApp,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
