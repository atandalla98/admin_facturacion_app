import 'package:admin_facturacion_app/presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'package:excel/excel.dart'; // Asegúrate de agregar esta dependencia en pubspec.yaml
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExcelUploadWidget extends ConsumerStatefulWidget {
  const ExcelUploadWidget({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ExcelUploadWidgetState();
}

class _ExcelUploadWidgetState extends ConsumerState<ExcelUploadWidget> {
 bool _isLoading = false;
  @override
  
  Widget build(BuildContext context) {
    final idEmpresa = ref.watch(selectedEmpresaProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subir archivo Excel'),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: _uploadExcel,
                child: const Text('Subir Excel'),
              ),
      ),
    );
  }

  Future<void> _uploadExcel() async {
     final idEmpresa = ref.watch(selectedEmpresaProvider);
    setState(() => _isLoading = true);

    try {
      final filePath = await _pickExcelFile();
      if (filePath == null) return;

      final records = await _parseExcelFile(filePath, idEmpresa ?? '');
      if (records.isEmpty) {
        _showMessage('No se encontraron registros válidos en el archivo.');
        return;
      }

      await _saveRecordsToFirebase(records);

      _showMessage('Registros subidos exitosamente: ${records.length}');
    } catch (e) {
      _showMessage('Error: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<String?> _pickExcelFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result == null || result.files.single.path == null) {
      _showMessage('No se seleccionó ningún archivo.');
      return null;
    }

    return result.files.single.path;
  }

  Future<List<Map<String, dynamic>>> _parseExcelFile(String filePath, String idEmpresa) async {
    final file = File(filePath);
    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);

    final List<Map<String, dynamic>> records = [];

    for (var tableName in excel.tables.keys) {
      final sheet = excel.tables[tableName];
      if (sheet == null || sheet.rows.isEmpty) continue;

      for (var row in sheet.rows.skip(1)) {
        if (row.length < 5) continue;

        final codigo = row[0]?.value?.toString().trim() ?? '';
        final nombre = row[1]?.value?.toString().trim() ?? '';
        final precio = row[2]?.value?.toString().trim() ?? '';
        final stock = row[3]?.value?.toString().trim() ?? '';
        final tipoProducto = row[4]?.value?.toString().trim() ?? '';

        if (codigo.isEmpty || nombre.isEmpty || tipoProducto.isEmpty) continue;

        records.add({
          'idEmpresa': idEmpresa,
          'codigo': codigo,
          'nombre': nombre,
          'precio': precio,
          'stock': stock,
          'tipoProducto': tipoProducto,
          'isEnabled': true,
          'imagen': '',
          'impuestosIds': [],
          'timestamp': FieldValue.serverTimestamp(),
        });
      }
    }

    return records;
  }

  Future<void> _saveRecordsToFirebase(List<Map<String, dynamic>> records) async {
    final batch = FirebaseFirestore.instance.batch();
    final collection = FirebaseFirestore.instance.collection('productos');

    for (var record in records) {
      final docRef = collection.doc();
      batch.set(docRef, record);
    }

    await batch.commit();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
