// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sucursal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SucursalDataModel _$SucursalDataModelFromJson(Map<String, dynamic> json) =>
    SucursalDataModel(
      uid: json['uid'] as String,
      idEmpresa: json['idEmpresa'] as String,
      nombre: json['nombre'] as String,
      celular: json['celular'] as String,
      puntosEmision: (json['puntosEmision'] as List<dynamic>)
          .map((e) =>
              SucursalPuntoEmisionDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      establecimiento: json['establecimiento'] as String,
      direccion: json['direccion'] as String,
      provincia: json['provincia'] as String,
      ciudad: json['ciudad'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$SucursalDataModelToJson(SucursalDataModel instance) =>
    <String, dynamic>{
      'idEmpresa': instance.idEmpresa,
      'nombre': instance.nombre,
      'establecimiento': instance.establecimiento,
      'direccion': instance.direccion,
      'provincia': instance.provincia,
      'ciudad': instance.ciudad,
      'celular': instance.celular,
      'puntosEmision': instance.puntosEmision,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
