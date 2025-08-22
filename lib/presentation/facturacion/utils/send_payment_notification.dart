import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<void> sendPaymentConfirmationNotification({
  required String facturaId,
  required String empresaId,
  required double pagoTotal,
}) async {
  const String endpoint = 'https://us-central1-facturacion-app-15fdf.cloudfunctions.net/app/confirm-payment'; // Cambia por tu URL
  
  try {
    final response = await http.post(
      Uri.parse(endpoint),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'facturaId': facturaId,
        'empresaId': empresaId,
        'pagoTotal': pagoTotal,
      }),
    );

    if (response.statusCode == 200) {
      debugPrint('Notificación enviada exitosamente.');
    } else {
      debugPrint('Error al enviar la notificación: ${response.body}');
    }
  } catch (e) {
    debugPrint('Excepción al enviar la notificación: $e');
  }
}
