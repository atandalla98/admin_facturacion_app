import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../constants/collections.dart';
import '../interfaces/cliente_interface.dart';
import '../models/cliente/cliente.dart';

class _ClienteDataSource implements ClienteRepository {
  _ClienteDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;
@override
Future<ClienteDataModel?> createCliente({
  required String userId,
  required String idEmpresa,
  required String tipoIdentificacion,
  required String identificacion,
  required String nombreComercial,
  required String nombre,
  required String apellido,
  required String direccion,
  required String correo,
  required String celular,
  required bool isEnabled,
  required bool isGringo,
}) async {
  try {
    // Verificar si ya existe un cliente con la misma identificación
    final existingClientQuery = await firestore
        .collection(CollectionsName.clientes.name)
        .where('identificacion', isEqualTo: identificacion)
        .get();

    if (existingClientQuery.docs.isNotEmpty) {
      // Cliente con la misma identificación ya existe
      return null;
    }

    // Si no existe, procedemos a crear el nuevo cliente
    final cliente = ClienteDataModel(
      uid: '',
      idEmpresa: idEmpresa,
      nombre: nombre,
      apellido: apellido,
      correo: correo,
      direccion: direccion,
      tipoIdentificacion: tipoIdentificacion,
      identificacion: identificacion,
      celular: celular,
      nombreComercial: nombreComercial,
      isGringo: isGringo,
      isEnabled: isEnabled,
      timestamp: DateTime.now(),
    );

    // Guardar el nuevo cliente en Firestore
    final document = await firestore
        .collection(CollectionsName.clientes.name)
        .withConverter<ClienteDataModel>(
          fromFirestore: (snapshot, _) => ClienteDataModel.fromJson({
            ...snapshot.data()!,
            'uid': snapshot.id,
          }),
          toFirestore: (cliente, _) => cliente.toJson(),
        )
        .add(cliente);

    return document.get().then((snapshot) => snapshot.data());
  } catch (e) {
    throw Exception('Failed to create cliente: $e');
  }
}

  @override
  Future<void> deleteCliente(String clienteId) {
    return firestore
        .collection(
          CollectionsName.clientes.name,
        )
        .doc(
          clienteId,
        )
        .delete();
  }

  @override
  Future<void> updateCliente(ClienteDataModel cliente) {
    return firestore
        .collection(
          CollectionsName.clientes.name,
        )
        .withConverter<ClienteDataModel>(
          fromFirestore: (snapshot, _) => ClienteDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          cliente.uid,
        )
        .set(
          cliente,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<ClienteDataModel> getCliente(String clienteId) {
    return firestore
        .collection(CollectionsName.clientes.name)
        .doc(clienteId)
        .withConverter<ClienteDataModel>(
          fromFirestore: ClienteDataModel.fromFirestore,
          toFirestore: (cliente, _) => cliente.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

@override
Stream<ClienteDataModel?> getClienteByIdentificacion(String identificacion) {
  return firestore
      .collection(CollectionsName.clientes.name)
      .where('identificacion', isEqualTo: identificacion)
      .withConverter<ClienteDataModel>(
        fromFirestore: ClienteDataModel.fromFirestore,
        toFirestore: (cliente, _) => cliente.toJson(),
      )
      .snapshots()
      .map((snapshot) {
        if (snapshot.docs.isNotEmpty) {
          return snapshot.docs.first.data();
        } else {
          // Retorna `null` explícitamente si no hay resultados
          return null;
        }
      })
      .handleError((error) {
        // Maneja errores relacionados con la conexión o Firestore
        debugPrint('Error en getClienteByIdentificacion: $error');
        return null; // Asegura un flujo controlado devolviendo `null`
      });
}


  @override
  Stream<ClienteDataModel> getClienteConsumidorFinal(String identificacion) {
    return firestore
        .collection(CollectionsName.clientes.name)
        .where('identificacion', isEqualTo: identificacion)
        .withConverter<ClienteDataModel>(
          fromFirestore: ClienteDataModel.fromFirestore,
          toFirestore: (cliente, _) => cliente.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.isNotEmpty
              ? snapshot.docs.first.data()
              : throw Exception("Cliente no encontrado"),
        );
  }

  @override
  Future<List<ClienteDataModel>> getUserClientes(String uid) async {
    return firestore
        .collection(CollectionsName.clientes.name)
        .where('ownerId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .limit(50)
        .withConverter<ClienteDataModel>(
          fromFirestore: ClienteDataModel.fromFirestore,
          toFirestore: (cliente, _) => cliente.toJson(),
        )
        .get()
        .then(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }

  @override
  Stream<List<ClienteDataModel>> getClientesStream(String idEmpresa) {
    return firestore
        .collection(CollectionsName.clientes.name)
        .where('idEmpresa', isEqualTo: idEmpresa) // Filtro por idEmpresa
        .orderBy('timestamp', descending: true)
        .withConverter<ClienteDataModel>(
          fromFirestore: (snapshot, _) => ClienteDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }
}

final contentDataSourceProvider = Provider(
  (ref) => _ClienteDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
