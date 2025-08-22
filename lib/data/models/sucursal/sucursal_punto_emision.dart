import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'sucursal_punto_emision.g.dart';

@JsonSerializable()
class SucursalPuntoEmisionDataModel {
  SucursalPuntoEmisionDataModel({
    required this.uid,
    required this.numero,
    required this.secuencial,
    required this.isEnabled,
    required this.timestamp,
    required this.modoApp,
    this.nombrePersonal = '',
    this.codigoAutorizacion = '',
    this.isEnabledModoApp = false,
  });

  final String uid; // Puede ser un ID generado o incremental
  final String numero; // Número incremental del punto de emisión
  final String secuencial;
  final bool isEnabled;
  final String modoApp;
  String? nombrePersonal;
  String? codigoAutorizacion;
  bool? isEnabledModoApp;

  @JsonKey(
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory SucursalPuntoEmisionDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return SucursalPuntoEmisionDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory SucursalPuntoEmisionDataModel.fromJson(Map<String, dynamic> json) =>
      _$SucursalPuntoEmisionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SucursalPuntoEmisionDataModelToJson(this);

  // Método copyWith para crear una nueva instancia modificando solo algunos valores
  SucursalPuntoEmisionDataModel copyWith({
    String? uid,
    String? numero,
    String? secuencial,
    bool? isEnabled,
    DateTime? timestamp,
    String? modoApp,
    String? nombrePersonal,
    String? codigoAutorizacion,
    bool? isEnabledModoApp,
  }) {
    return SucursalPuntoEmisionDataModel(
      uid: uid ?? this.uid,
      modoApp: modoApp ?? this.modoApp,
      numero: numero ?? this.numero,
      secuencial: secuencial ?? this.secuencial,
      nombrePersonal: nombrePersonal ?? this.nombrePersonal,
      codigoAutorizacion: codigoAutorizacion ?? this.codigoAutorizacion,
      isEnabledModoApp: isEnabledModoApp ?? this.isEnabledModoApp,
      isEnabled: isEnabled ?? this.isEnabled,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
