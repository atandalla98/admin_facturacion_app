// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'factura_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FacturaApiModel _$FacturaApiModelFromJson(Map<String, dynamic> json) =>
    FacturaApiModel(
      informacion:
          Informacion.fromJson(json['informacion'] as Map<String, dynamic>),
      factura: Factura.fromJson(json['factura'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FacturaApiModelToJson(FacturaApiModel instance) =>
    <String, dynamic>{
      'informacion': instance.informacion.toJson(),
      'factura': instance.factura.toJson(),
    };

Informacion _$InformacionFromJson(Map<String, dynamic> json) => Informacion(
      idFirebase: json['idFirebase'] as String,
      idEmpresa: json['idEmpresa'] as String,
      idAgencia: json['idAgencia'] as String,
      idPuntoEmision: json['idPuntoEmision'] as String,
    );

Map<String, dynamic> _$InformacionToJson(Informacion instance) =>
    <String, dynamic>{
      'idFirebase': instance.idFirebase,
      'idEmpresa': instance.idEmpresa,
      'idAgencia': instance.idAgencia,
      'idPuntoEmision': instance.idPuntoEmision,
    };

Factura _$FacturaFromJson(Map<String, dynamic> json) => Factura(
      fechaEmision: json['fechaEmision'] as String,
      subtotal: (json['subtotal'] as num).toDouble(),
      subtotalConIva: (json['subtotalConIva'] as num).toDouble(),
      subtotalSinIva: (json['subtotalSinIva'] as num).toDouble(),
      valorIva: (json['valorIva'] as num).toDouble(),
      descuento: (json['descuento'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      valorNeto: (json['valorNeto'] as num).toDouble(),
      usuarioCreacion: json['usuarioCreacion'] as String,
      ivaCodigo: json['ivaCodigo'] as String,
      cliente: Cliente.fromJson(json['cliente'] as Map<String, dynamic>),
      detalles: (json['detalles'] as List<dynamic>)
          .map((e) => Detalle.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagos: (json['pagos'] as List<dynamic>)
          .map((e) => Pago.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FacturaToJson(Factura instance) => <String, dynamic>{
      'fechaEmision': instance.fechaEmision,
      'subtotal': instance.subtotal,
      'subtotalConIva': instance.subtotalConIva,
      'subtotalSinIva': instance.subtotalSinIva,
      'valorIva': instance.valorIva,
      'descuento': instance.descuento,
      'total': instance.total,
      'valorNeto': instance.valorNeto,
      'usuarioCreacion': instance.usuarioCreacion,
      'ivaCodigo': instance.ivaCodigo,
      'cliente': instance.cliente.toJson(),
      'detalles': instance.detalles.map((e) => e.toJson()).toList(),
      'pagos': instance.pagos.map((e) => e.toJson()).toList(),
    };

Cliente _$ClienteFromJson(Map<String, dynamic> json) => Cliente(
      cedulaCliente: json['cedulaCliente'] as String,
      nombreCliente: json['nombreCliente'] as String,
      apellidoCliente: json['apellidoCliente'] as String,
      emailCliente: json['emailCliente'] as String,
      direccionCliente: json['direccionCliente'] as String,
      celularCliente: json['celularCliente'] as String,
    );

Map<String, dynamic> _$ClienteToJson(Cliente instance) => <String, dynamic>{
      'cedulaCliente': instance.cedulaCliente,
      'nombreCliente': instance.nombreCliente,
      'apellidoCliente': instance.apellidoCliente,
      'emailCliente': instance.emailCliente,
      'direccionCliente': instance.direccionCliente,
      'celularCliente': instance.celularCliente,
    };

Detalle _$DetalleFromJson(Map<String, dynamic> json) => Detalle(
      idProducto: json['idProducto'] as String,
      cantidadProducto: (json['cantidadProducto'] as num).toDouble(),
      precioProducto: (json['precioProducto'] as num).toDouble(),
      ivaPorcentaje: (json['ivaPorcentaje'] as num).toDouble(),
      valorSubtotalProducto: (json['valorSubtotalProducto'] as num).toDouble(),
      valorDescuentoProducto:
          (json['valorDescuentoProducto'] as num).toDouble(),
      valorImpuestoProducto: (json['valorImpuestoProducto'] as num).toDouble(),
      valorTotalProducto: (json['valorTotalProducto'] as num).toDouble(),
      porcentajeDescuentoProducto:
          (json['porcentajeDescuentoProducto'] as num).toDouble(),
      costoProducto: (json['costoProducto'] as num).toDouble(),
      precioFinalProducto: (json['precioFinalProducto'] as num).toDouble(),
      tipoPromocion: json['tipoPromocion'] as String,
      codigoPromocion: json['codigoPromocion'] as String,
    );

Map<String, dynamic> _$DetalleToJson(Detalle instance) => <String, dynamic>{
      'idProducto': instance.idProducto,
      'cantidadProducto': instance.cantidadProducto,
      'precioProducto': instance.precioProducto,
      'ivaPorcentaje': instance.ivaPorcentaje,
      'valorSubtotalProducto': instance.valorSubtotalProducto,
      'valorDescuentoProducto': instance.valorDescuentoProducto,
      'valorImpuestoProducto': instance.valorImpuestoProducto,
      'valorTotalProducto': instance.valorTotalProducto,
      'porcentajeDescuentoProducto': instance.porcentajeDescuentoProducto,
      'costoProducto': instance.costoProducto,
      'precioFinalProducto': instance.precioFinalProducto,
      'tipoPromocion': instance.tipoPromocion,
      'codigoPromocion': instance.codigoPromocion,
    };

Pago _$PagoFromJson(Map<String, dynamic> json) => Pago(
      idFormaPago: (json['idFormaPago'] as num).toInt(),
      valorCancelado: (json['valorCancelado'] as num).toDouble(),
      numeroDocumento: json['numeroDocumento'] as String?,
      idServicioBancario: (json['idServicioBancario'] as num?)?.toInt(),
      loteTransaccion: json['loteTransaccion'] as String?,
      codigoTransaccion: json['codigoTransaccion'] as String?,
    );

Map<String, dynamic> _$PagoToJson(Pago instance) => <String, dynamic>{
      'idFormaPago': instance.idFormaPago,
      'valorCancelado': instance.valorCancelado,
      'numeroDocumento': instance.numeroDocumento,
      'idServicioBancario': instance.idServicioBancario,
      'loteTransaccion': instance.loteTransaccion,
      'codigoTransaccion': instance.codigoTransaccion,
    };
