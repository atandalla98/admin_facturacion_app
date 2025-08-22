
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/utils/convertors.dart';

part 'tipo_emision.g.dart';

@JsonSerializable()
class TipoEmisionSRIDataModel {
  TipoEmisionSRIDataModel({
    required this.uid,
    required this.nombre,
    required this.codigo,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;

  final String nombre;
  final String codigo;
  final bool isEnabled;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory TipoEmisionSRIDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return TipoEmisionSRIDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory TipoEmisionSRIDataModel.fromJson(Map<String, dynamic> json) =>
      _$TipoEmisionSRIDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$TipoEmisionSRIDataModelToJson(this);
}


