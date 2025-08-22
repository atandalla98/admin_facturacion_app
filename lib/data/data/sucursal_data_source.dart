
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../constants/collections.dart';
import '../interfaces/sucursal_interface.dart';
import '../models/sucursal/sucursal.dart';
import '../models/sucursal/sucursal_punto_emision.dart';

class _SucursalDataSource implements SucursalRepository {
  _SucursalDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;
  
@override
Future<SucursalDataModel?> createSucursal({
  required String uid,
  required String idEmpresa,
  required String nombre,
  required String celular,
  required String establecimientoSri,
  required List<SucursalPuntoEmisionDataModel> puntosEmision,
  required String direccion,
  required String provincia,
  required String ciudad,
  required bool isEnabled,
}) async {
  try {
    // Asigna un UID único a cada punto de emisión
    final puntosEmisionConUid = puntosEmision.map((punto) {
      return SucursalPuntoEmisionDataModel(
        uid: const Uuid().v4(),  // Genera un UID único para cada punto de emisión
        modoApp: punto.modoApp,
        numero: punto.numero,
        secuencial: punto.secuencial,
        isEnabled: punto.isEnabled,
        timestamp: punto.timestamp,
      );
    }).toList();

    // Crea el modelo de sucursal con la lista de puntos de emisión actualizada
    final sucursal = SucursalDataModel(
      uid: '',  // UID vacío para que Firebase lo asigne automáticamente
      idEmpresa: idEmpresa,
      celular: celular,
      nombre: nombre,
      establecimiento: establecimientoSri,
      puntosEmision: puntosEmisionConUid,  // Incluye la lista con UIDs únicos
      ciudad: ciudad,
      direccion: direccion,
      provincia: provincia,
      isEnabled: isEnabled,
      timestamp: DateTime.now(),
    );

    // Convertir la sucursal a JSON antes de enviarla a Firebase
    final sucursalJson = sucursal.toJson();

    // Convertir puntosEmision a una lista de mapas JSON
    sucursalJson['puntosEmision'] = puntosEmisionConUid.map((punto) => punto.toJson()).toList();

    // Guardar la sucursal en Firebase
    final sucursalDocument = await firestore
        .collection(CollectionsName.sucursales.name)
        .add(sucursalJson);

    // Obtener el UID de la sucursal generada por Firebase
    final sucursalId = sucursalDocument.id;

    // Actualizar el modelo de sucursal con el UID
    final savedSucursal = SucursalDataModel(
      uid: sucursalId,
      idEmpresa: idEmpresa,
      nombre: nombre,
      celular: celular,
      establecimiento: establecimientoSri,
      puntosEmision: puntosEmisionConUid,  // Lista ya incluida con UIDs únicos
      direccion: direccion,
      provincia: provincia,
      ciudad: ciudad,
      isEnabled: isEnabled,
      timestamp: DateTime.now(),
    );

    return savedSucursal;
  } catch (e) {
    throw Exception('Failed to create sucursal: $e');
  }
}



  @override
  Future<void> updateSucursal(SucursalDataModel sucursal) async {
    try {
      // Asegúrate de que el uid no esté vacío
      if (sucursal.uid.isEmpty) {
        throw Exception(
            'El UID de la sucursal es necesario para la actualización');
      }

      // Convertir sucursal a JSON antes de actualizar en Firebase
      final sucursalJson = sucursal.toJson();
      // Convertir la lista de puntos de emisión a JSON
      sucursalJson['puntosEmision'] =
          sucursal.puntosEmision.map((e) => e.toJson()).toList();

      // Actualizar la sucursal en Firebase usando el uid
      await firestore
          .collection(CollectionsName.sucursales.name)
          .doc(sucursal.uid)
          .set(sucursalJson, SetOptions(merge: true));

      ('Sucursal actualizada correctamente');
      
    } catch (e) {
      throw Exception('Error al actualizar la sucursal: $e');
    }
  }

  
@override
Future<void> updatePuntoEmision(
  String idSucursal,
  SucursalPuntoEmisionDataModel puntoEmisionActualizado,
) async {
  try {
    // Obtener la sucursal por su ID
    final sucursalDocRef =
        firestore.collection(CollectionsName.sucursales.name).doc(idSucursal);

    final sucursalDoc = await sucursalDocRef.get();

    if (!sucursalDoc.exists) {
      throw Exception('La sucursal con el ID proporcionado no existe');
    }

    // Convertir el documento en un mapa
    final sucursalData = sucursalDoc.data();
    if (sucursalData == null) {
      throw Exception('No se pudieron obtener los datos de la sucursal');
    }

    // Obtener la lista actual de puntos de emisión
    final List<dynamic> puntosEmision = sucursalData['puntosEmision'] ?? [];

    // Buscar el índice del punto de emisión a actualizar
    final indexToUpdate = puntosEmision.indexWhere(
      (pe) => pe['uid'] == puntoEmisionActualizado.uid,
    );

    if (indexToUpdate == -1) {
      throw Exception(
          'El punto de emisión con el UID proporcionado no existe en la sucursal');
    }

    // Actualizar el punto de emisión en la lista
    puntosEmision[indexToUpdate] = puntoEmisionActualizado.toJson();

    // Actualizar solo el campo "puntosEmision" en Firestore
    await sucursalDocRef.update({'puntosEmision': puntosEmision});

    print('Punto de emisión actualizado correctamente');
  } catch (e) {
    print('Error al actualizar el punto de emisión: $e');
    throw Exception('Error al actualizar el punto de emisión: $e');
  }
}


  @override
  Stream<List<SucursalDataModel>> getSucursalesStream() {
    return firestore
        .collection(CollectionsName.sucursales.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .withConverter<SucursalDataModel>(
          fromFirestore: (snapshot, _) => SucursalDataModel.fromJson(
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

  @override
  Stream<SucursalDataModel> getSucursalById(String idEmpresa) {
    return firestore
        .collection(CollectionsName.sucursales.name)
        .doc(idEmpresa)
        .withConverter<SucursalDataModel>(
          fromFirestore: SucursalDataModel.fromFirestore,
          toFirestore: (rol, _) => rol.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

  @override
  Stream<List<SucursalDataModel>> getSucursalesByEmpresaStream(
      String idEmpresa) {
    return firestore
        .collection(CollectionsName.sucursales.name)
        .where('idEmpresa', isEqualTo: idEmpresa)
        .orderBy('timestamp', descending: true)
        .withConverter<SucursalDataModel>(
          fromFirestore: (snapshot, _) => SucursalDataModel.fromJson({
            ...snapshot.data()!,
            'uid': snapshot.id,
          }),
          toFirestore: (post, _) => post.toJson(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((e) => e.data()).toList());
  }

@override
Stream<List<SucursalPuntoEmisionDataModel>> getPuntosEmisionBySucursalStream(String idSucursal) {
  return firestore
      .collection(CollectionsName.sucursales.name)
      .doc(idSucursal)
      .snapshots()
      .map((snapshot) {
        final data = snapshot.data();
        if (data != null && data['puntosEmision'] != null) {
          return (data['puntosEmision'] as List)
              .map((e) => SucursalPuntoEmisionDataModel.fromJson(e as Map<String, dynamic>))
              .toList();
        } else {
          return <SucursalPuntoEmisionDataModel>[];
        }
      });
}

@override
Stream<SucursalPuntoEmisionDataModel> getPuntoEmisionById(String uid, String idSucursal) {
  return firestore
      .collection(CollectionsName.sucursales.name)
      .doc(idSucursal)
      .snapshots()
      .map((snapshot) {
        final sucursalData = snapshot.data();

        if (sucursalData == null) {
          throw Exception("Sucursal no encontrada");
        }

        // Convierte el JSON en un modelo
        final sucursalModel = SucursalDataModel.fromJson({
          ...sucursalData,
          'uid': snapshot.id,
        });

        // Busca el punto de emisión por UID
        final puntoEmision = sucursalModel.puntosEmision.firstWhere(
          (pe) => pe.uid == uid,
          orElse: () => throw Exception("Punto de emisión no encontrado"),
        );

        return puntoEmision;
      });
}

@override
Future<void> incrementarSecuencialPuntoEmision({
  required String idSucursal,
  required String uidPuntoEmision,
}) async {
  try {
    // Referencia al documento de la sucursal
    final sucursalRef = firestore.collection(CollectionsName.sucursales.name).doc(idSucursal);

    // Obtenemos la sucursal y sus puntos de emisión actuales
    final snapshot = await sucursalRef.get();
    final data = snapshot.data();

    if (data != null && data['puntosEmision'] != null) {
      // Transformamos los puntos de emisión a una lista de mapas
      List<dynamic> puntosEmision = data['puntosEmision'] as List<dynamic>;

      // Buscamos el punto de emisión con el UID especificado
      int index = puntosEmision.indexWhere((punto) => punto['uid'] == uidPuntoEmision);

      if (index != -1) {
        // Obtenemos el secuencial actual y lo incrementamos en 1, con conversión a int
        int secuencialActual = int.tryParse(puntosEmision[index]['secuencial']) ?? 0;
        puntosEmision[index]['secuencial'] = (secuencialActual + 1).toString();

        // Actualizamos el documento en Firestore
        await sucursalRef.update({
          'puntosEmision': puntosEmision,
        });
      } else {
        // print('Punto de emisión no encontrado');
      }
    }
  } catch (e) {
    // print('Error al actualizar el secuencial del punto de emisión: $e');
  }
}


  @override
  Future<void> updateSucursalPuntosEmision(
      String uid, List<SucursalPuntoEmisionDataModel> puntosEmision) async {
    try {
      // Convertir la lista de puntos de emisión a un formato serializable
      final puntosEmisionMap =
          puntosEmision.map((punto) => punto.toJson()).toList();

      // Actualizar la sucursal con los nuevos puntos de emisión en Firestore
      await FirebaseFirestore.instance
          .collection('sucursales')
          .doc(uid)
          .update({
        'puntosEmision': puntosEmisionMap, // Actualiza el campo 'puntosEmision'
      });
    } catch (e) {
      throw Exception('Error al actualizar los puntos de emisión: $e');
    }
  }

@override
 Future<void> updatePuntoEmisionNumeroConValidacion(
    String sucursalId, String puntoEmisionUid, String nuevoNumero) async {
  try {
    // Referencia al documento de la sucursal
    final sucursalDoc = FirebaseFirestore.instance.collection('sucursales').doc(sucursalId);

    // Obtener el documento actual
    final sucursalSnapshot = await sucursalDoc.get();

    if (sucursalSnapshot.exists) {
      // Extraer la lista actual de puntos de emisión
      final List puntosEmision = List.from(sucursalSnapshot.data()!['puntosEmision']);

      // Validar si el número ya existe en otro punto de emisión
      final numeroExiste = puntosEmision.any((punto) =>
          punto['numero'] == nuevoNumero && punto['uid'] != puntoEmisionUid);

      if (numeroExiste) {
        throw Exception('El número $nuevoNumero ya está asignado a otro punto de emisión.');
      }

      // Encontrar el índice del punto de emisión con el UID especificado
      final int index = puntosEmision.indexWhere((punto) => punto['uid'] == puntoEmisionUid);

      if (index != -1) {
        // Actualizar solo el campo 'numero' del punto de emisión
        puntosEmision[index]['numero'] = nuevoNumero;

        // Actualizar el array completo en Firestore
        await sucursalDoc.update({
          'puntosEmision': puntosEmision,
        });
      } else {
        throw Exception('Punto de emisión no encontrado');
      }
    } else {
      throw Exception('Sucursal no encontrada');
    }
  } catch (e) {
    throw Exception('Error al actualizar el número del punto de emisión: $e');
  }
}

  @override
  Future<int> obtenerSecuencialPuntoEmision({
  required String idSucursal,
  required String uidPuntoEmision,
}) async {
  try {
    // Referencia al documento de la sucursal
    final sucursalRef = firestore.collection(CollectionsName.sucursales.name).doc(idSucursal);

    // Obtenemos el documento de la sucursal
    final snapshot = await sucursalRef.get();
    final data = snapshot.data();

    if (data != null && data['puntosEmision'] != null) {
      // Transformamos los puntos de emisión a una lista de mapas
      List<dynamic> puntosEmision = data['puntosEmision'] as List<dynamic>;

      // Buscamos el punto de emisión con el UID especificado
      final puntoEmision = puntosEmision.firstWhere(
        (punto) => punto['uid'] == uidPuntoEmision,
        orElse: () => null,
      );

      // Si el punto de emisión existe, retornamos su secuencial convertido a entero
      if (puntoEmision != null && puntoEmision['secuencial'] != null) {
        return int.tryParse(puntoEmision['secuencial']) ?? 0;
      }
    }

    // Si no se encuentra el punto de emisión o no tiene secuencial, retornamos 0 por defecto
    return 0;
  } catch (e) {
    print('Error al obtener el secuencial del punto de emisión: $e');
    throw Exception('No se pudo obtener el secuencial');
  }
}





}

final sucursalDataSourceProvider = Provider(
  (ref) => _SucursalDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
