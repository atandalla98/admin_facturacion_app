import 'dart:convert';

/// **Modelo para almacenar solo los datos esenciales de la empresa**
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

  // /// Convertir a JSON para guardar en Firebase
  // Map<String, dynamic> toJson() => {
  //       'idEmpresa': idEmpresa,
  //       'idSucursal': idSucursal,
  //       'idPuntoEmision': idPuntoEmision,
  //       'rucEmpresa': rucEmpresa,
  //       'nombreComercial': nombreComercial,
  //       'llevarContabilidad': llevarContabilidad,
  //       'nombreAgencia': nombreAgencia,
  //       'establecimientoSri': establecimientoSri,
  //       'secuencialFactura': secuencialFactura,
  //       'sriPunto': sriPunto,
  //       'modoApp': modoApp,
  //     };
  
  // **✅ Mantener la estructura original del JSON**
  Map<String, dynamic> toJson() => {
        "company": {
          'id_empresa': idEmpresa,
          'ruc_empresa': rucEmpresa,
          'nombre_comercial': nombreComercial,
          'llevar_contabilidad': llevarContabilidad,
        },
        "agency": {
          'id_agencia': idSucursal,
          'nombre_agencia': nombreAgencia,
          'establecimiento_sri': establecimientoSri,
        },
        "emissionPoint": {
          'id_punto_emision': idPuntoEmision,
          'id_agencia': idAgencia,
          'sri_punto': sriPunto,
          'secuencial_factura': secuencialFactura,
          'modoApp': modoApp,
        }
      };

  /// Crear objeto `EmpresaInfo` desde un JSON
  factory EmpresaInfoApi.fromJson(Map<String, dynamic> json) {
    return EmpresaInfoApi(
      idEmpresa: json['company']['id_empresa'].toString(),
      idSucursal: json['agency']['id_agencia'].toString(),
      idPuntoEmision: json['emissionPoint']['id_punto_emision'].toString(),
      rucEmpresa: json['company']['ruc_empresa'].toString(),
      nombreComercial: json['company']['nombre_comercial'].toString(),
      llevarContabilidad: json['company']['llevar_contabilidad'].toString(),
      nombreAgencia: json['agency']['nombre_agencia'].toString(),
      establecimientoSri: json['agency']['establecimiento_sri'].toString(),
      idAgencia: json['emissionPoint']['id_agencia'].toString(),
      secuencialFactura: json['emissionPoint']['secuencial_factura'].toString(),
      modoApp: json['emissionPoint']['modoApp'] ?? 'POS',
      sriPunto: json['emissionPoint']['sri_punto'].toString(),
    );
  }

    /// **✅ Nuevo: Convertir desde otro modelo o un mapa genérico**
  factory EmpresaInfoApi.fromDataModel(Map<String, dynamic> data) {
    return EmpresaInfoApi(
      idEmpresa: data['idEmpresa']?.toString() ?? '',
      idSucursal: data['idSucursal']?.toString() ?? '',
      idPuntoEmision: data['idPuntoEmision']?.toString() ?? '',
      rucEmpresa: data['rucEmpresa']?.toString() ?? '',
      nombreComercial: data['nombreComercial']?.toString() ?? '',
      llevarContabilidad: data['llevarContabilidad']?.toString() ?? '',
      nombreAgencia: data['nombreAgencia']?.toString() ?? '',
      establecimientoSri: data['establecimientoSri']?.toString() ?? '',
      idAgencia: data['idAgencia']?.toString() ?? '',
      secuencialFactura: data['secuencialFactura']?.toString() ?? '',
      modoApp: data['modoApp']?.toString() ?? 'POS',
      sriPunto: data['sriPunto']?.toString() ?? '',
    );
  }

 /// **✅ Convertir un String JSON en un objeto `EmpresaInfoApi`**
  static EmpresaInfoApi? fromSharedPreferences(String? jsonString) {
    if (jsonString == null) return null;

    // **Reconstruir la estructura esperada antes de usar `fromJson()`**
    final Map<String, dynamic> json = jsonDecode(jsonString);

    // Si el JSON ya tiene la estructura correcta, úsalo directamente
    if (json.containsKey('company') &&
        json.containsKey('agency') &&
        json.containsKey('emissionPoint')) {
      return EmpresaInfoApi.fromJson(json);
    }

    // **Si el JSON se guardó sin `company`, `agency` y `emissionPoint`, reconstruirlo**
    return EmpresaInfoApi.fromJson({
      "company": {
        'id_empresa': json['idEmpresa'],
        'ruc_empresa': json['rucEmpresa'],
        'nombre_comercial': json['nombreComercial'],
        'llevar_contabilidad': json['llevarContabilidad'],
      },
      "agency": {
        'id_agencia': json['idSucursal'],
        'nombre_agencia': json['nombreAgencia'],
        'establecimiento_sri': json['establecimientoSri'],
      },
      "emissionPoint": {
        'id_agencia': json['idAgencia'],
        'id_punto_emision': json['idPuntoEmision'],
        'sri_punto': json['sriPunto'],
        'secuencial_factura': json['secuencialFactura'],
        'modoApp': json['modoApp'],
      }
    });
  }

  /// **Convertir el objeto a JSON String para `SharedPreferences`**
  String toSharedPreferences() => jsonEncode(toJson());
}
