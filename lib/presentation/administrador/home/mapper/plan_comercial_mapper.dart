// import '../models/plan_comercial_api_model.dart';
// import '../models/plan_comercial_api_response.dart';

// PlanComercialModel mapApiResponseToPlanComercial(PlanesComercialesApiResponse response) {
//   return PlanComercialModel(
//     uid: "", // Se generará automáticamente en Firestore
//     cabecerasPlanesComerciales: response.data.cabecerasPlanesComerciales.map(
//       (cabecera) => CabecerasPlanesComercialesModel(
//         idCabeceraPlanComercial: cabecera.idCabeceraPlanComercial,
//         idEmpresa: cabecera.idEmpresa,
//         nombre: cabecera.nombre,
//         descripcion: cabecera.descripcion,
//         tipo: cabecera.tipo.toString(),
//         fechaInicio: cabecera.fechaInicio,
//         fechaFin: cabecera.fechaFin,
//         estado: cabecera.estado.toString(),
//         fechaCreacion: cabecera.fechaCreacion,
//         usuarioCreacion: cabecera.usuarioCreacion,
//         fechaModificacion: cabecera.fechaModificacion,
//         usuarioModificacion: cabecera.usuarioModificacion,
//         tipoPlan: cabecera.tipoPlan.toString(),
//       ),
//     ).toList(),
//     detallesPlanesComerciales: response.data.detallesPlanesComerciales.map(
//       (detalle) => DetallesPlanesComercialesModel(
//         idDetallePlanComercial: detalle.idDetallePlanComercial,
//         idCabeceraPlanComercial: detalle.idCabeceraPlanComercial,
//         idProducto: detalle.idProducto,
//         idTipoPlanComercial: detalle.idTipoPlanComercial,
//         tipoPlanComercial: detalle.tipoPlanComercial,
//         promocionProducto: detalle.promocionProducto.map(
//           (promo) => PromocionProductoModel(
//             costoPromocionProducto: promo.costoPromocionProducto,
//             pvfPromocionProducto: promo.pvfPromocionProducto,
//             pvpPromocionProducto: promo.pvpPromocionProducto,
//             precioPromocionProducto: promo.precioPromocionProducto,
//             cantidadPromocionProducto: promo.cantidadPromocionProducto,
//             tipoPromocionProducto: promo.tipoPromocionProducto,
//             cantidadBonificacionPromocionProducto: promo.cantidadBonificacionPromocionProducto,
//             porcentajeDescuentoPromocionProducto: promo.porcentajeDescuentoPromocionProducto,
//             utilidadPromocionProducto: promo.utilidadPromocionProducto,
//             precioUnitarioPromocionProducto: promo.precioUnitarioPromocionProducto,
//             precioCajaPromocionProducto: promo.precioCajaPromocionProducto,
//           ),
//         ).toList(),
//         orden: detalle.orden,
//         estado: detalle.estado.toString(),
//         idReplicaPlanProductoAgencia: detalle.idReplicaPlanProductoAgencia,
//         idAgencia: detalle.idAgencia,
//         replica: detalle.replica,
//       ),
//     ).toList(),
//     timestamp: DateTime.now(),
//   );
// }
