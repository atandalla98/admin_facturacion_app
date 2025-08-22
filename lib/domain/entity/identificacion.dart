import 'package:flutter/foundation.dart';

import '../../data/models/cliente/identificacion_cliente.dart';

@immutable
class Identificacion extends IdentificacionClienteDataModel {
  Identificacion(
      {required super.uid,
      required super.identificacion,
      required super.codigo,
      required super.isEnabled,
      required super.timestamp});

  toDataModel() {
    return IdentificacionClienteDataModel(
        uid: uid,
        identificacion: identificacion,
        codigo: codigo,
        isEnabled: isEnabled,
        timestamp: timestamp);
  }

  factory Identificacion.fromDataModel(
      IdentificacionClienteDataModel dataModel) {
    return Identificacion(
        uid: dataModel.uid,
        identificacion: dataModel.identificacion,
        codigo: dataModel.codigo,
        isEnabled: dataModel.isEnabled,
        timestamp: dataModel.timestamp);
  }
}
