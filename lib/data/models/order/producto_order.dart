import 'package:json_annotation/json_annotation.dart';

part 'producto_order.g.dart';

@JsonSerializable()
class ProductoOrderDataModel {
  ProductoOrderDataModel({
    required this.productoId,
    required this.codigo,
    required this.nombre,
    required this.cantidad,
    required this.precioUnitario,
  });

  final String productoId; // UID del producto
  final String codigo;
  final String nombre; // Nombre del producto
  final int cantidad; // Cantidad de producto comprada
  final double precioUnitario; // Precio unitario del producto

  factory ProductoOrderDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductoOrderDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductoOrderDataModelToJson(this);
}
