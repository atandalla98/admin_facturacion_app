// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'producto_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductoApiModel _$ProductoApiModelFromJson(Map<String, dynamic> json) =>
    ProductoApiModel(
      uid: json['uid'] as String,
      idProducto: json['idProducto'] as String,
      codigoFranquicia: json['codigoFranquicia'] as String,
      nombre: json['nombre'] as String,
      observacion: json['observacion'] as String,
      preciosAgencias: (json['preciosAgencias'] as List<dynamic>)
          .map((e) => ProductPriceAgency.fromJson(e as Map<String, dynamic>))
          .toList(),
      stockAgencias: (json['stockAgencias'] as List<dynamic>)
          .map((e) => ProductStockAgency.fromJson(e as Map<String, dynamic>))
          .toList(),
      impuestos: (json['impuestos'] as List<dynamic>)
          .map((e) => ProductTax.fromJson(e as Map<String, dynamic>))
          .toList(),
      tipoProducto: json['tipoProducto'] as String,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp),
      cantidadDivisible: json['cantidadDivisible'] as String,
    );

Map<String, dynamic> _$ProductoApiModelToJson(ProductoApiModel instance) =>
    <String, dynamic>{
      'idProducto': instance.idProducto,
      'codigoFranquicia': instance.codigoFranquicia,
      'nombre': instance.nombre,
      'observacion': instance.observacion,
      'cantidadDivisible': instance.cantidadDivisible,
      'preciosAgencias':
          instance.preciosAgencias.map((e) => e.toJson()).toList(),
      'stockAgencias': instance.stockAgencias.map((e) => e.toJson()).toList(),
      'impuestos': instance.impuestos.map((e) => e.toJson()).toList(),
      'tipoProducto': instance.tipoProducto,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };

ProductPriceAgency _$ProductPriceAgencyFromJson(Map<String, dynamic> json) =>
    ProductPriceAgency(
      idPrecio: json['idPrecio'] as String,
      idProducto: json['idProducto'] as String,
      idAgencia: json['idAgencia'] as String,
      costoUnitario: json['costoUnitario'] as String,
      precio: json['precio'] as String,
      pvp: json['pvp'] as String,
      precioFarma: json['precioFarma'] as String,
      costoCaja: json['costoCaja'] as String,
      utilidad: json['utilidad'] as String,
    );

Map<String, dynamic> _$ProductPriceAgencyToJson(ProductPriceAgency instance) =>
    <String, dynamic>{
      'idPrecio': instance.idPrecio,
      'idProducto': instance.idProducto,
      'idAgencia': instance.idAgencia,
      'costoUnitario': instance.costoUnitario,
      'precio': instance.precio,
      'pvp': instance.pvp,
      'precioFarma': instance.precioFarma,
      'costoCaja': instance.costoCaja,
      'utilidad': instance.utilidad,
    };

ProductStockAgency _$ProductStockAgencyFromJson(Map<String, dynamic> json) =>
    ProductStockAgency(
      idStock: json['idStock'] as String,
      idProducto: json['idProducto'] as String,
      idAgencia: json['idAgencia'] as String,
      stockDisponible: json['stockDisponible'] as String,
    );

Map<String, dynamic> _$ProductStockAgencyToJson(ProductStockAgency instance) =>
    <String, dynamic>{
      'idStock': instance.idStock,
      'idProducto': instance.idProducto,
      'idAgencia': instance.idAgencia,
      'stockDisponible': instance.stockDisponible,
    };

ProductTax _$ProductTaxFromJson(Map<String, dynamic> json) => ProductTax(
      idImpuestoProducto: json['idImpuestoProducto'] as String,
      idImpuesto: json['idImpuesto'] as String,
      aplicaCompra: json['aplicaCompra'] as String,
      aplicaVenta: json['aplicaVenta'] as String,
      nombreImpuesto: json['nombreImpuesto'] as String,
      valorImpuesto: json['valorImpuesto'] as String,
      sriCodigo: json['sriCodigo'] as String,
    );

Map<String, dynamic> _$ProductTaxToJson(ProductTax instance) =>
    <String, dynamic>{
      'idImpuestoProducto': instance.idImpuestoProducto,
      'idImpuesto': instance.idImpuesto,
      'aplicaCompra': instance.aplicaCompra,
      'aplicaVenta': instance.aplicaVenta,
      'nombreImpuesto': instance.nombreImpuesto,
      'valorImpuesto': instance.valorImpuesto,
      'sriCodigo': instance.sriCodigo,
    };
