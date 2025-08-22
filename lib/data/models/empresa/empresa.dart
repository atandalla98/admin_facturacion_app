
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'empresa.g.dart';

@JsonSerializable()
class EmpresaDataModel {
  EmpresaDataModel({
    required this.uid,
    required this.userId,
    required this.nombreComercial,
    required this.ruc,
    required this.razonSocial,
    required this.direccion,
    required this.email,
    required this.celular,
    required this.provincia,
    required this.ciudad,
    this.contribuyenteEspecial,
    required this.obligadoLlevarContabilidad,
    this.urlFileFacturaElectronica,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String userId;
  final String nombreComercial;
  final String ruc;
  final String razonSocial;
  final String direccion; 
  final String email;
  final String celular; 
  final String provincia;
  final String ciudad;

  final String? contribuyenteEspecial;
  final String? urlFileFacturaElectronica;
  final bool obligadoLlevarContabilidad;

  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory EmpresaDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return EmpresaDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory EmpresaDataModel.fromJson(Map<String, dynamic> json) =>
      _$EmpresaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$EmpresaDataModelToJson(this);
}


  