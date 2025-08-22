
import 'package:shared_preferences/shared_preferences.dart';

import '../models/empresa_info_api.dart';

class EmpresaSharedPreferences {
  static const String _keyEmpresa = 'empresaInfo';

  /// **Guardar objeto `EmpresaInfoApi` en `SharedPreferences`**
  static Future<void> saveEmpresa(EmpresaInfoApi empresa) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEmpresa, empresa.toSharedPreferences());
  }

  /// **Cargar objeto `EmpresaInfoApi` desde `SharedPreferences`**
  static Future<EmpresaInfoApi?> loadEmpresa() async {
    final prefs = await SharedPreferences.getInstance();
    return EmpresaInfoApi.fromSharedPreferences(prefs.getString(_keyEmpresa));
  }

  /// **Eliminar los datos de la empresa (Logout, por ejemplo)**
  static Future<void> clearEmpresa() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyEmpresa);
  }
}
