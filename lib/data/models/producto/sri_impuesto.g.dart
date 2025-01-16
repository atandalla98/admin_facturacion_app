// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sri_impuesto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SRIImpuestoDataModel _$SRIImpuestoDataModelFromJson(
        Map<String, dynamic> json) =>
    SRIImpuestoDataModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      codigo: json['codigo'] as String,
      isEnabled: json['isEnabled'] as bool,
    );

Map<String, dynamic> _$SRIImpuestoDataModelToJson(
        SRIImpuestoDataModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'codigo': instance.codigo,
      'isEnabled': instance.isEnabled,
    };
