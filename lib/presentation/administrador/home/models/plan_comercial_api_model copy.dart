// import 'package:admin_facturacion_app/data/utils/convertors.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:json_annotation/json_annotation.dart';

// part 'plan_comercial_api_model.g.dart';

// @JsonSerializable(explicitToJson: true)
// class PlanComercialModel {
//   @JsonKey(includeToJson: false)
//   final String uid;

//   @JsonKey(name: "cabecerasPlanesComerciales")
//   final List<CabecerasPlanesComercialesModel> cabecerasPlanesComerciales;

//   @JsonKey(name: "detallesPlanesComerciales")
//   final List<DetallesPlanesComercialesModel> detallesPlanesComerciales;

//   @JsonKey(
//     fromJson: TimestampConverter.fromJson,
//     toJson: TimestampConverter.toJson,
//   )
//   final DateTime timestamp;

//   PlanComercialModel({
//     required this.uid,
//     required this.cabecerasPlanesComerciales,
//     required this.detallesPlanesComerciales,
//     required this.timestamp,
//   });

// factory PlanComercialModel.fromFirestore(
//   DocumentSnapshot<Map<String, dynamic>> snapshot,
//   _,
// ) {
//   final data = snapshot.data()!;

//   return PlanComercialModel(
//     uid: snapshot.id,
//     cabecerasPlanesComerciales: (data['cabecerasPlanesComerciales'] as List<dynamic>)
//         .map((e) => CabecerasPlanesComercialesModel.fromJson(_convertTypes(e)))
//         .toList(),
//     detallesPlanesComerciales: (data['detallesPlanesComerciales'] as List<dynamic>)
//         .map((e) => DetallesPlanesComercialesModel.fromJson(_convertTypes(e)))
//         .toList(),
//     timestamp: TimestampConverter.fromJson(data['timestamp']),
//   );
// }

// /// Función para convertir Strings en enteros o dobles correctamente


//   factory PlanComercialModel.fromJson(Map<String, dynamic> json) =>
//       _$PlanComercialModelFromJson(json);

//   Map<String, dynamic> toJson() => _$PlanComercialModelToJson(this);

//   PlanComercialModel copyWith({
//     String? uid,
//     List<CabecerasPlanesComercialesModel>? cabecerasPlanesComerciales,
//     List<DetallesPlanesComercialesModel>? detallesPlanesComerciales,
//     DateTime? timestamp,
//   }) {
//     return PlanComercialModel(
//       uid: uid ?? this.uid,
//       cabecerasPlanesComerciales: cabecerasPlanesComerciales ?? this.cabecerasPlanesComerciales,
//       detallesPlanesComerciales: detallesPlanesComerciales ?? this.detallesPlanesComerciales,
//       timestamp: timestamp ?? this.timestamp,
//     );
//   }
// }


// Map<String, dynamic> _convertTypes(Map<String, dynamic> json) {
//   return json.map((key, value) {
//     if (value is String) {
//       // Intenta convertir a número si es posible
//       final intValue = int.tryParse(value);
//       final doubleValue = double.tryParse(value);
//       if (intValue != null) return MapEntry(key, intValue);
//       if (doubleValue != null) return MapEntry(key, doubleValue);
//     }
//     return MapEntry(key, value);
//   });
// }

// @JsonSerializable(explicitToJson: true)
// class CabecerasPlanesComercialesModel {
//   @JsonKey(name: "id_cabecera_plan_comercial")
//   final int idCabeceraPlanComercial;

//   @JsonKey(name: "id_empresa")
//   final int idEmpresa;

//   final String nombre;
//   final String descripcion;
//   final String tipo;

//   @JsonKey(name: "fecha_inicio")
//   final String? fechaInicio;

//   @JsonKey(name: "fecha_fin")
//   final String? fechaFin;

//   final String estado;

//   @JsonKey(name: "fecha_creacion")
//   final String fechaCreacion;

//   @JsonKey(name: "usuario_creacion")
//   final int usuarioCreacion;

//   @JsonKey(name: "fecha_modificacion")
//   final String? fechaModificacion;

//   @JsonKey(name: "usuario_modificacion")
//   final int? usuarioModificacion;

//   @JsonKey(name: "tipo_plan")
//   final String tipoPlan;

//   CabecerasPlanesComercialesModel({
//     required this.idCabeceraPlanComercial,
//     required this.idEmpresa,
//     required this.nombre,
//     required this.descripcion,
//     required this.tipo,
//     this.fechaInicio,
//     this.fechaFin,
//     required this.estado,
//     required this.fechaCreacion,
//     required this.usuarioCreacion,
//     this.fechaModificacion,
//     this.usuarioModificacion,
//     required this.tipoPlan,
//   });

//   factory CabecerasPlanesComercialesModel.fromJson(Map<String, dynamic> json) =>
//       _$CabecerasPlanesComercialesModelFromJson(json);

//   Map<String, dynamic> toJson() => _$CabecerasPlanesComercialesModelToJson(this);
// }


// @JsonSerializable(explicitToJson: true)
// class DetallesPlanesComercialesModel {
//   @JsonKey(name: "id_detalle_plan_comercial")
//   final int idDetallePlanComercial;

//   @JsonKey(name: "id_cabecera_plan_comercial")
//   final int idCabeceraPlanComercial;

//   @JsonKey(name: "id_producto")
//   final int idProducto;

//   @JsonKey(name: "id_tipo_plan_comercial")
//   final String idTipoPlanComercial;

//   @JsonKey(name: "tipo_plan_comercial")
//   final String tipoPlanComercial;

//   @JsonKey(name: "promocion_producto")
//   final List<PromocionProductoModel> promocionProducto;

//   final int orden;
//   final String estado;

//   @JsonKey(name: "id_replica_plan_producto_agencia")
//   final String idReplicaPlanProductoAgencia;

//   @JsonKey(name: "id_agencia")
//   final int idAgencia;

//   final String replica;

//   DetallesPlanesComercialesModel({
//     required this.idDetallePlanComercial,
//     required this.idCabeceraPlanComercial,
//     required this.idProducto,
//     required this.idTipoPlanComercial,
//     required this.tipoPlanComercial,
//     required this.promocionProducto,
//     required this.orden,
//     required this.estado,
//     required this.idReplicaPlanProductoAgencia,
//     required this.idAgencia,
//     required this.replica,
//   });

//   factory DetallesPlanesComercialesModel.fromJson(Map<String, dynamic> json) =>
//       _$DetallesPlanesComercialesModelFromJson(json);

//   Map<String, dynamic> toJson() => _$DetallesPlanesComercialesModelToJson(this);
// }



// @JsonSerializable()
// class PromocionProductoModel {
//   @JsonKey(name: "costoPromocionProducto")
//   final dynamic? costoPromocionProducto;

//   @JsonKey(name: "pvfPromocionProducto")
//   final dynamic? pvfPromocionProducto;

//   @JsonKey(name: "pvpPromocionProducto")
//   final dynamic? pvpPromocionProducto;

//   @JsonKey(name: "precioPromocionProducto")
//   final dynamic precioPromocionProducto;

//   @JsonKey(name: "cantidadPromocionProducto")
//   final dynamic? cantidadPromocionProducto;

//   @JsonKey(name: "tipoPromocionProducto")
//   final String tipoPromocionProducto;

//   @JsonKey(name: "cantidadBonificacionPromocionProducto")
//   final dynamic cantidadBonificacionPromocionProducto;

//   @JsonKey(name: "porcentajeDescuentoPromocionProducto")
//   final dynamic? porcentajeDescuentoPromocionProducto;

//   @JsonKey(name: "utilidadPromocionProducto")
//   final String utilidadPromocionProducto;

//   @JsonKey(name: "precioUnitarioPromocionProducto")
//   final dynamic? precioUnitarioPromocionProducto;

//   @JsonKey(name: "precioCajaPromocionProducto")
//   final dynamic? precioCajaPromocionProducto;

//   PromocionProductoModel({
//     this.costoPromocionProducto,
//     this.pvfPromocionProducto,
//     this.pvpPromocionProducto,
//     required this.precioPromocionProducto,
//     this.cantidadPromocionProducto,
//     required this.tipoPromocionProducto,
//     required this.cantidadBonificacionPromocionProducto,
//     this.porcentajeDescuentoPromocionProducto,
//     required this.utilidadPromocionProducto,
//     this.precioUnitarioPromocionProducto,
//     this.precioCajaPromocionProducto,
//   });

//   factory PromocionProductoModel.fromJson(Map<String, dynamic> json) =>
//       _$PromocionProductoModelFromJson(json);

//   Map<String, dynamic> toJson() => _$PromocionProductoModelToJson(this);
// }
