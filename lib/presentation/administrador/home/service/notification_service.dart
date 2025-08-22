import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationService {
  final FirebaseFirestore _firestore;

  NotificationService(this._firestore);

Stream<List<Map<String, dynamic>>> getNotifications(String empresaId) {
  return _firestore
      .collection('notificaciones')
      .where('empresaId', isEqualTo: empresaId) // Filtrar por empresaId
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
}

}
