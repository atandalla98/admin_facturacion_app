
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';
import 'sucursal_punto_emision.dart';

part 'sucursal.g.dart';

@JsonSerializable()
class SucursalDataModel {
  SucursalDataModel({
    required this.uid,
    required this.idEmpresa,
    required this.nombre,
    required this.celular,
    required this.puntosEmision,
    required this.establecimiento,
    required this.direccion,
    required this.provincia,
    required this.ciudad,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String idEmpresa;
  final String nombre;
  final String establecimiento;
  final String direccion; 
  final String provincia;
  final String ciudad;
  final String celular;
  final List<SucursalPuntoEmisionDataModel> puntosEmision; 

  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory SucursalDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return SucursalDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory SucursalDataModel.fromJson(Map<String, dynamic> json) =>
      _$SucursalDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SucursalDataModelToJson(this);

  SucursalDataModel copyWith({
  String? uid,
  String? idEmpresa,
  String? nombre,
  String? establecimiento,
  String? direccion,
  String? provincia,
  String? ciudad,
  String? celular,
  List<SucursalPuntoEmisionDataModel>? puntosEmision,
  bool? isEnabled,
  DateTime? timestamp,
}) {
  return SucursalDataModel(
    uid: uid ?? this.uid,
    idEmpresa: idEmpresa ?? this.idEmpresa,
    nombre: nombre ?? this.nombre,
    establecimiento: establecimiento ?? this.establecimiento,
    direccion: direccion ?? this.direccion,
    provincia: provincia ?? this.provincia,
    ciudad: ciudad ?? this.ciudad,
    celular: celular ?? this.celular,
    puntosEmision: puntosEmision ?? this.puntosEmision,
    isEnabled: isEnabled ?? this.isEnabled,
    timestamp: timestamp ?? this.timestamp,
  );
}

}


  