import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/provincia.dart';

final provinciasStreamProvider = StreamProvider<List<Provincia>>((ref) {
  final firestore = FirebaseFirestore.instance;
  return firestore.collection('provincias').snapshots().map((querySnapshot) {
    return querySnapshot.docs.map((doc) => Provincia.fromFirestore(doc)).toList();
  });
});

//Seleccion Provincias Form
final selectedProvinciaProvider = StateProvider.autoDispose<String?>((ref) => null);
final selectedCantonProvider = StateProvider.autoDispose<String?>((ref) => null);
