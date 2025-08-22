
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import '../presentation/administrador/home/models/empresa_info_api.dart';

class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  QrScannerScreenState createState() => QrScannerScreenState();
}

class QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  bool isDisposed = false;

  @override
  void initState() {
    super.initState();
    _listenToScanner();
  }

  @override
  void dispose() {
    isDisposed = true;
    RawKeyboard.instance.removeListener(_onKeyDown);
    super.dispose();
  }

  void _listenToScanner() {
    RawKeyboard.instance.addListener(_onKeyDown);
  }

  void _onKeyDown(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      final key = event.logicalKey.keyLabel;

      if (key.length == 1) {
        ref.read(qrScannerProvider.notifier).appendScannedData(key);
      } else if (event.logicalKey == LogicalKeyboardKey.enter) {
        ref.read(qrScannerProvider.notifier).processScannedData('');
      } else if (event.logicalKey == LogicalKeyboardKey.backspace) {
        ref.read(qrScannerProvider.notifier).removeLastCharacter();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final qrState = ref.watch(qrScannerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Escanear QR")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                if (qrState.qrMessage != null)
                  AnimatedOpacity(
                    opacity: qrState.qrMessage != null ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: qrState.qrMessage != null
                        ? Text(
                            qrState.qrMessage!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: qrState.qrMessage!.contains("✅")
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : const SizedBox(), // Ocupa espacio vacío cuando no hay mensaje
                  ),
                const SizedBox(height: 10),
                const Text(
                  "📌 También puedes escanear usando un lector físico de códigos de barras.",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  "Código escaneado: ${qrState.scannedData}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final qrScannerProvider =
    StateNotifierProvider<QrScannerNotifier, QrScannerState>((ref) {
  return QrScannerNotifier();
});

class QrScannerNotifier extends StateNotifier<QrScannerState> {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  QrScannerNotifier() : super(QrScannerState());

  /// 📌 Maneja la entrada del escáner
  void appendScannedData(String key) {
    state = state.copyWith(scannedData: state.scannedData + key);
  }

  /// 📌 Borra el último carácter ingresado
  void removeLastCharacter() {
    if (state.scannedData.isNotEmpty) {
      state = state.copyWith(
        scannedData:
            state.scannedData.substring(0, state.scannedData.length - 1),
      );
    }
  }

  /// 📌 Procesa los datos escaneados y los guarda en Firebase/// 📌 Procesa los datos escaneados y los guarda en Firebase
  Future<EmpresaInfoApi?> processScannedData(String uid) async {
    if (uid.isEmpty) {
      throw Exception("❌ Código QR vacío.");
    }

    try {
      final parts = uid.split('-');
      if (parts.length < 4) {
        throw Exception("❌ Formato de QR inválido.");
      }

      final String agenciaId = parts[0].trim();
      final String establecimientoSri = parts[1].trim();
      final String sriPunto = parts[2].trim();
      final String deviceId = parts[3].trim();

      if (agenciaId.isEmpty ||
          establecimientoSri.isEmpty ||
          sriPunto.isEmpty ||
          deviceId.isEmpty) {
        throw Exception("❌ Datos incompletos en el código QR.");
      }

      final DatabaseReference puntoRef = _database
          .child("puntoemisionactivo/$agenciaId/$establecimientoSri/$sriPunto");
      final DataSnapshot puntoSnapshot = await puntoRef.get();

      if (puntoSnapshot.exists) {
        throw Exception("❌ Agencia y punto de emisión ya registrados.");
      }

      final DatabaseReference infoRef = _database.child("informacion");
      final DataSnapshot infoSnapshot = await infoRef.get();

      if (!infoSnapshot.exists) {
        throw Exception("❌ No se encontró información de la empresa.");
      }

      final Map<String, dynamic> infoData =
          Map<String, dynamic>.from(infoSnapshot.value as Map);

      final empresaInfo = EmpresaInfoApi(
        idEmpresa: infoData['idEmpresa'].toString(),
        idSucursal: agenciaId,
        idPuntoEmision: sriPunto,
        rucEmpresa: infoData['rucEmpresa'] ?? "",
        nombreComercial: infoData['nombreComercial'] ?? "",
        llevarContabilidad: infoData['llevarContabilidad'] ?? "",
        nombreAgencia: "",
        establecimientoSri: establecimientoSri,
        idAgencia: agenciaId,
        secuencialFactura: "",
        modoApp: "POS",
        sriPunto: sriPunto,
      );

      await puntoRef.set({
        "deviceId": deviceId,
        "timestamp": ServerValue.timestamp,
        "idEmpresa": empresaInfo.idEmpresa,
        "idSucursal": empresaInfo.idSucursal,
        "idPuntoEmision": empresaInfo.idPuntoEmision,
        "rucEmpresa": empresaInfo.rucEmpresa,
        "nombreComercial": empresaInfo.nombreComercial,
        "llevarContabilidad": empresaInfo.llevarContabilidad,
        "nombreAgencia": empresaInfo.nombreAgencia,
        "establecimientoSri": empresaInfo.establecimientoSri,
        "idAgencia": empresaInfo.idAgencia,
        "sriPunto": empresaInfo.sriPunto,
        "secuencialFactura": empresaInfo.secuencialFactura,
        "modoApp": empresaInfo.modoApp,
      });

      _setTemporaryMessage("✅ Registro exitoso.");
      return empresaInfo;
    } catch (e) {
      throw Exception("❌ Error al procesar: ${e.toString()}");
    }
  }

  void _setTemporaryMessage(String message) {
    state = state.copyWith(qrMessage: message);

    Future.delayed(const Duration(seconds: 2), () {
      state = state.copyWith(qrMessage: null);
    });
  }

  /// 📌 Limpia el estado
  void clearState() {
    state = QrScannerState();
  }
}

/// 📌 Modelo para manejar el estado del escáner
class QrScannerState {
  final String scannedData;
  final String? qrMessage;

  QrScannerState({this.scannedData = "", this.qrMessage});

  QrScannerState copyWith({String? scannedData, String? qrMessage}) {
    return QrScannerState(
      scannedData: scannedData ?? this.scannedData,
      qrMessage: qrMessage ?? this.qrMessage,
    );
  }
}
