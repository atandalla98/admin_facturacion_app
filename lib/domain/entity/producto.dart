import 'package:flutter/foundation.dart';

import '../../data/models/producto/producto.dart';

@immutable
class Producto extends ProductoDataModel {
  Producto(
      {required super.uid,
      required super.idEmpresa,
      required super.codigo,
      required super.nombre,
      required super.precio,
      required super.impuestosIds,
      required super.stock,
      required super.tipoProducto,
      required super.imagen,
      required super.isEnabled,
      required super.timestamp});

  toDataModel() {
    return ProductoDataModel(
        uid: uid,
        idEmpresa: idEmpresa,
        codigo: codigo,
        nombre: nombre,
        precio: precio,
        impuestosIds: impuestosIds,
        stock: stock,
        isEnabled: isEnabled,
        tipoProducto: tipoProducto,
        imagen: imagen,
        timestamp: timestamp);
  }

  factory Producto.fromDataModel(ProductoDataModel dataModel) {
    return Producto(
        uid: dataModel.uid,
        idEmpresa: dataModel.idEmpresa,
        codigo: dataModel.codigo,
        nombre: dataModel.nombre,
        precio: dataModel.precio,
        impuestosIds: dataModel.impuestosIds,
        stock: dataModel.stock,
        isEnabled: dataModel.isEnabled,
        tipoProducto: dataModel.tipoProducto,
        imagen: dataModel.imagen,
        timestamp: dataModel.timestamp);
  }
  
}
