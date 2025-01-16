
import 'package:admin_facturacion_app/constants/collections.dart';
import 'package:admin_facturacion_app/data/models/cliente/cliente.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../exceptions/app_exceptions.dart';
import '../interfaces/user_interface.dart';
import '../models/user/userinfo.dart';

class _UserRemoteDataSource implements UserRepository {
  const _UserRemoteDataSource(
    this.databaseDataSource,
  );

  final FirebaseFirestore databaseDataSource;

  @override
  Future<void> createUser(UserInfoDataModel user) {
    try {
      return databaseDataSource
          .collection(CollectionsName.usuarios.name)
          .doc(user.uid)
          .set(
            user.toJson(),
            SetOptions(merge: true),
          );
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Stream<UserInfoDataModel> getExtraUserInfo(String uid) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .snapshots()
        .map(
          (event) => UserInfoDataModel.fromJson(
            {
              ...event.data()!,
              'uid': event.id,
            },
          ),
        );
  }

  @override
  Future<List<ClienteDataModel>> getUserClientes(String uid) {
    return databaseDataSource
        .collection(CollectionsName.clientes.name)
        .where('ownerId', isEqualTo: uid)
        // need to explain compound queries in firestore
        .orderBy('timestamp', descending: true)
        // explain pagination
        .limit(10)
        // explain startAt and EndAt in firestore
        .withConverter(
          fromFirestore: (snapshot, _) {
            return ClienteDataModel.fromJson({
              ...snapshot.data()!,
              'uid': snapshot.id,
            });
          },
          toFirestore: (data, _) => data.toJson(),
        )
        .get()
        .then((value) => value.docs
            .map(
              (e) => e.data(),
            )
            .toList());
  }

  @override
  Future<List<UserInfoDataModel>> searchUsers() {
    return databaseDataSource
        .collection(
          CollectionsName.usuarios.name,
        )
        .get()
        .then(
      (value) {
        return value.docs
            .map(
              (e) => UserInfoDataModel.fromJson(
                {
                  ...e.data(),
                  'uid': e.id,
                },
              ),
            )
            .toList();
      },
    );
  }

  @override
  Future<void> editUserProfile({
    required String uid,
    required String firstName,
    required String lastName,
    required String bio,
    required String email,
    required String celular,
    required String cedulaRuc,
    required String idRol,
  }) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .update(
      {
        'firstName': firstName,
        'lastName': lastName,
        'bio': bio,
        'email': email,
        'celular': celular,
        'cedulaRuc': cedulaRuc,
        'idRol': idRol,
        
      },
    );
  }

  @override
  Future<void> updateAvatarImage({required String uid, String? photoUrl}) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .update(
      {
        'photoUrl': photoUrl,
      },
    );
  }

  @override
  Future<void> updateCoverImage({required String uid, String? coverImageUrl}) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .update(
      {
        'coverImageUrl': coverImageUrl,
      },
    );
  }

  @override
  Future<void> updateUserDeviceToken(String uid, String token) {
    final ref = databaseDataSource
        .collection(
          CollectionsName.usuarios.name,
        )
        .doc(
          uid,
        );

    return ref.set(
      {
        'deviceTokens': FieldValue.arrayUnion([token]),
      },
      SetOptions(merge: true),
    );
  }

  @override
  Stream<List<UserInfoDataModel>> getUsersStream() {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .limit(100)
        .withConverter<UserInfoDataModel>(
          fromFirestore: (snapshot, _) {
            final data = snapshot.data();
            if (data != null) {
              // print('Datos recibidos de Firestore: $data');
              return UserInfoDataModel.fromJson({
                ...data,
                'uid': snapshot.id,
              });
            } else {
              // print('Error: Documento vacío');
              return const UserInfoDataModel(
                  uid: 'error'); // Retorna un modelo vacío si no hay datos
            }
          },
          toFirestore: (user, _) => user.toJson(),
        )
        .snapshots()
        .map((snapshot) {
      final users = snapshot.docs.map((e) => e.data()).toList();
      // print('Usuarios convertidos: $users');
      return users;
    });
  }

  @override
  Future<void> updateRolUser({required String uid, String? idRol}) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .update(
      {
        'idRol': idRol,
      },
    );
  }

  @override
  Future<void> updateUserActivation({required String email}) {
    return databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(email) // Usa el correo como ID del documento
        .update(
      {
        'isActivated': true,
      },
    );
  }

  @override
  Future<void> updateEmail(String uid, String email) {
    final ref = databaseDataSource
        .collection(
          CollectionsName.usuarios.name,
        )
        .doc(
          uid,
        );

    return ref.set(
      {
        'email': email,
      },
      SetOptions(merge: true),
    );
  }

  // Nueva función para obtener `idRol` desde el documento de usuario
  @override
  Future<String> getUserRoleId(String uid) async {
    final docSnapshot = await databaseDataSource
        .collection(CollectionsName.usuarios.name)
        .doc(uid)
        .get();

    if (docSnapshot.exists) {
      return docSnapshot.data()?['idRol'] ??
          ''; // Devuelve `idRol` o cadena vacía si no existe
    } else {
      throw Exception("User not found");
    }
  }

  @override
  Stream<UserInfoDataModel> getUserByEmail(String email) {
    return FirebaseFirestore.instance
        .collection('usuarios')
        .doc(email)
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists) {
        return UserInfoDataModel.fromJson(snapshot.data()!);
      } else {
        throw Exception('Usuario no encontrado en Firestore.');
      }
    });
  }

  @override
  Future<UserInfoDataModel?> createUserGeneral({
    required String uid,
    required String firstName,
    required String lastName,
    required String bio,
    required String email,
    required String celular,
    required String cedulaRuc,
    required String idRol,
    required bool isActivated,
  }) async {
    try {
      // Paso 1: Verifica si el usuario ya existe en Firestore
      final existingUser = await databaseDataSource
          .collection(CollectionsName.usuarios.name)
          .doc(email)
          .get();

      if (existingUser.exists) {
        throw Exception('El usuario ya está registrado.');
      }

      // Paso 2: Crear el objeto del usuario
      final usuario = UserInfoDataModel(
        uid: uid,
        celular: celular,
        cedulaRuc: cedulaRuc,
        email: email,
        firstName: firstName,
        lastName: lastName,
        bio: bio,
        idRol: idRol,
      );

      // Paso 3: Guardar el usuario en Firestore
      await databaseDataSource
          .collection(CollectionsName.usuarios.name)
          .doc(email)
          .set({
        ...usuario.toJson(),
        'isActivated': false, // El usuario no está activo inicialmente
      });

      // Retorna el usuario creado
      return usuario;
    } catch (e) {
      throw Exception('Failed to create user in Firestore: $e');
    }
  }
  
  @override
  Future<void> updatePhone(String uid, String phone) {
    final ref = databaseDataSource.collection(CollectionsName.usuarios.name).doc(uid);
    return ref.set({'celular': phone}, SetOptions(merge: true));
  }
}


final userDataSourceProvider = Provider(
  (ref) => _UserRemoteDataSource(FirebaseFirestore.instance),
);
