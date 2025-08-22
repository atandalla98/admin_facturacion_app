import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'user_rol.g.dart';

@JsonSerializable()
class RolDataModel {
  RolDataModel(
      {required this.uid,
      required this.nombreRol,
      required this.isEnabled,
      required this.timestamp});

  @JsonKey(includeToJson: false)
  final String uid;
  final String nombreRol;
  final bool isEnabled;

  @JsonKey(
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory RolDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return RolDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory RolDataModel.fromJson(Map<String, dynamic> json) =>
      _$RolDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RolDataModelToJson(this);
}
