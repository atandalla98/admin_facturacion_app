import 'package:admin_facturacion_app/exceptions/app_exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../interfaces/auth_interface.dart';
import '../models/current_user/current_user.dart';

class _AuthRemoteDataSource implements AuthRepository {
  _AuthRemoteDataSource(this.firebaseAuth, this.firestore);

  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  @override
  CurrentUserDataModel get currentUser => firebaseAuth.currentUser != null
      ? CurrentUserDataModel.fromFirebaseUser(firebaseAuth.currentUser!)
      : throw const UserNotFoundException();

  @override
  bool get isUserAuthenticatedSync => firebaseAuth.currentUser != null;

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Stream<bool> isUserAuthenticated() {
    return firebaseAuth.authStateChanges().map((user) {
      return user != null;
    });
  }

  @override
  Future<CurrentUserDataModel> loginWithApple() async {
    try {
      final provider = AppleAuthProvider()..addScope('email');
      final userCredential = await firebaseAuth.signInWithProvider(
        provider,
      );
      return CurrentUserDataModel(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email,
        displayName: userCredential.user!.displayName,
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Future<CurrentUserDataModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return CurrentUserDataModel.fromFirebaseUser(
        userCredential.user!,
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Future<CurrentUserDataModel> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      // Crea una nueva instancia de FirebaseAuth
      final secondaryAuth = FirebaseAuth.instanceFor(app: Firebase.app());

      // Registra al usuario con la instancia secundaria
      final UserCredential userCredential =
          await secondaryAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // No cambia el `currentUser` de la instancia principal
      return CurrentUserDataModel(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email,
        displayName: userCredential.user!.displayName,
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Future<CurrentUserDataModel> loginWithGoogle() async {
    try {
      // Trigger the authentication flow
      final googleUser = await GoogleSignIn().signIn();

      // Obtain the auth details from the request
      final googleAuth = await googleUser?.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      // Once signed in, return the UserCredential
      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );

      // print('User: ${userCredential.user}');

      return CurrentUserDataModel.fromFirebaseUser(userCredential.user!);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

  @override
  Future<void> signOut() {
    try {
      return firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }


  @override
  Future<CurrentUserDataModel> loginWithPhone(
      {required String verificationId, required String smsCode}) async {
    try {
      // Create a new credential
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      // Once signed in, return the UserCredential
      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );
      // print('User: ${userCredential.user}');

      return CurrentUserDataModel.fromFirebaseUser(userCredential.user!);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseException(e.code, e.message ?? 'An error occurred');
    } catch (e) {
      throw const UnknownException();
    }
  }

@override
Future<CurrentUserDataModel> loginWithPhoneEmpleado({
  required String phoneNumber,
  required String verificationId,
  required String smsCode,
}) async {
  try {
    // Verificar si el número de teléfono existe en Firestore
    final userDocSnapshot = await firestore
        .collection('usuarios')
        .where('celular', isEqualTo: phoneNumber)
        .limit(1)
        .get();

    if (userDocSnapshot.docs.isEmpty) {
      // Lanzar excepción si el número no está registrado
      throw const AppFirebaseException(
        'user_not_registered',
        'El número de teléfono no está registrado en el sistema.',
      );
    }

    // Crear credenciales con el verificationId y smsCode
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    // Iniciar sesión con las credenciales
    final userCredential = await firebaseAuth.signInWithCredential(credential);

    // Validar que el número de teléfono de las credenciales coincida
    if (userCredential.user?.phoneNumber != phoneNumber) {
      // Cerrar sesión si el número de teléfono no coincide
      await firebaseAuth.signOut();
      throw const AppFirebaseException(
        'phone_number_mismatch',
        'El número de teléfono autenticado no coincide con el registrado.',
      );
    }

    // Construir y retornar el modelo del usuario desde FirebaseUser
    return CurrentUserDataModel.fromFirebaseUser(userCredential.user!);
  } on FirebaseAuthException catch (e) {
    // Manejo específico para excepciones de FirebaseAuth
    throw AppFirebaseException(e.code, e.message ?? 'Error de autenticación con Firebase.');
  } catch (e) {
    // Manejo de cualquier otra excepción no prevista
    throw const UnknownException();
  }

}

@override
Future<CurrentUserDataModel> loginAnonymously() async {
  try {

    final userCredential = await firebaseAuth.signInAnonymously();

    return CurrentUserDataModel.fromFirebaseUser(
        userCredential.user!,
      );
  } on FirebaseAuthException catch (e) {
    throw AppFirebaseException(e.code, e.message ?? 'Error de autenticación anónima.');
  } catch (e) {
    throw const UnknownException();
  }
}


}

final authRemoteDataSourceProvider = Provider<_AuthRemoteDataSource>(
  (ref) => _AuthRemoteDataSource(FirebaseAuth.instance, FirebaseFirestore.instance),
);
