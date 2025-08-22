import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'xml_factura.g.dart';

@JsonSerializable()
class FacturaXMLDataModel {
  FacturaXMLDataModel({
    required this.uid,
    required this.idEmpresa,
    required this.timestamp,
    required this.infoTributaria,
    required this.infoFactura,
    required this.detalles,
    required this.infoAdicional,
  });

  @JsonKey(includeToJson: false)
  final String uid;
  final String idEmpresa;
  final String timestamp; // Cambiado a String

  final InfoTributaria infoTributaria;
  final InfoFactura infoFactura;
  final List<Detalle> detalles;
  final List<CampoAdicional> infoAdicional;

  /// Método para crear el modelo desde Firestore
  factory FacturaXMLDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return FacturaXMLDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  /// Método para serializar desde JSON
  factory FacturaXMLDataModel.fromJson(Map<String, dynamic> json) =>
      _$FacturaXMLDataModelFromJson(json);

  /// Método para convertir el modelo a JSON

  Map<String, dynamic> toJson() => _$FacturaXMLDataModelToJson(this);
}

@JsonSerializable()
class InfoTributaria {
  InfoTributaria({
    required this.ambiente,
    required this.tipoEmision,
    required this.razonSocial,
    required this.nombreComercial,
    required this.ruc,
    required this.claveAcceso,
    required this.codDoc,
    required this.estab,
    required this.ptoEmi,
    required this.secuencial,
    required this.dirMatriz,
  });

  final String ambiente;
  final String tipoEmision;
  final String razonSocial;
  final String nombreComercial;
  final String ruc;
  final String claveAcceso;
  final String codDoc;
  final String estab;
  final String ptoEmi;
  final String secuencial;
  final String dirMatriz;

  factory InfoTributaria.fromJson(Map<String, dynamic> json) =>
      _$InfoTributariaFromJson(json);

  Map<String, dynamic> toJson() => _$InfoTributariaToJson(this);
}

@JsonSerializable()
class InfoFactura {
  InfoFactura({
    required this.fechaEmision,
    required this.dirEstablecimiento,
    required this.contribuyenteEspecial,
    required this.obligadoContabilidad,
    required this.tipoIdentificacionComprador,
    required this.guiaRemision,
    required this.razonSocialComprador,
    required this.identificacionComprador,
    required this.direccionComprador,
    required this.totalSinImpuestos,
    required this.totalDescuento,
    required this.totalConImpuestos,
    required this.propina,
    required this.importeTotal,
    required this.moneda,
    required this.pagos,
    required this.valorRetIva,
    required this.valorRetRenta,
  });

  final String fechaEmision;
  final String dirEstablecimiento;
  final String contribuyenteEspecial;
  final String obligadoContabilidad;
  final String tipoIdentificacionComprador;
  final String guiaRemision;
  final String razonSocialComprador;
  final String identificacionComprador;
  final String direccionComprador;
  final String totalSinImpuestos;
  final String totalDescuento;
  final List<TotalImpuesto> totalConImpuestos;
  final String propina;
  final String importeTotal;
  final String moneda;
  final List<Pago> pagos;
  final String valorRetIva;
  final String valorRetRenta;

  factory InfoFactura.fromJson(Map<String, dynamic> json) =>
      _$InfoFacturaFromJson(json);

  Map<String, dynamic> toJson() => _$InfoFacturaToJson(this);
}

@JsonSerializable()
class TotalImpuesto {
  TotalImpuesto({
    required this.codigo,
    required this.codigoPorcentaje,
    required this.baseImponible,
    required this.valor,
  });

  final String codigo;
  final String codigoPorcentaje;
  final String baseImponible;
  final String valor;

  factory TotalImpuesto.fromJson(Map<String, dynamic> json) =>
      _$TotalImpuestoFromJson(json);

  Map<String, dynamic> toJson() => _$TotalImpuestoToJson(this);
}

@JsonSerializable()
class Pago {
  Pago({
    required this.formaPago,
    required this.total,
    required this.plazo,
    required this.unidadTiempo,
  });

  final String formaPago;
  final String total;
  final String plazo;
  final String unidadTiempo;

  factory Pago.fromJson(Map<String, dynamic> json) => _$PagoFromJson(json);

  Map<String, dynamic> toJson() => _$PagoToJson(this);
}

@JsonSerializable()
class Detalle {
  Detalle({
    required this.codigoPrincipal,
    required this.codigoAuxiliar,
    required this.descripcion,
    required this.cantidad,
    required this.precioUnitario,
    required this.descuento,
    required this.precioTotalSinImpuesto,
    required this.detallesAdicionales,
    required this.impuestos,
  });

  final String codigoPrincipal;
  final String codigoAuxiliar;
  final String descripcion;
  final String cantidad;
  final String precioUnitario;
  final String descuento;
  final String precioTotalSinImpuesto;
  final List<DetAdicional> detallesAdicionales;
  final List<Impuesto> impuestos;

  factory Detalle.fromJson(Map<String, dynamic> json) =>
      _$DetalleFromJson(json);

  Map<String, dynamic> toJson() => _$DetalleToJson(this);
}

@JsonSerializable()
class DetAdicional {
  DetAdicional({
    required this.nombre,
    required this.valor,
  });

  final String nombre;
  final String valor;

  factory DetAdicional.fromJson(Map<String, dynamic> json) =>
      _$DetAdicionalFromJson(json);

  Map<String, dynamic> toJson() => _$DetAdicionalToJson(this);
}

@JsonSerializable()
class Impuesto {
  Impuesto({
    required this.codigo,
    required this.codigoPorcentaje,
    required this.tarifa,
    required this.baseImponible,
    required this.valor,
  });

  final String codigo;
  final String codigoPorcentaje;
  final String tarifa;
  final String baseImponible;
  final String valor;

  factory Impuesto.fromJson(Map<String, dynamic> json) =>
      _$ImpuestoFromJson(json);

  Map<String, dynamic> toJson() => _$ImpuestoToJson(this);
}

@JsonSerializable()
class CampoAdicional {
  CampoAdicional({
    required this.nombre,
    required this.valor,
  });

  final String nombre;
  final String valor;

  factory CampoAdicional.fromJson(Map<String, dynamic> json) =>
      _$CampoAdicionalFromJson(json);

  Map<String, dynamic> toJson() => _$CampoAdicionalToJson(this);
}
