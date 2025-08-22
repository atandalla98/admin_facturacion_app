// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmpresaDataModel _$EmpresaDataModelFromJson(Map<String, dynamic> json) =>
    EmpresaDataModel(
      uid: json['uid'] as String,
      userId: json['userId'] as String,
      nombreComercial: json['nombreComercial'] as String,
      ruc: json['ruc'] as String,
      razonSocial: json['razonSocial'] as String,
      direccion: json['direccion'] as String,
      email: json['email'] as String,
      celular: json['celular'] as String,
      provincia: json['provincia'] as String,
      ciudad: json['ciudad'] as String,
      contribuyenteEspecial: json['contribuyenteEspecial'] as String?,
      obligadoLlevarContabilidad: json['obligadoLlevarContabilidad'] as bool,
      urlFileFacturaElectronica: json['urlFileFacturaElectronica'] as String?,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$EmpresaDataModelToJson(EmpresaDataModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nombreComercial': instance.nombreComercial,
      'ruc': instance.ruc,
      'razonSocial': instance.razonSocial,
      'direccion': instance.direccion,
      'email': instance.email,
      'celular': instance.celular,
      'provincia': instance.provincia,
      'ciudad': instance.ciudad,
      'contribuyenteEspecial': instance.contribuyenteEspecial,
      'urlFileFacturaElectronica': instance.urlFileFacturaElectronica,
      'obligadoLlevarContabilidad': instance.obligadoLlevarContabilidad,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
