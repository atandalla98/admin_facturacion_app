
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/utils/convertors.dart';

part 'comprobante_electronico.g.dart';

@JsonSerializable()
class ComprobanteElectronicoSRIDataModel {
    ComprobanteElectronicoSRIDataModel({
    required this.uid,
    required this.fechaEmision,
    required this.tipoComprobante,
    required this.numeroRUC,
    required this.tipoAmbiente,
    required this.serie,
    required this.numeroComprobante,
    required this.codigoNumerico,
    required this.tipoEmision,
    required this.digitoVerificador,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;

  final String fechaEmision; // Formato ddmmaaaa, longitud 8
  final String tipoComprobante; // Tabla 4, longitud 2
  final String numeroRUC; // Formato 1234567890001, longitud 13
  final String tipoAmbiente; // Tabla 5, longitud 1
  final String serie; // Formato 001001, longitud 6
  final String numeroComprobante; // Formato 000000001, longitud 9
  final String codigoNumerico; // Numérico, longitud 8
  final String tipoEmision; // Tabla 2, longitud 1
  final String digitoVerificador; // Numérico, módulo 11, longitud 1
  
  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;
  
  
  factory ComprobanteElectronicoSRIDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return ComprobanteElectronicoSRIDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory ComprobanteElectronicoSRIDataModel.fromJson(Map<String, dynamic> json) =>
      _$ComprobanteElectronicoSRIDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ComprobanteElectronicoSRIDataModelToJson(this);

  // Método para generar clave de acceso como cadena concatenada
  String generarClaveAcceso() {
    return '$fechaEmision$tipoComprobante$numeroRUC$tipoAmbiente$serie$numeroComprobante$codigoNumerico$tipoEmision$digitoVerificador';
  }

    ComprobanteElectronicoSRIDataModel copyWith({
    String? uid,
    String? fechaEmision,
    String? tipoComprobante,
    String? numeroRUC,
    String? tipoAmbiente,
    String? serie,
    String? numeroComprobante,
    String? codigoNumerico,
    String? tipoEmision,
    String? digitoVerificador,
    bool? isEnabled,
    DateTime? timestamp,
  }) {
    return ComprobanteElectronicoSRIDataModel(
      uid: uid ?? this.uid,
      fechaEmision: fechaEmision ?? this.fechaEmision,
      tipoComprobante: tipoComprobante ?? this.tipoComprobante,
      numeroRUC: numeroRUC ?? this.numeroRUC,
      tipoAmbiente: tipoAmbiente ?? this.tipoAmbiente,
      serie: serie ?? this.serie,
      numeroComprobante: numeroComprobante ?? this.numeroComprobante,
      codigoNumerico: codigoNumerico ?? this.codigoNumerico,
      tipoEmision: tipoEmision ?? this.tipoEmision,
      digitoVerificador: digitoVerificador ?? this.digitoVerificador,
      isEnabled: isEnabled ?? this.isEnabled,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  // // Método para validar el formato y longitud de cada campo
  // bool validar() {
  //   if (fechaEmision.length != 8 || !RegExp(r'^\d{8}$').hasMatch(fechaEmision)) return false;
  //   if (tipoComprobante.length != 2) return false;
  //   if (numeroRUC.length != 13 || !RegExp(r'^\d{13}$').hasMatch(numeroRUC)) return false;
  //   if (tipoAmbiente.length != 1 || !RegExp(r'^\d{1}$').hasMatch(tipoAmbiente)) return false;
  //   if (serie.length != 6 || !RegExp(r'^\d{6}$').hasMatch(serie)) return false;
  //   if (numeroComprobante.length != 9 || !RegExp(r'^\d{9}$').hasMatch(numeroComprobante)) return false;
  //   if (codigoNumerico.length != 8 || !RegExp(r'^\d{8}$').hasMatch(codigoNumerico)) return false;
  //   if (tipoEmision.length != 1 || !RegExp(r'^\d{1}$').hasMatch(tipoEmision)) return false;
  //   if (digitoVerificador.length != 1 || !RegExp(r'^\d{1}$').hasMatch(digitoVerificador)) return false;
  //   return true;
  // }
}
