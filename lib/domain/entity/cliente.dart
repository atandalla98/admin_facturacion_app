
import 'package:flutter/foundation.dart';

import '../../data/models/cliente/cliente.dart';

@immutable
class Cliente extends ClienteDataModel {
  Cliente({
    required super.uid,
    required super.idEmpresa,
    required super.nombre,
    required super.apellido,
    required super.identificacion,
    required super.tipoIdentificacion,
    required super.nombreComercial,
    required super.direccion,
    required super.correo,
    required super.celular,
    required super.isGringo,
    required super.isEnabled,
    required super.timestamp,
  });

  toDataModel() {
    return ClienteDataModel(
      uid: super.uid,
      idEmpresa: super.idEmpresa,
      apellido: super.apellido,
      nombre: super.nombre,
      correo: super.correo,
      direccion: super.direccion,
      tipoIdentificacion: super.tipoIdentificacion,
      identificacion: super.identificacion,
      nombreComercial: super.nombreComercial,
      celular: super.celular,
      timestamp: super.timestamp,
      isEnabled: super.isEnabled,
      isGringo: super.isGringo
    );
  }

  factory Cliente.fromDataModel(ClienteDataModel dataModel) {
    return Cliente(
      uid: dataModel.uid,
      idEmpresa: dataModel.idEmpresa,
      nombre: dataModel.nombre,
      apellido: dataModel.apellido,
      correo: dataModel.correo,
      direccion: dataModel.direccion,
      tipoIdentificacion: dataModel.tipoIdentificacion,
      identificacion: dataModel.identificacion,
      celular: dataModel.celular,
      isGringo: dataModel.isGringo,
      nombreComercial: dataModel.nombreComercial,
      isEnabled: dataModel.isEnabled,
      timestamp: dataModel.timestamp,
    );
  }



}
