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
      fechaInicio: json['fechaInicio'] as String?,
      fechaFin: json['fechaFin'] as String?,
      estadoPlanComercial: json['estadoPlanComercial'] as String,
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
      'fechaInicio': instance.fechaInicio,
      'fechaFin': instance.fechaFin,
      'estadoPlanComercial': instance.estadoPlanComercial,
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
      cantidadBonificacionPromocionProducto: PromocionProductoModel._toString(
          json['cantidadBonificacionPromocionProducto']),
      cantidadPromocionProducto:
          PromocionProductoModel._toString(json['cantidadPromocionProducto']),
      costoPromocionProducto:
          PromocionProductoModel._toString(json['costoPromocionProducto']),
      porcentajeDescuentoPromocionProducto: PromocionProductoModel._toString(
          json['porcentajeDescuentoPromocionProducto']),
      precioCajaPromocionProducto:
          PromocionProductoModel._toString(json['precioCajaPromocionProducto']),
      precioPromocionProducto:
          PromocionProductoModel._toString(json['precioPromocionProducto']),
      precioUnitarioPromocionProducto: PromocionProductoModel._toString(
          json['precioUnitarioPromocionProducto']),
      pvfPromocionProducto:
          PromocionProductoModel._toString(json['pvfPromocionProducto']),
      pvpPromocionProducto:
          PromocionProductoModel._toString(json['pvpPromocionProducto']),
      tipoPromocionProducto:
          PromocionProductoModel._toString(json['tipoPromocionProducto']),
      utilidadPromocionProducto:
          PromocionProductoModel._toString(json['utilidadPromocionProducto']),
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
