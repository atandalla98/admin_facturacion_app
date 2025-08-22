// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoDataModel _$ProductoDataModelFromJson(Map<String, dynamic> json) =>
    ProductoDataModel(
      uid: json['uid'] as String,
      idEmpresa: json['idEmpresa'] as String,
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      precio: json['precio'] as String,
      impuestosIds: (json['impuestosIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      stock: json['stock'] as String,
      tipoProducto: json['tipoProducto'] as String,
      imagen: json['imagen'] as String?,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$ProductoDataModelToJson(ProductoDataModel instance) =>
    <String, dynamic>{
      'idEmpresa': instance.idEmpresa,
      'codigo': instance.codigo,
      'nombre': instance.nombre,
      'precio': instance.precio,
      'stock': instance.stock,
      'impuestosIds': instance.impuestosIds,
      'imagen': instance.imagen,
      'isEnabled': instance.isEnabled,
      'tipoProducto': instance.tipoProducto,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
