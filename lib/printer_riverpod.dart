import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

final printerProviderMain = StateNotifierProvider<PrinterNotifier, Printer?>((ref) {
  return PrinterNotifier();
});

class PrinterNotifier extends StateNotifier<Printer?> {
  PrinterNotifier() : super(null) {
    _connectToPrinter();
  }

  final _flutterThermalPrinter = FlutterThermalPrinter.instance;

  Future<void> _connectToPrinter() async {
    try {
      final printer = Printer(
        address: "1155",
        connectionType: ConnectionType.USB,
        isConnected: true,
        name: "ICOD_Thermal_Printer",
        productId: "30016",
        vendorId: "1155",
      );

      final isConnected = await _flutterThermalPrinter.connect(
        printer,
      );

      if (isConnected) {
        state = printer;
        debugPrint("✅ Impresora conectada exitosamente.");
      } else {
        debugPrint("⚠️ No se pudo conectar a la impresora.");
      }
    } catch (e) {
      debugPrint("❌ Error al conectar la impresora: $e");
    }
  }

  Future<void> reconnect() async {
    await _connectToPrinter();
  }
}
