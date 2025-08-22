import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notification_service.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(FirebaseFirestore.instance);
});

final notificationsProvider = StreamProvider.family<List<Map<String, dynamic>>, String>((ref, empresaId) {
  if (empresaId.isEmpty) return const Stream.empty();
  final notificationService = ref.watch(notificationServiceProvider);
  return notificationService.getNotifications(empresaId);
});



final notificationCountProvider = Provider.family<int, String>((ref, empresaId) {
  final notificationsAsync = ref.watch(notificationsProvider(empresaId));
  return notificationsAsync.maybeWhen(
    data: (notifications) => notifications.length,
    orElse: () => 0,
  );
});
