
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../utils/convertors.dart';

part 'producto.g.dart';

@JsonSerializable()
class ProductoDataModel {
  ProductoDataModel({
    required this.uid,
    required this.idEmpresa,
    required this.codigo,
    required this.nombre,
    required this.precio,
    required this.impuestosIds,
    required this.stock,
    required this.tipoProducto,
    required this.imagen,
    required this.isEnabled,
    required this.timestamp,
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String idEmpresa;
  final String codigo;
  final String nombre;
  final String precio;
  final String stock;
  final List<String> impuestosIds;
  final String? imagen;
  final bool isEnabled;

  final String tipoProducto;

  @JsonKey( 
    fromJson: TimestampConverter.fromJson,
    toJson: TimestampConverter.toJson,
  )
  final DateTime timestamp;

  factory ProductoDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return ProductoDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory ProductoDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductoDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductoDataModelToJson(this);
}

