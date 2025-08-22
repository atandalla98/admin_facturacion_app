import 'dart:convert';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:device_info_plus/device_info_plus.dart';

// Modelo de Agencia
class Agency {
  final String id;
  final String establecimientoSri;
  final String nombreAgencia;
  final String sriPunto;

  Agency({
    required this.id,
    required this.establecimientoSri,
    required this.nombreAgencia,
    required this.sriPunto,
  });

  factory Agency.fromJson(Map<String, dynamic> json) {
    return Agency(
      id: json['id'],
      establecimientoSri: json['establecimientoSri'],
      nombreAgencia: json['nombreAgencia'],
      sriPunto: json['sriPunto'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'establecimientoSri': establecimientoSri,
      'nombreAgencia': nombreAgencia,
      'sriPunto': sriPunto,
    };
  }
}

// Provider para la Agencia
final agencyProvider =
    StateNotifierProvider<AgencyNotifier, Agency?>((ref) => AgencyNotifier());

class AgencyNotifier extends StateNotifier<Agency?> {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  final FirebaseStorage _storage = FirebaseStorage.instance;
  String? _deviceId;

  AgencyNotifier() : super(null) {
    _initialize();
  }

  Future<void> _initialize() async {
    _deviceId = await _getDeviceId();
    await _loadAgencyFromFirebase();
  }

  Future<String> _getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    return androidInfo.id;
  }

  Future<void> _loadAgencyFromFirebase() async {
    if (_deviceId == null) return;

    final snapshot = await _database
        .child('puntosEmision')
        .orderByChild('deviceId')
        .equalTo(_deviceId)
        .get();

    if (snapshot.exists) {
      final data =
          jsonDecode(jsonEncode(snapshot.value)) as Map<String, dynamic>;
      final agencyData = data.values.first as Map<String, dynamic>;

      state = Agency.fromJson(agencyData);
    }
  }

  Future<void> saveAgency(File file, Agency agency) async {
    if (_deviceId == null) return;

    // Subir archivo a Firebase Storage
    final storageRef = _storage.ref().child('agencies/${agency.id}.json');
    await storageRef.putFile(file);
    final fileUrl = await storageRef.getDownloadURL();

    // Verificar si el punto de venta ya está asignado a otro dispositivo
    final existingSnapshot =
        await _database.child('puntosEmisionActivos/${agency.id}').get();
    if (existingSnapshot.exists) {
      final existingData = existingSnapshot.value as Map<String, dynamic>;
      if (existingData['deviceId'] != _deviceId) {
        throw Exception(
            'Este punto de venta ya está asignado a otro dispositivo.');
      }
    }

    // Guardar información en Firebase Realtime Database
    await _database.child('puntosEmisionActivos/${agency.id}').set({
      'deviceId': _deviceId,
      'fileUrl': fileUrl,
      'agency': agency.toJson(),
    });

    state = agency;
  }

  Future<void> clearAgency() async {
    if (state == null) return;

    // Eliminar archivo en Firebase Storage
    final storageRef = _storage.ref().child('agencies/${state!.id}.json');
    await storageRef.delete();

    // Eliminar referencia en Firebase Realtime Database
    await _database.child('puntosEmisionActivos/${state!.id}').remove();

    state = null;
  }
}

class UploadAgencyScreen extends ConsumerWidget {
  const UploadAgencyScreen({Key? key}) : super(key: key);

  Future<void> _pickFile(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null && result.files.isNotEmpty) {
      final file = File(result.files.single.path!);
      final fileContent = await file.readAsString();

      try {
        final jsonData = jsonDecode(fileContent) as Map<String, dynamic>;
        final agency = Agency.fromJson(jsonData);

        // Guardar en Firebase Storage y Database
        await ref.read(agencyProvider.notifier).saveAgency(file, agency);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error al procesar el archivo: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agency = ref.watch(agencyProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración de Agencia')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: agency == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('No hay configuración cargada',
                        style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.upload_file),
                      label: const Text('Subir Archivo de Configuración'),
                      onPressed: () => _pickFile(context, ref),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detalles de la Agencia:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text('ID: ${agency.id}',
                      style: const TextStyle(fontSize: 16)),
                  Text('Nombre: ${agency.nombreAgencia}',
                      style: const TextStyle(fontSize: 16)),
                  Text('Establecimiento SRI: ${agency.establecimientoSri}',
                      style: const TextStyle(fontSize: 16)),
                  Text('Punto de Emisión SRI: ${agency.sriPunto}',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.delete),
                    label: const Text('Eliminar Configuración'),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () async {
                      await ref.read(agencyProvider.notifier).clearAgency();
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
