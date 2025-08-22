
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/utils/convertors.dart';

part 'tipo_ambiente.g.dart';

@JsonSerializable()
class TipoAmbienteSRIDataModel {
  TipoAmbienteSRIDataModel({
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

  factory TipoAmbienteSRIDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return TipoAmbienteSRIDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory TipoAmbienteSRIDataModel.fromJson(Map<String, dynamic> json) =>
      _$TipoAmbienteSRIDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$TipoAmbienteSRIDataModelToJson(this);
}


