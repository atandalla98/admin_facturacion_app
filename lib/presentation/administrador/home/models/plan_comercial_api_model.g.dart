// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_comercial_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanComercialModel _$PlanComercialModelFromJson(Map<String, dynamic> json) =>
    PlanComercialModel(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      tipoPlanComercial: json['tipoPlanComercial'] as String,
      idCabeceraPlanComercial: (json['idCabeceraPlanComercial'] as num).toInt(),
      idEmpresa: (json['idEmpresa'] as num).toInt(),
      fechaDesde: json['fechaDesde'] as String?,
      fechaHasta: json['fechaHasta'] as String?,
      productos: (json['productos'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, PlanProductoModel.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$PlanComercialModelToJson(PlanComercialModel instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'descripcion': instance.descripcion,
      'tipoPlanComercial': instance.tipoPlanComercial,
      'idCabeceraPlanComercial': instance.idCabeceraPlanComercial,
      'idEmpresa': instance.idEmpresa,
      'fechaDesde': instance.fechaDesde,
      'fechaHasta': instance.fechaHasta,
      'productos': instance.productos.map((k, e) => MapEntry(k, e.toJson())),
    };

PlanProductoModel _$PlanProductoModelFromJson(Map<String, dynamic> json) =>
    PlanProductoModel(
      idProducto: (json['idProducto'] as num).toInt(),
      promocionProducto: (json['promocionProducto'] as List<dynamic>)
          .map(
              (e) => PromocionProductoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PlanProductoModelToJson(PlanProductoModel instance) =>
    <String, dynamic>{
      'idProducto': instance.idProducto,
      'promocionProducto':
          instance.promocionProducto.map((e) => e.toJson()).toList(),
    };

PromocionProductoModel _$PromocionProductoModelFromJson(
        Map<String, dynamic> json) =>
    PromocionProductoModel(
      cantidadBonificacionPromocionProducto:
          (json['cantidadBonificacionPromocionProducto'] as num).toInt(),
      cantidadPromocionProducto: json['cantidadPromocionProducto'] as String,
      costoPromocionProducto: json['costoPromocionProducto'] as String,
      porcentajeDescuentoPromocionProducto:
          json['porcentajeDescuentoPromocionProducto'] as String,
      precioCajaPromocionProducto:
          json['precioCajaPromocionProducto'] as String,
      precioPromocionProducto: json['precioPromocionProducto'] as String,
      precioUnitarioPromocionProducto:
          json['precioUnitarioPromocionProducto'] as String,
      pvfPromocionProducto: json['pvfPromocionProducto'] as String,
      pvpPromocionProducto: json['pvpPromocionProducto'] as String,
      tipoPromocionProducto: json['tipoPromocionProducto'] as String,
      utilidadPromocionProducto: json['utilidadPromocionProducto'] as String,
    );

Map<String, dynamic> _$PromocionProductoModelToJson(
        PromocionProductoModel instance) =>
    <String, dynamic>{
      'cantidadBonificacionPromocionProducto':
          instance.cantidadBonificacionPromocionProducto,
      'cantidadPromocionProducto': instance.cantidadPromocionProducto,
      'costoPromocionProducto': instance.costoPromocionProducto,
      'porcentajeDescuentoPromocionProducto':
          instance.porcentajeDescuentoPromocionProducto,
      'precioCajaPromocionProducto': instance.precioCajaPromocionProducto,
      'precioPromocionProducto': instance.precioPromocionProducto,
      'precioUnitarioPromocionProducto':
          instance.precioUnitarioPromocionProducto,
      'pvfPromocionProducto': instance.pvfPromocionProducto,
      'pvpPromocionProducto': instance.pvpPromocionProducto,
      'tipoPromocionProducto': instance.tipoPromocionProducto,
      'utilidadPromocionProducto': instance.utilidadPromocionProducto,
    };
