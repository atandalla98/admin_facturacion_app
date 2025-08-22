

import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

Future<List<String>> getProvincias() async {
  final firestore = FirebaseFirestore.instance;
  final snapshot = await firestore.collection('provincias').get();

  // Mapear los documentos de Firestore a una lista de nombres de provincias
  final provincias = snapshot.docs.map((doc) => doc['nombre'].toString()).toList();
  return provincias;
}


Future<List<String>> getCiudadesPorProvincia(String provincia) async {
  if (provincia.isEmpty) return [];

  final firestore = FirebaseFirestore.instance;
  final snapshot = await firestore.collection('provincias').doc(provincia).get();

  if (!snapshot.exists) {
    throw Exception('Provincia no encontrada');
  }

  // Obtener las ciudades del documento de la provincia seleccionada
  final ciudades = List<String>.from(snapshot['ciudades']);
  return ciudades;
}
