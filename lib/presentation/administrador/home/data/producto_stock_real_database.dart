import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class StockRealTimeDataSource {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  /// Obtener el stock en tiempo real de un producto en una agencia específica
Stream<int> getStockEnTiempoReal(String agenciaId, String productoId) {
    // 🔹 Aseguramos que agenciaId y productoId se concatenan correctamente
    final String agenciaPath = agenciaId.startsWith("agencia") ? agenciaId : "agencia$agenciaId";
    final String productoPath = productoId.startsWith("producto") ? productoId : "producto$productoId";

    final DatabaseReference stockRef = _database
        .child('productos')
        .child(agenciaPath) 
        .child(productoPath)
        .child('stock_disponible');

    print("📡 Buscando stock en ruta: productos/$agenciaPath/$productoPath/stock_disponible");

    return stockRef.onValue.map((event) {
      final dynamic stock = event.snapshot.value;

      if (stock == null) {
        print("⚠️ Stock no encontrado para producto $productoId en agencia $agenciaId. Retornando 0.");
        return 0;
      }

      print("✅ Stock encontrado: $stock para producto $productoId en agencia $agenciaId");
      return stock as int;
    }).handleError((error) {
      print("❌ Error obteniendo stock: $error");
      return 0;
    });
  }
}


/// **Provider para obtener el stock en tiempo real de un producto**
final stockRealTimeProvider =
    StreamProvider.family.autoDispose<int, Map<String, String>>((ref, params) {
  final stockDataSource = StockRealTimeDataSource();
  return stockDataSource.getStockEnTiempoReal(
      params["agenciaId"]!, params["productoId"]!);
});
