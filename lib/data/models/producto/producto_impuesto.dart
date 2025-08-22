import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';


part 'producto_impuesto.g.dart';

@JsonSerializable()
class ProductoImpuestoDataModel {
  ProductoImpuestoDataModel({
    required this.uid,
    required this.nombre,
    required this.valor,
    required this.sriImpuestoId,  // ID que referencia a la colección SRIImpuesto
    required this.sriCodigo,
    required this.tipo,
    required this.isEnabled
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String nombre;  // Nombre del impuesto, e.g., "IVA 15"
  final String valor;  // Valor del impuesto en porcentaje o valor fijo
  final String sriImpuestoId;  // Referencia al ID del tipo de SRIImpuesto
  final String sriCodigo;  // Código del impuesto en el sistema SRI
  final String tipo;  // Tipo de impuesto: "Porcentaje" o "Valor"
  final bool isEnabled;    

  factory ProductoImpuestoDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return ProductoImpuestoDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory ProductoImpuestoDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductoImpuestoDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductoImpuestoDataModelToJson(this);
}