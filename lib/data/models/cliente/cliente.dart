
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'cliente.g.dart';


@JsonSerializable()
class ClienteDataModel {
  ClienteDataModel({
    required this.uid,
    required this.idEmpresa,
    required this.nombreComercial,
    required this.tipoIdentificacion,
    required this.identificacion,
    required this.nombre,
    required this.apellido,
    required this.direccion,
    required this.correo,
    required this.celular,
    required this.isGringo,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String idEmpresa;
  final String tipoIdentificacion;
  final String identificacion;
  final String nombre;
  final String apellido;
  final String direccion;
  final String correo;
  final String celular;
  final String nombreComercial;
  final bool isGringo;
  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory ClienteDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return ClienteDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory ClienteDataModel.fromJson(Map<String, dynamic> json) =>
      _$ClienteDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ClienteDataModelToJson(this);
}


