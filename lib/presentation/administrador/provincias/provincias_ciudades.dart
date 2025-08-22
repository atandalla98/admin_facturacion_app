import 'dart:convert';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class GuardarProvinciasButton extends StatefulWidget {
  const GuardarProvinciasButton({super.key});

  @override
  GuardarProvinciasButtonState createState() => GuardarProvinciasButtonState();
}

class GuardarProvinciasButtonState extends State<GuardarProvinciasButton> {
  // Función para cargar el archivo JSON
  Future<Map<String, dynamic>> _loadProvinciasFromAssets() async {
    String jsonString = await rootBundle.loadString('assets/json/provincias_cantones.json');
    final jsonResponse = json.decode(jsonString);
    return jsonResponse;
  }

  // Función para guardar las provincias en Firestore
  Future<void> _saveProvinciasToFirestore() async {
    // Cargar provincias desde el archivo JSON
    final data = await _loadProvinciasFromAssets();

    // Acceder a la colección de Firestore
    final firestore = FirebaseFirestore.instance;

    // Iterar sobre las provincias
    for (var provincia in data['provincias']) {
      final provinciaNombre = provincia['nombre'];
      final cantones = List<String>.from(provincia['ciudades']);

      // Guardar el nombre de la provincia y los cantones como un array en Firestore
      await firestore.collection('provincias').doc(provinciaNombre).set({
        'nombre': provinciaNombre,
        'ciudades': cantones,  // Guardar cantones como array
      });
    }

    // Mostrar un mensaje de éxito
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Provincias y cantones guardados en Firestore!'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _saveProvinciasToFirestore,
      icon: const Icon(Icons.add),
    );
  }
}
