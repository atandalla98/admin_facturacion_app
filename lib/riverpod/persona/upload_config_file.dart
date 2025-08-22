import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/administrador/home/cache/empresa_shared_preferences.dart';
import '../../presentation/administrador/home/models/empresa_info_api.dart';
import '../../presentation/administrador/home/state/home_state.dart';
import '../../presentation/auth/state/login_state.dart';

class UploadConfigFileScreen extends ConsumerWidget {
  const UploadConfigFileScreen({super.key});

  Future<void> _pickAndSaveFile(WidgetRef ref, BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);

      try {
        // Leer el contenido del archivo
        String content = await file.readAsString();
        Map<String, dynamic> jsonData = jsonDecode(content);

        if (!_validateJson(jsonData)) {
          _showError(context, "El archivo JSON no tiene el formato esperado.");
          return;
        }

        // Convertir a objeto EmpresaInfoApi
        EmpresaInfoApi empresaInfo = EmpresaInfoApi.fromJson(jsonData);

        // Guardar en SharedPreferences y actualizar el estado en Riverpod
     await EmpresaSharedPreferences.saveEmpresa(empresaInfo);
        ref.read(empresaProvider.notifier).state = empresaInfo;
        await ref.read(loginStateProvider.notifier).loginWithAnonymous();

        _showMessage(context, "Archivo JSON cargado con éxito.");
      } catch (e) {
        _showError(context, "Error al leer el archivo JSON.");
      }
    }
  }

  bool _validateJson(Map<String, dynamic> json) {
    return json.containsKey('agenciaid') &&
        json.containsKey('establecimiento') &&
        json.containsKey('sripunto') &&
        json.containsKey('idEmpresa');
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresaInfo = ref.watch(empresaProvider);

    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 8, spreadRadius: 2),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_upload, size: 80, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                empresaInfo != null
                    ? "✅ Archivo cargado"
                    : "Sube el archivo para acceder al sistema",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              empresaInfo != null
                  ? Column(
                      children: [
                        Text(
                          "Empresa: ${empresaInfo.nombreComercial}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("ID Empresa: ${empresaInfo.idEmpresa}"),
                      ],
                    )
                  : ElevatedButton.icon(
                      onPressed: () => _pickAndSaveFile(ref, context),
                      icon: Icon(Icons.upload_file),
                      label: Text("Subir archivo JSON"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
