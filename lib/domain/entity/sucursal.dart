
import 'package:flutter/foundation.dart';
import '../../data/models/sucursal/sucursal.dart';

@immutable
class Sucursal extends SucursalDataModel {
  Sucursal({
    required super.uid,
    required super.idEmpresa,
    required super.puntosEmision,
    required super.nombre,
    required super.celular,
    required super.establecimiento,
    required super.direccion,
    required super.provincia,
    required super.ciudad, 
    required super.isEnabled,
    required super.timestamp,
  });

  toDataModel() {
    return SucursalDataModel(
      uid: super.uid,
      celular: super.celular,
      puntosEmision: super.puntosEmision,
      idEmpresa: super.idEmpresa,
      nombre: super.nombre,
      establecimiento: super.establecimiento,
      direccion: super.direccion,
      provincia: super.provincia,
      ciudad: super.ciudad,
      timestamp: super.timestamp,
      isEnabled: super.isEnabled,
    );
  }

  factory Sucursal.fromDataModel(SucursalDataModel dataModel) {
    return Sucursal(
      uid: dataModel.uid,
      puntosEmision: dataModel.puntosEmision,
      idEmpresa: dataModel.idEmpresa,
      nombre: dataModel.nombre,
      celular: dataModel.celular,
      establecimiento: dataModel.establecimiento,
      direccion: dataModel.direccion,
      provincia: dataModel.provincia,
      ciudad: dataModel.ciudad,
      isEnabled: dataModel.isEnabled,
      timestamp: dataModel.timestamp,
    );
  }



}
