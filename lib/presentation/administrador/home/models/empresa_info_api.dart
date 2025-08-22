import 'dart:convert';

class EmpresaInfoApi {
  final String idEmpresa;
  final String idSucursal;
  final String idPuntoEmision;
  //Empresa
  final String rucEmpresa;
  final String nombreComercial;
  final String llevarContabilidad;
  //Agencia
  final String nombreAgencia;
  final String establecimientoSri;
  //Punto Emision
  final String idAgencia;
  final String sriPunto;
  final String secuencialFactura;
  final String modoApp;

  EmpresaInfoApi({
    required this.idAgencia,
    required this.idEmpresa,
    required this.idSucursal,
    required this.idPuntoEmision,
    required this.rucEmpresa,
    required this.nombreComercial,
    required this.sriPunto,
    required this.modoApp,
    required this.llevarContabilidad,
    required this.nombreAgencia,
    required this.establecimientoSri,
    required this.secuencialFactura,
  });

  /// **Convierte el objeto a JSON para guardar en `SharedPreferences` o Firebase**
  Map<String, dynamic> toJson() => {
        "idEmpresa": idEmpresa,
        "idSucursal": idSucursal,
        "idPuntoEmision": idPuntoEmision,
        "rucEmpresa": rucEmpresa,
        "nombreComercial": nombreComercial,
        "llevarContabilidad": llevarContabilidad,
        "nombreAgencia": nombreAgencia,
        "establecimientoSri": establecimientoSri,
        "idAgencia": idAgencia,
        "sriPunto": sriPunto,
        "secuencialFactura": secuencialFactura,
        "modoApp": modoApp,
      };

  /// **Convierte JSON a un objeto `EmpresaInfoApi`**
  factory EmpresaInfoApi.fromJson(Map<String, dynamic> json) {
    return EmpresaInfoApi(
      idEmpresa: json["idEmpresa"] ?? "",
      idSucursal: json["idSucursal"] ?? "",
      idPuntoEmision: json["idPuntoEmision"] ?? "",
      rucEmpresa: json["rucEmpresa"] ?? "",
      nombreComercial: json["nombreComercial"] ?? "",
      llevarContabilidad: json["llevarContabilidad"] ?? "",
      nombreAgencia: json["nombreAgencia"] ?? "",
      establecimientoSri: json["establecimientoSri"] ?? "",
      idAgencia: json["idAgencia"] ?? "",
      sriPunto: json["sriPunto"] ?? "",
      secuencialFactura: json["secuencialFactura"] ?? "",
      modoApp: json["modoApp"] ?? "POS",
    );
  }

  /// **Convierte el objeto a un String JSON para `SharedPreferences`**
  String toSharedPreferences() => jsonEncode(toJson());

  /// **Convierte un String JSON de `SharedPreferences` a un objeto `EmpresaInfoApi`**
  static EmpresaInfoApi? fromSharedPreferences(String? jsonString) {
    if (jsonString == null) return null;
    return EmpresaInfoApi.fromJson(jsonDecode(jsonString));
  }
}
