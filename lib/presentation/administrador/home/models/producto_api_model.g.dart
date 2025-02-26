// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoApiModel _$ProductoApiModelFromJson(Map<String, dynamic> json) =>
    ProductoApiModel(
      uid: json['uid'] as String?,
      idProducto: (json['idProducto'] as num).toInt(),
      codigoFranquicia: json['codigoFranquicia'] as String,
      nombre: json['nombre'] as String,
      observacion: json['observacion'] as String,
      preciosAgencias: ProductPriceAgency.fromJson(
          json['preciosAgencias'] as Map<String, dynamic>),
      stockAgencias: ProductStockAgency.fromJson(
          json['stockAgencias'] as Map<String, dynamic>),
      impuestos: ProductTax.fromJson(json['impuestos'] as Map<String, dynamic>),
      tipoProducto: json['tipoProducto'] as String,
      cantidadDivisible: (json['cantidadDivisible'] as num).toInt(),
      estadoProducto: json['estadoProducto'] as String,
    );

Map<String, dynamic> _$ProductoApiModelToJson(ProductoApiModel instance) =>
    <String, dynamic>{
      'idProducto': instance.idProducto,
      'codigoFranquicia': instance.codigoFranquicia,
      'nombre': instance.nombre,
      'observacion': instance.observacion,
      'cantidadDivisible': instance.cantidadDivisible,
      'preciosAgencias': instance.preciosAgencias.toJson(),
      'stockAgencias': instance.stockAgencias.toJson(),
      'impuestos': instance.impuestos.toJson(),
      'tipoProducto': instance.tipoProducto,
      'estadoProducto': instance.estadoProducto,
    };

ProductPriceAgency _$ProductPriceAgencyFromJson(Map<String, dynamic> json) =>
    ProductPriceAgency(
      idAgencia: (json['idAgencia'] as num).toInt(),
      idProducto: (json['idProducto'] as num).toInt(),
      precio: json['precio'] as String,
      pvp: json['pvp'] as String,
    );

Map<String, dynamic> _$ProductPriceAgencyToJson(ProductPriceAgency instance) =>
    <String, dynamic>{
      'idAgencia': instance.idAgencia,
      'idProducto': instance.idProducto,
      'precio': instance.precio,
      'pvp': instance.pvp,
    };

ProductStockAgency _$ProductStockAgencyFromJson(Map<String, dynamic> json) =>
    ProductStockAgency(
      idProducto: (json['idProducto'] as num).toInt(),
      idAgencia: (json['idAgencia'] as num).toInt(),
      stockDisponible: (json['stockDisponible'] as num).toInt(),
    );

Map<String, dynamic> _$ProductStockAgencyToJson(ProductStockAgency instance) =>
    <String, dynamic>{
      'idAgencia': instance.idAgencia,
      'idProducto': instance.idProducto,
      'stockDisponible': instance.stockDisponible,
    };

ProductTax _$ProductTaxFromJson(Map<String, dynamic> json) => ProductTax(
      idImpuesto: (json['idImpuesto'] as num).toInt(),
      aplicaCompra: json['aplicaCompra'] as String,
      aplicaVenta: json['aplicaVenta'] as String,
      nombreImpuesto: json['nombreImpuesto'] as String,
      valorImpuesto: json['valorImpuesto'] as String,
      sriCodigo: json['sriCodigo'] as String,
    );

Map<String, dynamic> _$ProductTaxToJson(ProductTax instance) =>
    <String, dynamic>{
      'idImpuesto': instance.idImpuesto,
      'aplicaCompra': instance.aplicaCompra,
      'aplicaVenta': instance.aplicaVenta,
      'nombreImpuesto': instance.nombreImpuesto,
      'sriCodigo': instance.sriCodigo,
      'valorImpuesto': instance.valorImpuesto,
    };
