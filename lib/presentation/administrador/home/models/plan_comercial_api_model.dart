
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

  @JsonKey(name: "fechaInicio")
  final String? fechaInicio;

  @JsonKey(name: "fechaFin")
  final String? fechaFin;

  @JsonKey(name: "estadoPlanComercial")
  final String estadoPlanComercial;

  @JsonKey(name: "productos")
  final Map<String, PlanProductoModel> productos;

  PlanComercialModel({
    required this.uid,
    required this.nombre,
    required this.descripcion,
    required this.tipoPlanComercial,
    required this.idCabeceraPlanComercial,
    required this.idEmpresa,
    this.fechaInicio,
    this.fechaFin,
    required this.estadoPlanComercial,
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
    String? fechaInicio,
    String? fechaFin,
    String? estadoPlanComercial,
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
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      estadoPlanComercial: estadoPlanComercial ?? this.estadoPlanComercial,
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
  @JsonKey(name: "cantidadBonificacionPromocionProducto", fromJson: _toString)
  final String cantidadBonificacionPromocionProducto;

  @JsonKey(name: "cantidadPromocionProducto", fromJson: _toString)
  final String cantidadPromocionProducto;

  @JsonKey(name: "costoPromocionProducto", fromJson: _toString)
  final String costoPromocionProducto;

  @JsonKey(name: "porcentajeDescuentoPromocionProducto", fromJson: _toString)
  final String porcentajeDescuentoPromocionProducto;

  @JsonKey(name: "precioCajaPromocionProducto", fromJson: _toString)
  final String precioCajaPromocionProducto;

  @JsonKey(name: "precioPromocionProducto", fromJson: _toString)
  final String precioPromocionProducto;

  @JsonKey(name: "precioUnitarioPromocionProducto", fromJson: _toString)
  final String precioUnitarioPromocionProducto;

  @JsonKey(name: "pvfPromocionProducto", fromJson: _toString)
  final String pvfPromocionProducto;

  @JsonKey(name: "pvpPromocionProducto", fromJson: _toString)
  final String pvpPromocionProducto;

  @JsonKey(name: "tipoPromocionProducto", fromJson: _toString)
  final String tipoPromocionProducto;

  @JsonKey(name: "utilidadPromocionProducto", fromJson: _toString)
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

  /// Convierte cualquier tipo a String
  static String _toString(dynamic value) => value?.toString() ?? '';

}