import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// **Obtener el token de autenticación**
/// **Obtener el token almacenado o generar uno nuevo si no existe**
Future<String> obtenerTokenGuardado() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('access_token');
  
  if (token != null) {
    return token;
  } else {
    return await obtenerTokenYGuardar();
  }
}

/// **Obtener un nuevo token de autenticación y guardarlo**
Future<String> obtenerTokenYGuardar() async {
  final response = await http.post(
    Uri.parse('http://192.168.100.5/cs-zero-sincroniza-back/public/api/oauth/token'),
    body: {
      'grant_type': 'client_credentials',
      'client_id': '6',
      'client_secret': 'fZgkXHkuMAX9lhVDf2eEskxxeJRuiLBVSfNZJY0O', // Reemplázalo con el valor correcto
    },
  );

  if (response.statusCode == 200) {
    final responseData = json.decode(response.body);
    final token = responseData['access_token'];

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);

    return token;
  } else {
    throw Exception("Error al obtener el token de autenticación.");
  }
}

/// **Eliminar el token almacenado**
Future<void> eliminarToken() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('access_token');
}