import 'package:admin_facturacion_app/core/common/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../permissions/permissions.dart';

class PermissionsBluetoothCard extends ConsumerWidget {
  const PermissionsBluetoothCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return CommonPageScaffold(
      title: 'Impresora Bluetooth',
        child: Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/setting_icon.png',
              height: 80,
            ),
            const SizedBox(height: 16),
            const Text(
              textAlign: TextAlign.center,
              'Quieres utilizar una impresora bluetooth?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Para hacerlo, debes habilitar a ZeroApp los permisos para conectarse al bluetooth de tu dispositivo.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 18),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Acción para configurar impresora
                      ref
                          .read(permissionsProvider.notifier)
                          .requestBluetoothScanAccess();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Habilitar permisos',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}


// Padding(
//       padding: const EdgeInsets.all(30.0),
//       child: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Image.asset(
//               'assets/images/setting_icon.png',
//               height: 80,
//             ),
//             SizedBox(height: 16),
//             Text(
//               textAlign: TextAlign.center,
//               'Quieres utilizar una impresora bluetooth?',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Para hacerlo, debes habilitar a ZeroApp los permisos para conectarse al bluetooth de tu dispositivo.',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey[500],
//               ),
//             ),
//             SizedBox(height: 18),
//             Column(
//               children: [
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       // Acción para configurar impresora
//                       ref.read(permissionsProvider.notifier).requestBluetoothScanAccess();
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black87,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: Text(
//                       'Habilitar permisos',
//                       style: TextStyle(color: Colors.white, fontSize: 14),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     )