

import 'dart:convert';
import 'package:http/http.dart' as http;

class PaymentService {
  static const String apiKey = 'IM3PeivhhLsBW3sDKyDnlsjavVF6VUGM';
  static const String apiSecret = 'HDNioB5cl6TvnAsh';
  static const String baseUrl =
      'https://deuna-test.apigee.net/merchant/api/v2/payment';

  static Future<Map<String, dynamic>> generateQRCode(
      Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse('$baseUrl/request'),
      headers: {
        'x-api-key': apiKey,
        'x-api-secret': apiSecret,
        'Content-Type': 'application/json',
      },
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return {
        'qr': data['qr'],
        'transactionId': data['transactionId'],
        'status': data['status'],
      }; // Retornar un mapa con toda la información
    } else {
      throw Exception('Failed to generate QR code');
    }
  }

  static Future<Map<String, dynamic>> checkPaymentStatus(
      String transactionId, String status) async {
    const String baseUrl2 =
        'https://deuna-test.apigee.net/merchant/api/v1/payment';
    final response = await http.post(
      Uri.parse('$baseUrl2/info'),
      headers: {
        'x-api-key': apiKey,
        'x-api-secret': apiSecret,
        'Content-Type': 'application/json',
      },
      body: json
          .encode({'idTransacionReference': transactionId, 'idType': status}),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch payment status');
    }
  }
}
