import 'package:json_annotation/json_annotation.dart';

part 'producto_factura.g.dart';

@JsonSerializable()
class ProductoFacturaDataModel {
  ProductoFacturaDataModel({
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

  factory ProductoFacturaDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductoFacturaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductoFacturaDataModelToJson(this);
}
