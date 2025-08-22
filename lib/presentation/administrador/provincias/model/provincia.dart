import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class Provincia {
  final String id;
  final String nombre;
  final List<String> ciudades;

  Provincia({required this.id, required this.nombre, required this.ciudades});

  factory Provincia.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final ciudadesList = List<String>.from(data['ciudades']);

    return Provincia(
      id: doc.id,
      nombre: data['nombre'],
      ciudades: ciudadesList,
    );
  }
}
