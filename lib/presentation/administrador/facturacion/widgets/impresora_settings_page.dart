
// import 'package:admin_facturacion_app/permissions/provider/permissions_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../permissions/permissions.dart';
// import 'bluetooth_page.dart';
// import 'permissions_bluetooth_card.dart';

// class ImpresoraSettingsPage extends ConsumerWidget {
//     final String idFactura;
//   const ImpresoraSettingsPage({super.key, required this.idFactura});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final permissions = ref.watch(permissionsProvider);

//     if (!permissions.bluetoothGranted) {
//       // Mostrar el widget de permisos si no se han concedido
//       return const PermissionsBluetoothCard();
//     }

//     // Una vez que se concedan los permisos, carga el widget de Bluetooth
//     return BluetoothManagementPage(idFactura: idFactura ,);
//   }
// }
