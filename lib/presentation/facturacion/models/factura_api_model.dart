import 'package:json_annotation/json_annotation.dart';


part 'factura_api_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FacturaApiModel {
  FacturaApiModel({
    required this.informacion,
    required this.factura,
  });

  final Informacion informacion;
  final Factura factura;

  factory FacturaApiModel.fromJson(Map<String, dynamic> json) =>
      _$FacturaApiModelFromJson(json);

  Map<String, dynamic> toJson() => _$FacturaApiModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Informacion {
  Informacion({
    required this.idFirebase,
    required this.idEmpresa,
    required this.idAgencia,
    required this.idPuntoEmision,
  });

  final String idFirebase;
  final String idEmpresa;
  final String idAgencia;
  final String idPuntoEmision;

  factory Informacion.fromJson(Map<String, dynamic> json) =>
      _$InformacionFromJson(json);

  Map<String, dynamic> toJson() => _$InformacionToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Factura {
  Factura({
    required this.fechaEmision,
    required this.subtotal,
    required this.subtotalConIva,
    required this.subtotalSinIva,
    required this.valorIva,
    required this.descuento,
    required this.total,
    required this.valorNeto,
    required this.usuarioCreacion,
    required this.ivaCodigo,
    required this.cliente,
    required this.detalles,
    required this.pagos,
  });

  final String fechaEmision;
  final double subtotal;
  final double subtotalConIva;
  final double subtotalSinIva;
  final double valorIva;
  final double descuento;
  final double total;
  final double valorNeto;
  final String usuarioCreacion;
  final String ivaCodigo;
  final Cliente cliente;
  final List<Detalle> detalles;
  final List<Pago> pagos;

  factory Factura.fromJson(Map<String, dynamic> json) =>
      _$FacturaFromJson(json);

  Map<String, dynamic> toJson() => _$FacturaToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Cliente {
  Cliente({
    required this.cedulaCliente,
    required this.nombreCliente,
    required this.apellidoCliente,
    required this.emailCliente,
    required this.direccionCliente,
    required this.celularCliente,
  });

  final String cedulaCliente;
  final String nombreCliente;
  final String apellidoCliente;
  final String emailCliente;
  final String direccionCliente;
  final String celularCliente;

  factory Cliente.fromJson(Map<String, dynamic> json) =>
      _$ClienteFromJson(json);

  Map<String, dynamic> toJson() => _$ClienteToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Detalle {
  Detalle({
    required this.idProducto,
    required this.cantidadProducto,
    required this.precioProducto,
    required this.ivaPorcentaje,
    required this.valorSubtotalProducto,
    required this.valorDescuentoProducto,
    required this.valorImpuestoProducto,
    required this.valorTotalProducto,
    required this.porcentajeDescuentoProducto,
    required this.costoProducto,
    required this.precioFinalProducto,
    required this.tipoPromocion,
    required this.codigoPromocion,
  });

  final String idProducto;
  final double cantidadProducto;
  final double precioProducto;
  final double ivaPorcentaje;
  final double valorSubtotalProducto;
  final double valorDescuentoProducto;
  final double valorImpuestoProducto;
  final double valorTotalProducto;
  final double porcentajeDescuentoProducto;
  final double costoProducto;
  final double precioFinalProducto;
  final String tipoPromocion;
  final String codigoPromocion;

  factory Detalle.fromJson(Map<String, dynamic> json) =>
      _$DetalleFromJson(json);

  Map<String, dynamic> toJson() => _$DetalleToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Pago {
  Pago({
    required this.idFormaPago,
    required this.valorCancelado,
    this.numeroDocumento,
    this.idServicioBancario,
    this.loteTransaccion,
    this.codigoTransaccion,
  });

  final int idFormaPago;
  final double valorCancelado;
  final String? numeroDocumento;
  final int? idServicioBancario;
  final String? loteTransaccion;
  final String? codigoTransaccion;

  factory Pago.fromJson(Map<String, dynamic> json) => _$PagoFromJson(json);

  Map<String, dynamic> toJson() => _$PagoToJson(this);
}
