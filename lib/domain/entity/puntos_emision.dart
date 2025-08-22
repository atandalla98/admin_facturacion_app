
import 'package:flutter/foundation.dart';
import '../../data/data.dart';

@immutable
class PuntosEmision extends SucursalPuntoEmisionDataModel {
  PuntosEmision({
    required super.uid,
    required super.modoApp,
    required super.numero,
    required super.secuencial,
    required super.isEnabled,
    required super.timestamp,
    super.nombrePersonal,
    super.codigoAutorizacion,
    super.isEnabledModoApp,
  });

  toDataModel() {
    return SucursalPuntoEmisionDataModel(
      uid: super.uid,
      modoApp: super.modoApp,
      numero: super.numero,
      secuencial: super.secuencial,
      timestamp: super.timestamp,
      isEnabled: super.isEnabled,
      codigoAutorizacion: super.codigoAutorizacion,
      isEnabledModoApp: super.isEnabledModoApp,
      nombrePersonal: super.nombrePersonal
    );
  }

  factory PuntosEmision.fromDataModel(SucursalPuntoEmisionDataModel dataModel) {
    return PuntosEmision(
      uid: dataModel.uid,
      modoApp: dataModel.modoApp,
      numero: dataModel.numero,
      secuencial: dataModel.secuencial,
      isEnabled: dataModel.isEnabled,
      timestamp: dataModel.timestamp,
      codigoAutorizacion: dataModel.codigoAutorizacion,
      isEnabledModoApp: dataModel.isEnabledModoApp,
      nombrePersonal: dataModel.nombrePersonal 
    );
  }



}
