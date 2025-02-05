// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_comercial_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanComercialModel _$PlanComercialModelFromJson(Map<String, dynamic> json) =>
    PlanComercialModel(
      uid: json['uid'] as String,
      cabecerasPlanesComerciales:
          (json['cabecerasPlanesComerciales'] as List<dynamic>)
              .map((e) => CabecerasPlanesComercialesModel.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      detallesPlanesComerciales:
          (json['detallesPlanesComerciales'] as List<dynamic>)
              .map((e) => DetallesPlanesComercialesModel.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp),
    );

Map<String, dynamic> _$PlanComercialModelToJson(PlanComercialModel instance) =>
    <String, dynamic>{
      'cabecerasPlanesComerciales':
          instance.cabecerasPlanesComerciales.map((e) => e.toJson()).toList(),
      'detallesPlanesComerciales':
          instance.detallesPlanesComerciales.map((e) => e.toJson()).toList(),
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };

CabecerasPlanesComercialesModel _$CabecerasPlanesComercialesModelFromJson(
        Map<String, dynamic> json) =>
    CabecerasPlanesComercialesModel(
      idCabeceraPlanComercial:
          (json['id_cabecera_plan_comercial'] as num).toInt(),
      idEmpresa: (json['id_empresa'] as num).toInt(),
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      tipo: json['tipo'] as String,
      fechaInicio: json['fecha_inicio'] as String?,
      fechaFin: json['fecha_fin'] as String?,
      estado: json['estado'] as String,
      fechaCreacion: json['fecha_creacion'] as String,
      usuarioCreacion: (json['usuario_creacion'] as num).toInt(),
      fechaModificacion: json['fecha_modificacion'] as String?,
      usuarioModificacion: (json['usuario_modificacion'] as num?)?.toInt(),
      tipoPlan: json['tipo_plan'] as String,
    );

Map<String, dynamic> _$CabecerasPlanesComercialesModelToJson(
        CabecerasPlanesComercialesModel instance) =>
    <String, dynamic>{
      'id_cabecera_plan_comercial': instance.idCabeceraPlanComercial,
      'id_empresa': instance.idEmpresa,
      'nombre': instance.nombre,
      'descripcion': instance.descripcion,
      'tipo': instance.tipo,
      'fecha_inicio': instance.fechaInicio,
      'fecha_fin': instance.fechaFin,
      'estado': instance.estado,
      'fecha_creacion': instance.fechaCreacion,
      'usuario_creacion': instance.usuarioCreacion,
      'fecha_modificacion': instance.fechaModificacion,
      'usuario_modificacion': instance.usuarioModificacion,
      'tipo_plan': instance.tipoPlan,
    };

DetallesPlanesComercialesModel _$DetallesPlanesComercialesModelFromJson(
        Map<String, dynamic> json) =>
    DetallesPlanesComercialesModel(
      idDetallePlanComercial:
          (json['id_detalle_plan_comercial'] as num).toInt(),
      idCabeceraPlanComercial:
          (json['id_cabecera_plan_comercial'] as num).toInt(),
      idProducto: (json['id_producto'] as num).toInt(),
      idTipoPlanComercial: json['id_tipo_plan_comercial'] as String,
      tipoPlanComercial: json['tipo_plan_comercial'] as String,
      promocionProducto: (json['promocion_producto'] as List<dynamic>)
          .map(
              (e) => PromocionProductoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      orden: (json['orden'] as num).toInt(),
      estado: json['estado'] as String,
      idReplicaPlanProductoAgencia:
          json['id_replica_plan_producto_agencia'] as String,
      idAgencia: (json['id_agencia'] as num).toInt(),
      replica: json['replica'] as String,
    );

Map<String, dynamic> _$DetallesPlanesComercialesModelToJson(
        DetallesPlanesComercialesModel instance) =>
    <String, dynamic>{
      'id_detalle_plan_comercial': instance.idDetallePlanComercial,
      'id_cabecera_plan_comercial': instance.idCabeceraPlanComercial,
      'id_producto': instance.idProducto,
      'id_tipo_plan_comercial': instance.idTipoPlanComercial,
      'tipo_plan_comercial': instance.tipoPlanComercial,
      'promocion_producto':
          instance.promocionProducto.map((e) => e.toJson()).toList(),
      'orden': instance.orden,
      'estado': instance.estado,
      'id_replica_plan_producto_agencia': instance.idReplicaPlanProductoAgencia,
      'id_agencia': instance.idAgencia,
      'replica': instance.replica,
    };

PromocionProductoModel _$PromocionProductoModelFromJson(
        Map<String, dynamic> json) =>
    PromocionProductoModel(
      costoPromocionProducto: json['costoPromocionProducto'],
      pvfPromocionProducto: json['pvfPromocionProducto'],
      pvpPromocionProducto: json['pvpPromocionProducto'],
      precioPromocionProducto: json['precioPromocionProducto'],
      cantidadPromocionProducto: json['cantidadPromocionProducto'],
      tipoPromocionProducto: json['tipoPromocionProducto'] as String,
      cantidadBonificacionPromocionProducto:
          (json['cantidadBonificacionPromocionProducto'] as num).toInt(),
      porcentajeDescuentoPromocionProducto:
          json['porcentajeDescuentoPromocionProducto'],
      utilidadPromocionProducto: json['utilidadPromocionProducto'] as String,
      precioUnitarioPromocionProducto: json['precioUnitarioPromocionProducto'],
      precioCajaPromocionProducto: json['precioCajaPromocionProducto'],
    );

Map<String, dynamic> _$PromocionProductoModelToJson(
        PromocionProductoModel instance) =>
    <String, dynamic>{
      'costoPromocionProducto': instance.costoPromocionProducto,
      'pvfPromocionProducto': instance.pvfPromocionProducto,
      'pvpPromocionProducto': instance.pvpPromocionProducto,
      'precioPromocionProducto': instance.precioPromocionProducto,
      'cantidadPromocionProducto': instance.cantidadPromocionProducto,
      'tipoPromocionProducto': instance.tipoPromocionProducto,
      'cantidadBonificacionPromocionProducto':
          instance.cantidadBonificacionPromocionProducto,
      'porcentajeDescuentoPromocionProducto':
          instance.porcentajeDescuentoPromocionProducto,
      'utilidadPromocionProducto': instance.utilidadPromocionProducto,
      'precioUnitarioPromocionProducto':
          instance.precioUnitarioPromocionProducto,
      'precioCajaPromocionProducto': instance.precioCajaPromocionProducto,
    };
