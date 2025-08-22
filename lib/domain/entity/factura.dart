import 'package:flutter/foundation.dart';

import '../../data/models/factura/factura.dart';

@immutable
class Factura extends FacturaDataModel {
  Factura(
      {required super.uid,
      required super.idCliente,
      required super.idUsuario,
      required super.numeroFactura,
      required super.listaProductosConCantidad,
      required super.subtotalConIVA,
      required super.subtotalSinIVA,
      required super.pvpReal,
      required super.impuestoIVA,
      required super.impuestoICE,
      required super.impuestoIRBPNR,
      required super.totalImpuestos,
      required super.total,
      required super.isEnabled,
      required super.claveAcceso,
      required super.formaPago,
      required super.guiaRemision,
      required super.tipoAmbiente,
      required super.tipoEmision,
      required super.detallesPago,
      required super.idEmpresa,
      required super.timestamp});

  toDataModel() {
    return FacturaDataModel(
        uid: uid,
        idCliente: idCliente,
        numeroFactura: numeroFactura,
        idEmpresa: idEmpresa,
        idUsuario: idUsuario,
        listaProductosConCantidad: listaProductosConCantidad,
        detallesPago: detallesPago,
        subtotalConIVA: subtotalConIVA,
        subtotalSinIVA: subtotalSinIVA,
        impuestoIVA: impuestoIVA,
        impuestoICE: impuestoICE,
        impuestoIRBPNR: impuestoIRBPNR,
        pvpReal: pvpReal,
        totalImpuestos: totalImpuestos,
        total: total,
        claveAcceso: claveAcceso,
        guiaRemision: guiaRemision,
        formaPago: formaPago,
        tipoAmbiente: tipoAmbiente,
        tipoEmision: tipoEmision,
        isEnabled: isEnabled,
        timestamp: timestamp);
  }

  factory Factura.fromDataModel(FacturaDataModel dataModel) {
    return Factura(
        uid: dataModel.uid,
        idCliente: dataModel.idCliente,
        numeroFactura: dataModel.numeroFactura,
        idUsuario: dataModel.idUsuario,
        subtotalConIVA: dataModel.subtotalConIVA,
        subtotalSinIVA: dataModel.subtotalSinIVA,
        impuestoIVA: dataModel.impuestoIVA,
        impuestoICE: dataModel.impuestoICE,
        impuestoIRBPNR: dataModel.impuestoIRBPNR,
        pvpReal: dataModel.pvpReal,
        totalImpuestos: dataModel.totalImpuestos,
        listaProductosConCantidad: dataModel.listaProductosConCantidad,
        total: dataModel.total,
        idEmpresa: dataModel.idEmpresa,
        claveAcceso: dataModel.claveAcceso,
        guiaRemision: dataModel.guiaRemision,
        formaPago: dataModel.formaPago,
        tipoAmbiente: dataModel.tipoAmbiente,
        tipoEmision: dataModel.tipoEmision,
        isEnabled: dataModel.isEnabled,
        detallesPago: dataModel.detallesPago,
        timestamp: dataModel.timestamp);
  }
}
