import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sri_impuesto.g.dart';

@JsonSerializable()
class SRIImpuestoDataModel {
  SRIImpuestoDataModel({
    required this.uid,
    required this.nombre,  // e.g., "IVA", "ICE", "IRBPNR"
    required this.codigo,
    required this.isEnabled,  // Información adicional sobre el tipo de impuesto
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String nombre;
  final String codigo;
 final bool isEnabled;

  factory SRIImpuestoDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return SRIImpuestoDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory SRIImpuestoDataModel.fromJson(Map<String, dynamic> json) =>
      _$SRIImpuestoDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SRIImpuestoDataModelToJson(this);
}
