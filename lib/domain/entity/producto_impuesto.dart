
import 'package:flutter/material.dart';

import '../../data/models/producto/producto_impuesto.dart';

@immutable
class   ProductoImpuesto extends ProductoImpuestoDataModel {
  ProductoImpuesto(
      {required super.uid,
      required super.nombre,
      required super.valor,
      required super.sriImpuestoId, // ID que referencia a la colección SRIImpuesto
      required super.sriCodigo,
      required super.tipo,
      required super.isEnabled});

  toDataModel() {
    return ProductoImpuestoDataModel(
      uid: uid,
      nombre: nombre,
      isEnabled: isEnabled,
      sriCodigo: sriCodigo,
      sriImpuestoId: sriImpuestoId,
      tipo: tipo,
      valor: valor
    );
  }

  factory ProductoImpuesto.fromDataModel(ProductoImpuestoDataModel dataModel) {
    return ProductoImpuesto(
      uid: dataModel.uid,
      nombre: dataModel.nombre,
      isEnabled: dataModel.isEnabled,
      sriCodigo: dataModel.sriCodigo,
      sriImpuestoId: dataModel.sriImpuestoId,
      tipo: dataModel.tipo,
      valor: dataModel.valor
    );
  }
}
