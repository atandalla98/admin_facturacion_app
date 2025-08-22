
import 'package:admin_facturacion_app/data/models/producto/sri_impuesto.dart';
import 'package:flutter/material.dart';

@immutable
class SRIImpuesto extends SRIImpuestoDataModel {
  SRIImpuesto(
      {required super.uid,
      required super.nombre,
      required super.codigo,
      required super.isEnabled,});

  toDataModel() {
    return SRIImpuestoDataModel(
        uid: uid,
        nombre: nombre,
        codigo: codigo,
        isEnabled: isEnabled,
        );
  }

  factory SRIImpuesto.fromDataModel(
      SRIImpuestoDataModel dataModel) {
    return SRIImpuesto(
        uid: dataModel.uid,
        nombre: dataModel.nombre,
        codigo: dataModel.codigo,
        isEnabled: dataModel.isEnabled,
        );
  }
}
