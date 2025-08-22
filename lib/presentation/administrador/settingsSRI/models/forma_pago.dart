
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/utils/convertors.dart';

part 'forma_pago.g.dart';

@JsonSerializable()
class FormaPagoSRIDataModel {
  FormaPagoSRIDataModel({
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

  factory FormaPagoSRIDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return FormaPagoSRIDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory FormaPagoSRIDataModel.fromJson(Map<String, dynamic> json) =>
      _$FormaPagoSRIDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$FormaPagoSRIDataModelToJson(this);
}


