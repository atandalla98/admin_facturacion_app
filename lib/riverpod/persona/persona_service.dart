import 'dart:convert';
import 'package:http/http.dart' as http;
import 'persona_api_model.dart';

class IdentificationService {
  Future<PersonaApiModel?> verifyIdentification(String idNumber) async {
    final url = Uri.parse(
        'https://codestructure-001-site1.qtempurl.com/WeatherForecast/ConsulaCedulaV2?cedulaDtoV3=$idNumber');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        return PersonaApiModel.fromJson(decodedData);
      }
    } catch (e) {
      throw Exception('Error al verificar identificación: $e');
    }
    return null;
  }
}
