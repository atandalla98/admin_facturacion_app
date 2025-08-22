import 'package:flutter/foundation.dart';

import '../../data/models/user/user_rol.dart';

@immutable
class Rol extends RolDataModel {
  Rol(
      {required super.uid,
      required super.nombreRol,
      required super.timestamp,
      required super.isEnabled});

  toDataModel() {
    return RolDataModel(
        uid: uid,
        nombreRol: nombreRol,
        isEnabled: isEnabled,
        timestamp: timestamp);
  }

  factory Rol.fromDataModel(RolDataModel dataModel) {
    return Rol(
        uid: dataModel.uid,
        nombreRol: dataModel.nombreRol,
        timestamp: dataModel.timestamp,
        isEnabled: dataModel.isEnabled);
  }
}
