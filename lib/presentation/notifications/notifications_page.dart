import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../administrador/home/service/notification_riverpod.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({Key? key, required}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresaId = ref.watch(selectedEmpresaProvider) ?? '';
    if (empresaId.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text('No se ha seleccionado ninguna empresa.'),
        ),
      );
    }

    final notificationsAsync = ref.watch(notificationsProvider(empresaId));

    return CommonPageScaffold(
      title: 'Notificaciones',
      child: notificationsAsync.when(
        data: (notifications) {
          if (notifications.isEmpty) {
            return const Center(
              child: Text('No tienes notificaciones.'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(6),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return NotificationCard(
                title: notification['facturaId'] ?? 'Sin título',
                message: notification['message'] ?? 'Sin mensaje',
                timestamp:
                    notification['timestamp']?.toDate() ?? DateTime.now(),
                icon: Icons.notifications, // Cambiar el icono si es necesario
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final DateTime timestamp;
  final IconData icon;

  const NotificationCard({
    Key? key,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(timestamp);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 3),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.mochiyPopOne(fontSize: 14),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style:
                  GoogleFonts.openSans(fontSize: 14, color: Colors.grey[700]),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              formattedDate,
              style: GoogleFonts.openSans(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            // Acción adicional, como navegar a una página de detalles
          },
        ),
      ),
    );
  }
}
