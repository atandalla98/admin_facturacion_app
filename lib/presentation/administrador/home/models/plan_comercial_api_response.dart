// To parse this JSON data, do
//
//     final planesComercialesApiResponse = planesComercialesApiResponseFromJson(jsonString);

import 'dart:convert';

PlanesComercialesApiResponse planesComercialesApiResponseFromJson(String str) => PlanesComercialesApiResponse.fromJson(json.decode(str));

String planesComercialesApiResponseToJson(PlanesComercialesApiResponse data) => json.encode(data.toJson());

class PlanesComercialesApiResponse {
    Data data;
    String status;
    String message;

    PlanesComercialesApiResponse({
        required this.data,
        required this.status,
        required this.message,
    });

    PlanesComercialesApiResponse copyWith({
        Data? data,
        String? status,
        String? message,
    }) => 
        PlanesComercialesApiResponse(
            data: data ?? this.data,
            status: status ?? this.status,
            message: message ?? this.message,
        );

    factory PlanesComercialesApiResponse.fromJson(Map<String, dynamic> json) => PlanesComercialesApiResponse(
        data: Data.fromJson(json["data"]),
        status: json["status"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "data": data.toJson(),
        "status": status,
        "message": message,
    };
}

class Data {
    List<CabecerasPlanesComerciale> cabecerasPlanesComerciales;
    List<DetallesPlanesComerciale> detallesPlanesComerciales;
    int totalRegistro;
    int paginaActual;
    int ultimaPagina;

    Data({
        required this.cabecerasPlanesComerciales,
        required this.detallesPlanesComerciales,
        required this.totalRegistro,
        required this.paginaActual,
        required this.ultimaPagina,
    });

    Data copyWith({
        List<CabecerasPlanesComerciale>? cabecerasPlanesComerciales,
        List<DetallesPlanesComerciale>? detallesPlanesComerciales,
        int? totalRegistro,
        int? paginaActual,
        int? ultimaPagina,
    }) => 
        Data(
            cabecerasPlanesComerciales: cabecerasPlanesComerciales ?? this.cabecerasPlanesComerciales,
            detallesPlanesComerciales: detallesPlanesComerciales ?? this.detallesPlanesComerciales,
            totalRegistro: totalRegistro ?? this.totalRegistro,
            paginaActual: paginaActual ?? this.paginaActual,
            ultimaPagina: ultimaPagina ?? this.ultimaPagina,
        );

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        cabecerasPlanesComerciales: List<CabecerasPlanesComerciale>.from(json["cabecerasPlanesComerciales"].map((x) => CabecerasPlanesComerciale.fromJson(x))),
        detallesPlanesComerciales: List<DetallesPlanesComerciale>.from(json["detallesPlanesComerciales"].map((x) => DetallesPlanesComerciale.fromJson(x))),
        totalRegistro: json["total_registro"],
        paginaActual: json["pagina_actual"],
        ultimaPagina: json["ultima_pagina"],
    );

    Map<String, dynamic> toJson() => {
        "cabecerasPlanesComerciales": List<dynamic>.from(cabecerasPlanesComerciales.map((x) => x.toJson())),
        "detallesPlanesComerciales": List<dynamic>.from(detallesPlanesComerciales.map((x) => x.toJson())),
        "total_registro": totalRegistro,
        "pagina_actual": paginaActual,
        "ultima_pagina": ultimaPagina,
    };
}

class CabecerasPlanesComerciale {
    int idCabeceraPlanComercial;
    int idEmpresa;
    String nombre;
    String descripcion;
    Tipo tipo;
    String? fechaInicio;
    String? fechaFin;
    Estado estado;
    String fechaCreacion;
    int usuarioCreacion;
    String? fechaModificacion;
    int? usuarioModificacion;
    Tipo tipoPlan;
    List<ClientsBranchesGroupsCommercialsPlan> clientsBranchesGroupsCommercialsPlans;

    CabecerasPlanesComerciale({
        required this.idCabeceraPlanComercial,
        required this.idEmpresa,
        required this.nombre,
        required this.descripcion,
        required this.tipo,
        required this.fechaInicio,
        required this.fechaFin,
        required this.estado,
        required this.fechaCreacion,
        required this.usuarioCreacion,
        required this.fechaModificacion,
        required this.usuarioModificacion,
        required this.tipoPlan,
        required this.clientsBranchesGroupsCommercialsPlans,
    });

    CabecerasPlanesComerciale copyWith({
        int? idCabeceraPlanComercial,
        int? idEmpresa,
        String? nombre,
        String? descripcion,
        Tipo? tipo,
        String? fechaInicio,
        String? fechaFin,
        Estado? estado,
        String? fechaCreacion,
        int? usuarioCreacion,
        String? fechaModificacion,
        int? usuarioModificacion,
        Tipo? tipoPlan,
        List<ClientsBranchesGroupsCommercialsPlan>? clientsBranchesGroupsCommercialsPlans,
    }) => 
        CabecerasPlanesComerciale(
            idCabeceraPlanComercial: idCabeceraPlanComercial ?? this.idCabeceraPlanComercial,
            idEmpresa: idEmpresa ?? this.idEmpresa,
            nombre: nombre ?? this.nombre,
            descripcion: descripcion ?? this.descripcion,
            tipo: tipo ?? this.tipo,
            fechaInicio: fechaInicio ?? this.fechaInicio,
            fechaFin: fechaFin ?? this.fechaFin,
            estado: estado ?? this.estado,
            fechaCreacion: fechaCreacion ?? this.fechaCreacion,
            usuarioCreacion: usuarioCreacion ?? this.usuarioCreacion,
            fechaModificacion: fechaModificacion ?? this.fechaModificacion,
            usuarioModificacion: usuarioModificacion ?? this.usuarioModificacion,
            tipoPlan: tipoPlan ?? this.tipoPlan,
            clientsBranchesGroupsCommercialsPlans: clientsBranchesGroupsCommercialsPlans ?? this.clientsBranchesGroupsCommercialsPlans,
        );

    factory CabecerasPlanesComerciale.fromJson(Map<String, dynamic> json) => CabecerasPlanesComerciale(
        idCabeceraPlanComercial: json["id_cabecera_plan_comercial"],
        idEmpresa: json["id_empresa"],
        nombre: json["nombre"],
        descripcion: json["descripcion"],
        tipo: tipoValues.map[json["tipo"]]!,
        fechaInicio: json["fecha_inicio"],
        fechaFin: json["fecha_fin"],
        estado: estadoValues.map[json["estado"]]!,
        fechaCreacion: json["fecha_creacion"],
        usuarioCreacion: json["usuario_creacion"],
        fechaModificacion: json["fecha_modificacion"],
        usuarioModificacion: json["usuario_modificacion"],
        tipoPlan: tipoValues.map[json["tipo_plan"]]!,
        clientsBranchesGroupsCommercialsPlans: List<ClientsBranchesGroupsCommercialsPlan>.from(json["clients_branches_groups_commercials_plans"].map((x) => ClientsBranchesGroupsCommercialsPlan.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id_cabecera_plan_comercial": idCabeceraPlanComercial,
        "id_empresa": idEmpresa,
        "nombre": nombre,
        "descripcion": descripcion,
        "tipo": tipoValues.reverse[tipo],
        "fecha_inicio": fechaInicio,
        "fecha_fin": fechaFin,
        "estado": estadoValues.reverse[estado],
        "fecha_creacion": fechaCreacion,
        "usuario_creacion": usuarioCreacion,
        "fecha_modificacion": fechaModificacion,
        "usuario_modificacion": usuarioModificacion,
        "tipo_plan": tipoValues.reverse[tipoPlan],
        "clients_branches_groups_commercials_plans": List<dynamic>.from(clientsBranchesGroupsCommercialsPlans.map((x) => x.toJson())),
    };
}

class ClientsBranchesGroupsCommercialsPlan {
    int idPlanComercialGrupoSucursalCliente;
    int idCabeceraPlanComercial;
    Estado estadoPlanAgencia;

    ClientsBranchesGroupsCommercialsPlan({
        required this.idPlanComercialGrupoSucursalCliente,
        required this.idCabeceraPlanComercial,
        required this.estadoPlanAgencia,
    });

    ClientsBranchesGroupsCommercialsPlan copyWith({
        int? idPlanComercialGrupoSucursalCliente,
        int? idCabeceraPlanComercial,
        Estado? estadoPlanAgencia,
    }) => 
        ClientsBranchesGroupsCommercialsPlan(
            idPlanComercialGrupoSucursalCliente: idPlanComercialGrupoSucursalCliente ?? this.idPlanComercialGrupoSucursalCliente,
            idCabeceraPlanComercial: idCabeceraPlanComercial ?? this.idCabeceraPlanComercial,
            estadoPlanAgencia: estadoPlanAgencia ?? this.estadoPlanAgencia,
        );

    factory ClientsBranchesGroupsCommercialsPlan.fromJson(Map<String, dynamic> json) => ClientsBranchesGroupsCommercialsPlan(
        idPlanComercialGrupoSucursalCliente: json["id_plan_comercial_grupo_sucursal_cliente"],
        idCabeceraPlanComercial: json["id_cabecera_plan_comercial"],
        estadoPlanAgencia: estadoValues.map[json["estado_plan_agencia"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_plan_comercial_grupo_sucursal_cliente": idPlanComercialGrupoSucursalCliente,
        "id_cabecera_plan_comercial": idCabeceraPlanComercial,
        "estado_plan_agencia": estadoValues.reverse[estadoPlanAgencia],
    };
}

enum Estado {
    A,
    I
}

final estadoValues = EnumValues({
    "A": Estado.A,
    "I": Estado.I
});

enum Tipo {
    F,
    O
}

final tipoValues = EnumValues({
    "F": Tipo.F,
    "O": Tipo.O
});

class DetallesPlanesComerciale {
    int idDetallePlanComercial;
    int idCabeceraPlanComercial;
    int idProducto;
    String idTipoPlanComercial;
    String tipoPlanComercial;
    List<PromocionProducto> promocionProducto;
    int orden;
    Estado estado;
    String idReplicaPlanProductoAgencia;
    int idAgencia;
    String replica;

    DetallesPlanesComerciale({
        required this.idDetallePlanComercial,
        required this.idCabeceraPlanComercial,
        required this.idProducto,
        required this.idTipoPlanComercial,
        required this.tipoPlanComercial,
        required this.promocionProducto,
        required this.orden,
        required this.estado,
        required this.idReplicaPlanProductoAgencia,
        required this.idAgencia,
        required this.replica,
    });

    DetallesPlanesComerciale copyWith({
        int? idDetallePlanComercial,
        int? idCabeceraPlanComercial,
        int? idProducto,
        String? idTipoPlanComercial,
        String? tipoPlanComercial,
        List<PromocionProducto>? promocionProducto,
        int? orden,
        Estado? estado,
        String? idReplicaPlanProductoAgencia,
        int? idAgencia,
        String? replica,
    }) => 
        DetallesPlanesComerciale(
            idDetallePlanComercial: idDetallePlanComercial ?? this.idDetallePlanComercial,
            idCabeceraPlanComercial: idCabeceraPlanComercial ?? this.idCabeceraPlanComercial,
            idProducto: idProducto ?? this.idProducto,
            idTipoPlanComercial: idTipoPlanComercial ?? this.idTipoPlanComercial,
            tipoPlanComercial: tipoPlanComercial ?? this.tipoPlanComercial,
            promocionProducto: promocionProducto ?? this.promocionProducto,
            orden: orden ?? this.orden,
            estado: estado ?? this.estado,
            idReplicaPlanProductoAgencia: idReplicaPlanProductoAgencia ?? this.idReplicaPlanProductoAgencia,
            idAgencia: idAgencia ?? this.idAgencia,
            replica: replica ?? this.replica,
        );

    factory DetallesPlanesComerciale.fromJson(Map<String, dynamic> json) => DetallesPlanesComerciale(
        idDetallePlanComercial: json["id_detalle_plan_comercial"],
        idCabeceraPlanComercial: json["id_cabecera_plan_comercial"],
        idProducto: json["id_producto"],
        idTipoPlanComercial: json["id_tipo_plan_comercial"],
        tipoPlanComercial: json["tipo_plan_comercial"],
        promocionProducto: List<PromocionProducto>.from(json["promocion_producto"].map((x) => PromocionProducto.fromJson(x))),
        orden: json["orden"],
        estado: estadoValues.map[json["estado"]]!,
        idReplicaPlanProductoAgencia: json["id_replica_plan_producto_agencia"],
        idAgencia: json["id_agencia"],
        replica: json["replica"],
    );

    Map<String, dynamic> toJson() => {
        "id_detalle_plan_comercial": idDetallePlanComercial,
        "id_cabecera_plan_comercial": idCabeceraPlanComercial,
        "id_producto": idProducto,
        "id_tipo_plan_comercial": idTipoPlanComercial,
        "tipo_plan_comercial": tipoPlanComercial,
        "promocion_producto": List<dynamic>.from(promocionProducto.map((x) => x.toJson())),
        "orden": orden,
        "estado": estadoValues.reverse[estado],
        "id_replica_plan_producto_agencia": idReplicaPlanProductoAgencia,
        "id_agencia": idAgencia,
        "replica": replica,
    };
}

class PromocionProducto {
    dynamic costoPromocionProducto;
    dynamic pvfPromocionProducto;
    dynamic pvpPromocionProducto;
    String precioPromocionProducto;
    dynamic cantidadPromocionProducto;
    String tipoPromocionProducto;
    dynamic cantidadBonificacionPromocionProducto;
    dynamic porcentajeDescuentoPromocionProducto;
    String utilidadPromocionProducto;
    dynamic precioUnitarioPromocionProducto;
    dynamic precioCajaPromocionProducto;

    PromocionProducto({
        required this.costoPromocionProducto,
        required this.pvfPromocionProducto,
        required this.pvpPromocionProducto,
        required this.precioPromocionProducto,
        required this.cantidadPromocionProducto,
        required this.tipoPromocionProducto,
        required this.cantidadBonificacionPromocionProducto,
        required this.porcentajeDescuentoPromocionProducto,
        required this.utilidadPromocionProducto,
        required this.precioUnitarioPromocionProducto,
        required this.precioCajaPromocionProducto,
    });

    PromocionProducto copyWith({
        dynamic costoPromocionProducto,
        dynamic pvfPromocionProducto,
        dynamic pvpPromocionProducto,
        String? precioPromocionProducto,
        dynamic cantidadPromocionProducto,
        String? tipoPromocionProducto,
        dynamic cantidadBonificacionPromocionProducto,
        dynamic porcentajeDescuentoPromocionProducto,
        String? utilidadPromocionProducto,
        dynamic precioUnitarioPromocionProducto,
        dynamic precioCajaPromocionProducto,
    }) => 
        PromocionProducto(
            costoPromocionProducto: costoPromocionProducto ?? this.costoPromocionProducto,
            pvfPromocionProducto: pvfPromocionProducto ?? this.pvfPromocionProducto,
            pvpPromocionProducto: pvpPromocionProducto ?? this.pvpPromocionProducto,
            precioPromocionProducto: precioPromocionProducto ?? this.precioPromocionProducto,
            cantidadPromocionProducto: cantidadPromocionProducto ?? this.cantidadPromocionProducto,
            tipoPromocionProducto: tipoPromocionProducto ?? this.tipoPromocionProducto,
            cantidadBonificacionPromocionProducto: cantidadBonificacionPromocionProducto ?? this.cantidadBonificacionPromocionProducto,
            porcentajeDescuentoPromocionProducto: porcentajeDescuentoPromocionProducto ?? this.porcentajeDescuentoPromocionProducto,
            utilidadPromocionProducto: utilidadPromocionProducto ?? this.utilidadPromocionProducto,
            precioUnitarioPromocionProducto: precioUnitarioPromocionProducto ?? this.precioUnitarioPromocionProducto,
            precioCajaPromocionProducto: precioCajaPromocionProducto ?? this.precioCajaPromocionProducto,
        );

    factory PromocionProducto.fromJson(Map<String, dynamic> json) => PromocionProducto(
        costoPromocionProducto: json["costoPromocionProducto"],
        pvfPromocionProducto: json["pvfPromocionProducto"],
        pvpPromocionProducto: json["pvpPromocionProducto"],
        precioPromocionProducto: json["precioPromocionProducto"],
        cantidadPromocionProducto: json["cantidadPromocionProducto"],
        tipoPromocionProducto: json["tipoPromocionProducto"],
        cantidadBonificacionPromocionProducto: json["cantidadBonificacionPromocionProducto"],
        porcentajeDescuentoPromocionProducto: json["porcentajeDescuentoPromocionProducto"],
        utilidadPromocionProducto: json["utilidadPromocionProducto"],
        precioUnitarioPromocionProducto: json["precioUnitarioPromocionProducto"],
        precioCajaPromocionProducto: json["precioCajaPromocionProducto"],
    );

    Map<String, dynamic> toJson() => {
        "costoPromocionProducto": costoPromocionProducto,
        "pvfPromocionProducto": pvfPromocionProducto,
        "pvpPromocionProducto": pvpPromocionProducto,
        "precioPromocionProducto": precioPromocionProducto,
        "cantidadPromocionProducto": cantidadPromocionProducto,
        "tipoPromocionProducto": tipoPromocionProducto,
        "cantidadBonificacionPromocionProducto": cantidadBonificacionPromocionProducto,
        "porcentajeDescuentoPromocionProducto": porcentajeDescuentoPromocionProducto,
        "utilidadPromocionProducto": utilidadPromocionProducto,
        "precioUnitarioPromocionProducto": precioUnitarioPromocionProducto,
        "precioCajaPromocionProducto": precioCajaPromocionProducto,
    };
}

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
