// import 'package:admin_facturacion_app/core/common/common.dart';
// import 'package:admin_facturacion_app/permissions/provider/permissions_provider.dart';
// import 'package:admin_facturacion_app/presentation/shared/custom_snackbar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../permissions/permissions.dart';
// import '../state/bluetooth_state.dart';
// import 'permissions_bluetooth_card.dart';

// class ImpresoraSettingsPage extends ConsumerWidget {
//   const ImpresoraSettingsPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final bluetoothState = ref.watch(bluetoothProvider);
//     final bluetoothNotifier = ref.watch(bluetoothProvider.notifier);
    
//     final permissions = ref.watch(permissionsProvider);



//   // Reaccionar a cambios en permisos
//   if (!permissions.bluetoothGranted) {
//     return const PermissionsBluetoothCard();
//   } else if (permissions.bluetoothGranted && bluetoothState.devices.isEmpty) {
//     // Si los permisos están otorgados y la lista está vacía, inicia Bluetooth
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       bluetoothNotifier.fetchDevices();
//     });
//   }

//     return CommonPageScaffold(
//       title: "Gestión de Impresoras",
//       withPadding: false,
//       child: bluetoothState.isBluetoothOn
//           ? Stack(
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: bluetoothState.isConnected
//                           ? null
//                           : () async {
//                               showModalBottomSheet(
//                                 context: context,
//                                 builder: (context) {
//                                   return ListView(
//                                     children:
//                                         bluetoothState.devices.map((device) {
//                                       return ListTile(
//                                         title: Text(device.name ??
//                                             "Dispositivo sin nombre"),
//                                         subtitle: Text(
//                                           device.address ??
//                                               'Dirección desconocida',
//                                         ),
//                                         onTap: () {
//                                           bluetoothNotifier.state =
//                                               bluetoothNotifier.state.copyWith(
//                                             selectedDevice: device,
//                                           );
//                                           Navigator.pop(context);
//                                         },
//                                       );
//                                     }).toList(),
//                                   );
//                                 },
//                               );
//                             },
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 8),
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12, horizontal: 16),
//                         decoration: BoxDecoration(
//                           color: Theme.of(context)
//                               .cardColor, // Usa el color de tarjeta del tema
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: Theme.of(context)
//                                 .dividerColor, // Usa el color de divisor del tema
//                           ),
//                           boxShadow: [
//                             if (Theme.of(context).brightness ==
//                                 Brightness.light)
//                               BoxShadow(
//                                 color: Colors.grey.shade200,
//                                 blurRadius: 6,
//                                 spreadRadius: 2,
//                               ),
//                           ],
//                         ),
//                         child: Row(
//                           children: [
//                             // Ícono con fondo circular
//                             Container(
//                               height: 40,
//                               width: 40,
//                               decoration: BoxDecoration(
//                                 color: bluetoothState.selectedDevice == null
//                                     ? (Theme.of(context).brightness ==
//                                             Brightness.light
//                                         ? Colors.grey
//                                             .shade300 // Fondo gris claro en tema claro
//                                         : Colors.grey
//                                             .shade700) // Fondo gris oscuro en tema oscuro
//                                     : (Theme.of(context).brightness ==
//                                             Brightness.light
//                                         ? Colors.green
//                                             .shade100 // Fondo verde claro en tema claro
//                                         : Colors.green
//                                             .shade900), // Fondo verde oscuro en tema oscuro
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 Icons.print,
//                                 color: bluetoothState.selectedDevice == null
//                                     ? Colors
//                                         .grey // Ícono gris cuando no hay dispositivo seleccionado
//                                     : Colors
//                                         .green, // Ícono verde cuando hay dispositivo seleccionado
//                               ),
//                             ),
//                             const SizedBox(width: 16),
//                             // Texto principal
//                             Expanded(
//                               child: Text(
//                                 bluetoothState.selectedDevice == null
//                                     ? "Seleccionar impresora"
//                                     : bluetoothState.selectedDevice!.name ??
//                                         "Dispositivo sin nombre",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Theme.of(context)
//                                       .textTheme
//                                       .bodyLarge
//                                       ?.color,
//                                 ),
//                               ),
//                             ),
//                             // Ícono de acción (editar o desplegar)
//                             Icon(
//                               Icons.edit_outlined,
//                               color: Theme.of(context).iconTheme.color,
//                             ),
//                           ],
//                         ),
//                       ),
                    
//                     ),
//                   ],
//                 ),
//                 if (bluetoothState.selectedDevice != null)
//                   Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: Container(
//                       margin: EdgeInsets.all(0),
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//                       decoration: BoxDecoration(
//                         color: Colors.black54,
//                         borderRadius: BorderRadius.only(
//                             topLeft: Radius.circular(15),
//                             topRight: Radius.circular(15)),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "Detalles del dispositivo:",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold, fontSize: 16),
//                           ),
//                           SizedBox(height: 8),
//                           Text(
//                               "Nombre: ${bluetoothState.selectedDevice!.name}"),
//                           Text(
//                               "Dirección: ${bluetoothState.selectedDevice!.address}"),
//                           SizedBox(height: 16),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               _ActionButton(
//                                 icon: Icons.link,
//                                 label: "Conectar",
//                                 isLoading: bluetoothState.isConnecting,
//                                 isDisabled: bluetoothState.isConnected,
//                                 onPressed: () async {
//                                   if (!bluetoothState.isConnecting) {
//                                     final success =
//                                         await bluetoothNotifier.connect(
//                                             bluetoothState.selectedDevice!);
//                                     if (success) {
//                                       showSuccessMessage(
//                                           context, 'Conexión exitosa');
//                                     } else {
//                                       showErrorMessage(context,
//                                           'No pudimos conectarnos a tu impresora');
//                                     }
//                                   }
//                                 },
//                               ),
//                               _ActionButton(
//                                 icon: Icons.print,
//                                 label: "Imprimir",
//                                 isDisabled: !bluetoothState.isConnected,
//                                 onPressed: () {
//                                   // Aquí llama a tu lógica de impresión
//                                 },
//                               ),
//                               _ActionButton(
//                                 icon: Icons.link_off,
//                                 label: "Desconectar",
//                                 isDisabled: !bluetoothState.isConnected,
//                                 onPressed: () async {
//                                   await bluetoothNotifier.disconnect();

//                                   showErrorMessage(context, 'Desconectado');
//                                 },
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             )
//           : const Center(
//               child: Text(
//                 "Bluetooth is turned off\nPlease turn on Bluetooth...",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w700,
//                   fontSize: 16,
//                   color: Colors.red,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//     );
//   }
// }

// class _ActionButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool isLoading;
//   final bool isDisabled;
//   final VoidCallback? onPressed;

//   const _ActionButton({
//     required this.icon,
//     required this.label,
//     this.isLoading = false,
//     this.isDisabled = false,
//     this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         GestureDetector(
//           onTap: isDisabled || isLoading ? null : onPressed,
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 300),
//             curve: Curves.easeInOut,
//             height: 60,
//             width: 60,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: isDisabled
//                   ? Colors.grey.shade300
//                   : isLoading
//                       ? Colors.blue.shade200
//                       : Colors.blue,
//               boxShadow: [
//                 if (!isDisabled && !isLoading)
//                   BoxShadow(
//                     color: Colors.blue.shade300,
//                     blurRadius: 10,
//                     spreadRadius: 1,
//                   ),
//               ],
//             ),
//             child: Center(
//               child: isLoading
//                   ? SizedBox(
//                       height: 30,
//                       width: 30,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 3,
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           Colors.white,
//                         ),
//                       ),
//                     )
//                   : Icon(
//                       icon,
//                       size: 32,
//                       color: isDisabled ? Colors.grey.shade600 : Colors.white,
//                     ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//             color: isDisabled
//                 ? Colors.grey.shade600
//                 : Theme.of(context).colorScheme.primary,
//           ),
//         ),
//       ],
//     );
//   }
// }
