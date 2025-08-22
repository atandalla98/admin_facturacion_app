
import 'package:flutter/foundation.dart';
import '../../data/models/empresa/empresa.dart';

@immutable
class Empresa extends EmpresaDataModel {
  Empresa({
    required super.uid,
    required super.userId,
    required super.celular,
    required super.direccion,
    required super.email,
    required super.nombreComercial,
    required super.razonSocial,
    required super.ruc,
    required super.provincia,
    required super.ciudad, 
    required super.contribuyenteEspecial,
    required super.obligadoLlevarContabilidad,
    required super.urlFileFacturaElectronica,
    required super.isEnabled,
    required super.timestamp,
  });

  toDataModel() {
    return EmpresaDataModel(
      uid: super.uid,
      userId: super.userId,
      ruc: super.ruc,
      email: super.email,
      direccion: super.direccion,
      nombreComercial: super.nombreComercial,
      celular: super.celular,
      razonSocial: super.razonSocial,
      ciudad: super.ciudad,
      provincia: super.provincia,
      obligadoLlevarContabilidad: super.obligadoLlevarContabilidad,
      contribuyenteEspecial: super.contribuyenteEspecial,    
      urlFileFacturaElectronica: super.urlFileFacturaElectronica,
      timestamp: super.timestamp,
      isEnabled: super.isEnabled,
    );
  }

  factory Empresa.fromDataModel(EmpresaDataModel dataModel) {
    return Empresa(
      uid: dataModel.uid,
      userId: dataModel.userId,
      email: dataModel.email,
      nombreComercial: dataModel.nombreComercial,
      razonSocial: dataModel.razonSocial,
      ruc: dataModel.ruc,
      direccion: dataModel.direccion,
      celular: dataModel.celular,
      ciudad: dataModel.ciudad,
      provincia: dataModel.provincia,      
      contribuyenteEspecial: dataModel.contribuyenteEspecial,
      obligadoLlevarContabilidad: dataModel.obligadoLlevarContabilidad,
      isEnabled: dataModel.isEnabled,
      urlFileFacturaElectronica: dataModel.urlFileFacturaElectronica,
      timestamp: dataModel.timestamp,
    );
  }



}
