// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cliente.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClienteDataModel _$ClienteDataModelFromJson(Map<String, dynamic> json) =>
    ClienteDataModel(
      uid: json['uid'] as String,
      idEmpresa: json['idEmpresa'] as String,
      nombreComercial: json['nombreComercial'] as String,
      tipoIdentificacion: json['tipoIdentificacion'] as String,
      identificacion: json['identificacion'] as String,
      nombre: json['nombre'] as String,
      apellido: json['apellido'] as String,
      direccion: json['direccion'] as String,
      correo: json['correo'] as String,
      celular: json['celular'] as String,
      isGringo: json['isGringo'] as bool,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$ClienteDataModelToJson(ClienteDataModel instance) =>
    <String, dynamic>{
      'idEmpresa': instance.idEmpresa,
      'tipoIdentificacion': instance.tipoIdentificacion,
      'identificacion': instance.identificacion,
      'nombre': instance.nombre,
      'apellido': instance.apellido,
      'direccion': instance.direccion,
      'correo': instance.correo,
      'celular': instance.celular,
      'nombreComercial': instance.nombreComercial,
      'isGringo': instance.isGringo,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
