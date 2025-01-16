// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comprobante_electronico.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComprobanteElectronicoSRIDataModel _$ComprobanteElectronicoSRIDataModelFromJson(
        Map<String, dynamic> json) =>
    ComprobanteElectronicoSRIDataModel(
      uid: json['uid'] as String,
      fechaEmision: json['fechaEmision'] as String,
      tipoComprobante: json['tipoComprobante'] as String,
      numeroRUC: json['numeroRUC'] as String,
      tipoAmbiente: json['tipoAmbiente'] as String,
      serie: json['serie'] as String,
      numeroComprobante: json['numeroComprobante'] as String,
      codigoNumerico: json['codigoNumerico'] as String,
      tipoEmision: json['tipoEmision'] as String,
      digitoVerificador: json['digitoVerificador'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$ComprobanteElectronicoSRIDataModelToJson(
        ComprobanteElectronicoSRIDataModel instance) =>
    <String, dynamic>{
      'fechaEmision': instance.fechaEmision,
      'tipoComprobante': instance.tipoComprobante,
      'numeroRUC': instance.numeroRUC,
      'tipoAmbiente': instance.tipoAmbiente,
      'serie': instance.serie,
      'numeroComprobante': instance.numeroComprobante,
      'codigoNumerico': instance.codigoNumerico,
      'tipoEmision': instance.tipoEmision,
      'digitoVerificador': instance.digitoVerificador,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
