
import 'package:admin_facturacion_app/core/design/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../data/data.dart';

Widget buildQrView(BuildContext context, SucursalPuntoEmisionDataModel punto) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Usa el siguiente código QR para iniciar sesión:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 16),
            QrImageView(
              data: punto.uid, // Cambia por el código real
              version: QrVersions.auto,
              size: 150.0,
              dataModuleStyle: const QrDataModuleStyle(color: Colors.green),
              // ignore: deprecated_member_use
              foregroundColor: Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              'O usa el código manual: ${punto.uid}', // Código manual
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      ElevatedButton.icon(
        onPressed: () {
          Clipboard.setData(ClipboardData(text: punto.uid));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Código copiado al portapapeles!')),
          );
        },
        icon: const Icon(Icons.copy),
        label: Text(
          'Copiar Código',
          style:
              TextStyle(fontSize: 12, color: context.theme.colorScheme.primary),
        ),
      ),
    ],
  );
}



Widget buildOnlyQrView(BuildContext context, SucursalPuntoEmisionDataModel punto) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
      
            QrImageView(
              data: punto.uid, // Cambia por el código real
              version: QrVersions.auto,
              size: 80.0,
              dataModuleStyle: const QrDataModuleStyle(color: Colors.green),
              // ignore: deprecated_member_use
              foregroundColor: Colors.green,
            ),
          
          ],
        ),
      ),

    ],
  );
}
