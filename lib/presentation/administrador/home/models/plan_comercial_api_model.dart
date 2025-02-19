
import 'package:json_annotation/json_annotation.dart';

part 'plan_comercial_api_model.g.dart';
@JsonSerializable(explicitToJson: true)
class PlanComercialModel {
  @JsonKey(includeToJson: false)
  final String uid;

  final String nombre;
  final String descripcion;
  final String tipoPlanComercial;

  @JsonKey(name: "idCabeceraPlanComercial")
  final int idCabeceraPlanComercial;

  @JsonKey(name: "idEmpresa")
  final int idEmpresa;

  @JsonKey(name: "fechaDesde")
  final String? fechaDesde;

  @JsonKey(name: "fechaHasta")
  final String? fechaHasta;

  @JsonKey(name: "productos")
  final Map<String, PlanProductoModel> productos;

  PlanComercialModel({
    required this.uid,
    required this.nombre,
    required this.descripcion,
    required this.tipoPlanComercial,
    required this.idCabeceraPlanComercial,
    required this.idEmpresa,
    this.fechaDesde,
    this.fechaHasta,
    required this.productos,
  });

  factory PlanComercialModel.fromJson(Map<String, dynamic> json) =>
      _$PlanComercialModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlanComercialModelToJson(this);

  PlanComercialModel copyWith({
    String? uid,
    String? nombre,
    String? descripcion,
    String? tipoPlanComercial,
    int? idCabeceraPlanComercial,
    int? idEmpresa,
    String? fechaDesde,
    String? fechaHasta,
    Map<String, PlanProductoModel>? productos,
  }) {
    return PlanComercialModel(
      uid: uid ?? this.uid,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      tipoPlanComercial: tipoPlanComercial ?? this.tipoPlanComercial,
      idCabeceraPlanComercial:
          idCabeceraPlanComercial ?? this.idCabeceraPlanComercial,
      idEmpresa: idEmpresa ?? this.idEmpresa,
      fechaDesde: fechaDesde ?? this.fechaDesde,
      fechaHasta: fechaHasta ?? this.fechaHasta,
      productos: productos ?? this.productos,
    );
  }
}


@JsonSerializable(explicitToJson: true)
class PlanProductoModel {
  @JsonKey(name: "idProducto")
  final int idProducto;

  @JsonKey(name: "promocionProducto")
  final List<PromocionProductoModel> promocionProducto;

  PlanProductoModel({
    required this.idProducto,
    required this.promocionProducto,
  });

  factory PlanProductoModel.fromJson(Map<String, dynamic> json) =>
      _$PlanProductoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlanProductoModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PromocionProductoModel {
  @JsonKey(name: "cantidadBonificacionPromocionProducto")
  final int cantidadBonificacionPromocionProducto;

  @JsonKey(name: "cantidadPromocionProducto")
  final String cantidadPromocionProducto;

  @JsonKey(name: "costoPromocionProducto")
  final String costoPromocionProducto;

  @JsonKey(name: "porcentajeDescuentoPromocionProducto")
  final String porcentajeDescuentoPromocionProducto;

  @JsonKey(name: "precioCajaPromocionProducto")
  final String precioCajaPromocionProducto;

  @JsonKey(name: "precioPromocionProducto")
  final String precioPromocionProducto;

  @JsonKey(name: "precioUnitarioPromocionProducto")
  final String precioUnitarioPromocionProducto;

  @JsonKey(name: "pvfPromocionProducto")
  final String pvfPromocionProducto;

  @JsonKey(name: "pvpPromocionProducto")
  final String pvpPromocionProducto;

  @JsonKey(name: "tipoPromocionProducto")
  final String tipoPromocionProducto;

  @JsonKey(name: "utilidadPromocionProducto")
  final String utilidadPromocionProducto;

  PromocionProductoModel({
    required this.cantidadBonificacionPromocionProducto,
    required this.cantidadPromocionProducto,
    required this.costoPromocionProducto,
    required this.porcentajeDescuentoPromocionProducto,
    required this.precioCajaPromocionProducto,
    required this.precioPromocionProducto,
    required this.precioUnitarioPromocionProducto,
    required this.pvfPromocionProducto,
    required this.pvpPromocionProducto,
    required this.tipoPromocionProducto,
    required this.utilidadPromocionProducto,
  });

  factory PromocionProductoModel.fromJson(Map<String, dynamic> json) =>
      _$PromocionProductoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PromocionProductoModelToJson(this);
}