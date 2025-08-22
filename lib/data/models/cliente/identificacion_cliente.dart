
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'identificacion_cliente.g.dart';

@JsonSerializable()
class IdentificacionClienteDataModel {
  IdentificacionClienteDataModel({
    required this.uid,
    required this.identificacion,
    required this.codigo,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;

  final String identificacion;
  final String codigo;
  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory IdentificacionClienteDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return IdentificacionClienteDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory IdentificacionClienteDataModel.fromJson(Map<String, dynamic> json) =>
      _$IdentificacionClienteDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdentificacionClienteDataModelToJson(this);
}


