// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'xml_factura.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FacturaXMLDataModel _$FacturaXMLDataModelFromJson(Map<String, dynamic> json) =>
    FacturaXMLDataModel(
      uid: json['uid'] as String,
      idEmpresa: json['idEmpresa'] as String,
      timestamp: json['timestamp'] as String,
      infoTributaria: InfoTributaria.fromJson(
          json['infoTributaria'] as Map<String, dynamic>),
      infoFactura:
          InfoFactura.fromJson(json['infoFactura'] as Map<String, dynamic>),
      detalles: (json['detalles'] as List<dynamic>)
          .map((e) => Detalle.fromJson(e as Map<String, dynamic>))
          .toList(),
      infoAdicional: (json['infoAdicional'] as List<dynamic>)
          .map((e) => CampoAdicional.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FacturaXMLDataModelToJson(
        FacturaXMLDataModel instance) =>
    <String, dynamic>{
      'idEmpresa': instance.idEmpresa,
      'timestamp': instance.timestamp,
      'infoTributaria': instance.infoTributaria,
      'infoFactura': instance.infoFactura,
      'detalles': instance.detalles,
      'infoAdicional': instance.infoAdicional,
    };

InfoTributaria _$InfoTributariaFromJson(Map<String, dynamic> json) =>
    InfoTributaria(
      ambiente: json['ambiente'] as String,
      tipoEmision: json['tipoEmision'] as String,
      razonSocial: json['razonSocial'] as String,
      nombreComercial: json['nombreComercial'] as String,
      ruc: json['ruc'] as String,
      claveAcceso: json['claveAcceso'] as String,
      codDoc: json['codDoc'] as String,
      estab: json['estab'] as String,
      ptoEmi: json['ptoEmi'] as String,
      secuencial: json['secuencial'] as String,
      dirMatriz: json['dirMatriz'] as String,
    );

Map<String, dynamic> _$InfoTributariaToJson(InfoTributaria instance) =>
    <String, dynamic>{
      'ambiente': instance.ambiente,
      'tipoEmision': instance.tipoEmision,
      'razonSocial': instance.razonSocial,
      'nombreComercial': instance.nombreComercial,
      'ruc': instance.ruc,
      'claveAcceso': instance.claveAcceso,
      'codDoc': instance.codDoc,
      'estab': instance.estab,
      'ptoEmi': instance.ptoEmi,
      'secuencial': instance.secuencial,
      'dirMatriz': instance.dirMatriz,
    };

InfoFactura _$InfoFacturaFromJson(Map<String, dynamic> json) => InfoFactura(
      fechaEmision: json['fechaEmision'] as String,
      dirEstablecimiento: json['dirEstablecimiento'] as String,
      contribuyenteEspecial: json['contribuyenteEspecial'] as String,
      obligadoContabilidad: json['obligadoContabilidad'] as String,
      tipoIdentificacionComprador:
          json['tipoIdentificacionComprador'] as String,
      guiaRemision: json['guiaRemision'] as String,
      razonSocialComprador: json['razonSocialComprador'] as String,
      identificacionComprador: json['identificacionComprador'] as String,
      direccionComprador: json['direccionComprador'] as String,
      totalSinImpuestos: json['totalSinImpuestos'] as String,
      totalDescuento: json['totalDescuento'] as String,
      totalConImpuestos: (json['totalConImpuestos'] as List<dynamic>)
          .map((e) => TotalImpuesto.fromJson(e as Map<String, dynamic>))
          .toList(),
      propina: json['propina'] as String,
      importeTotal: json['importeTotal'] as String,
      moneda: json['moneda'] as String,
      pagos: (json['pagos'] as List<dynamic>)
          .map((e) => Pago.fromJson(e as Map<String, dynamic>))
          .toList(),
      valorRetIva: json['valorRetIva'] as String,
      valorRetRenta: json['valorRetRenta'] as String,
    );

Map<String, dynamic> _$InfoFacturaToJson(InfoFactura instance) =>
    <String, dynamic>{
      'fechaEmision': instance.fechaEmision,
      'dirEstablecimiento': instance.dirEstablecimiento,
      'contribuyenteEspecial': instance.contribuyenteEspecial,
      'obligadoContabilidad': instance.obligadoContabilidad,
      'tipoIdentificacionComprador': instance.tipoIdentificacionComprador,
      'guiaRemision': instance.guiaRemision,
      'razonSocialComprador': instance.razonSocialComprador,
      'identificacionComprador': instance.identificacionComprador,
      'direccionComprador': instance.direccionComprador,
      'totalSinImpuestos': instance.totalSinImpuestos,
      'totalDescuento': instance.totalDescuento,
      'totalConImpuestos': instance.totalConImpuestos,
      'propina': instance.propina,
      'importeTotal': instance.importeTotal,
      'moneda': instance.moneda,
      'pagos': instance.pagos,
      'valorRetIva': instance.valorRetIva,
      'valorRetRenta': instance.valorRetRenta,
    };

TotalImpuesto _$TotalImpuestoFromJson(Map<String, dynamic> json) =>
    TotalImpuesto(
      codigo: json['codigo'] as String,
      codigoPorcentaje: json['codigoPorcentaje'] as String,
      baseImponible: json['baseImponible'] as String,
      valor: json['valor'] as String,
    );

Map<String, dynamic> _$TotalImpuestoToJson(TotalImpuesto instance) =>
    <String, dynamic>{
      'codigo': instance.codigo,
      'codigoPorcentaje': instance.codigoPorcentaje,
      'baseImponible': instance.baseImponible,
      'valor': instance.valor,
    };

Pago _$PagoFromJson(Map<String, dynamic> json) => Pago(
      formaPago: json['formaPago'] as String,
      total: json['total'] as String,
      plazo: json['plazo'] as String,
      unidadTiempo: json['unidadTiempo'] as String,
    );

Map<String, dynamic> _$PagoToJson(Pago instance) => <String, dynamic>{
      'formaPago': instance.formaPago,
      'total': instance.total,
      'plazo': instance.plazo,
      'unidadTiempo': instance.unidadTiempo,
    };

Detalle _$DetalleFromJson(Map<String, dynamic> json) => Detalle(
      codigoPrincipal: json['codigoPrincipal'] as String,
      codigoAuxiliar: json['codigoAuxiliar'] as String,
      descripcion: json['descripcion'] as String,
      cantidad: json['cantidad'] as String,
      precioUnitario: json['precioUnitario'] as String,
      descuento: json['descuento'] as String,
      precioTotalSinImpuesto: json['precioTotalSinImpuesto'] as String,
      detallesAdicionales: (json['detallesAdicionales'] as List<dynamic>)
          .map((e) => DetAdicional.fromJson(e as Map<String, dynamic>))
          .toList(),
      impuestos: (json['impuestos'] as List<dynamic>)
          .map((e) => Impuesto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DetalleToJson(Detalle instance) => <String, dynamic>{
      'codigoPrincipal': instance.codigoPrincipal,
      'codigoAuxiliar': instance.codigoAuxiliar,
      'descripcion': instance.descripcion,
      'cantidad': instance.cantidad,
      'precioUnitario': instance.precioUnitario,
      'descuento': instance.descuento,
      'precioTotalSinImpuesto': instance.precioTotalSinImpuesto,
      'detallesAdicionales': instance.detallesAdicionales,
      'impuestos': instance.impuestos,
    };

DetAdicional _$DetAdicionalFromJson(Map<String, dynamic> json) => DetAdicional(
      nombre: json['nombre'] as String,
      valor: json['valor'] as String,
    );

Map<String, dynamic> _$DetAdicionalToJson(DetAdicional instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'valor': instance.valor,
    };

Impuesto _$ImpuestoFromJson(Map<String, dynamic> json) => Impuesto(
      codigo: json['codigo'] as String,
      codigoPorcentaje: json['codigoPorcentaje'] as String,
      tarifa: json['tarifa'] as String,
      baseImponible: json['baseImponible'] as String,
      valor: json['valor'] as String,
    );

Map<String, dynamic> _$ImpuestoToJson(Impuesto instance) => <String, dynamic>{
      'codigo': instance.codigo,
      'codigoPorcentaje': instance.codigoPorcentaje,
      'tarifa': instance.tarifa,
      'baseImponible': instance.baseImponible,
      'valor': instance.valor,
    };

CampoAdicional _$CampoAdicionalFromJson(Map<String, dynamic> json) =>
    CampoAdicional(
      nombre: json['nombre'] as String,
      valor: json['valor'] as String,
    );

Map<String, dynamic> _$CampoAdicionalToJson(CampoAdicional instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'valor': instance.valor,
    };
