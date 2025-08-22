import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/factura_api_model.dart';

final firebaseDatabaseProvider = Provider((ref) => FirebaseDatabase.instance);

class FacturaApiService {
  final FirebaseDatabase _database;

  FacturaApiService(this._database);

  /// Guarda una factura en Firebase asegurando que sea serializable
  Future<void> saveFactura(FacturaApiModel factura) async {
    try {
      // Convertir a JSON asegurando que todo sea serializable
      final Map<String, dynamic> jsonFactura = factura.toJson();

      // Guardar en Firebase
      await _database
          .ref('facturas')
          .child(factura.informacion.idFirebase)
          .set(jsonFactura);
    } catch (e) { 
      throw Exception('Error al guardar la factura: $e');
    }
  }

  Stream<List<FacturaApiModel>> getFacturasStream() {
    return _database.ref('facturas').onValue.map((event) {
      final snapshot = event.snapshot;

      if (!snapshot.exists || snapshot.value == null) {
        return []; // Retorna lista vacía si no hay facturas
      }

      try {
        final Map<String, dynamic> data =
            jsonDecode(jsonEncode(snapshot.value)) as Map<String, dynamic>;

        return data.entries.map((entry) {
          // 🔥 CONVERSIÓN SEGURA 🔥
          final Map<String, dynamic> facturaData =
              jsonDecode(jsonEncode(entry.value)) as Map<String, dynamic>;

          return FacturaApiModel.fromJson(facturaData);
        }).toList();
      } catch (e) {
        print("❌ Error al convertir las facturas: $e");
        return [];
      }
    });
  }
}

/// Provider para la instancia del servicio de facturas
final facturaServiceProvider = Provider((ref) {
  final database = ref.read(firebaseDatabaseProvider);
  return FacturaApiService(database);
});
