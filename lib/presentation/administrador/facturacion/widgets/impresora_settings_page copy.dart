// import 'dart:async';

// import 'package:admin_facturacion_app/core/core.dart';
// import 'package:admin_facturacion_app/permissions/permissions.dart';
// import 'package:admin_facturacion_app/permissions/provider/permissions_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:bluetooth_print_plus/bluetooth_print_plus.dart';
// import 'package:flutter/services.dart';

// import 'command_tool.dart';
// import 'function_page.dart';

// class ImpresoraSettingsPage extends ConsumerWidget {
//   const ImpresoraSettingsPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final bluetoothState = ref.watch(bluetoothProvider);
//     final bluetoothController = ref.read(bluetoothProvider.notifier);

//     return CommonPageScaffold(
//       title: 'Impresora',
//       floatingActionButton: bluetoothState.isBluetoothOn
//           ? FloatingActionButton(
//               onPressed: bluetoothState.isScanning
//                   ? bluetoothController.stopScan
//                   : bluetoothController.startScan,
//               backgroundColor:
//                   bluetoothState.isScanning ? Colors.red : Colors.green,
//               child:
//                   Icon(bluetoothState.isScanning ? Icons.stop : Icons.search),
//             )
//           : null,
//       child: bluetoothState.isBluetoothOn
//           ? Column(
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: bluetoothState.scanResults.length,
//                     itemBuilder: (context, index) {
//                       final device = bluetoothState.scanResults[index];
//                       final isConnected =
//                           bluetoothState.connectedDevice?.address ==
//                               device.address;

//                       return Card(
//                         margin: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 8),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: ListTile(
//                           leading: Icon(
//                             isConnected
//                                 ? Icons.bluetooth_connected
//                                 : Icons.bluetooth,
//                             color: isConnected ? Colors.green : Colors.grey,
//                           ),
//                           title: Text(
//                             device.name ?? 'Unknown',
//                             style: TextStyle(
//                                 fontWeight: isConnected
//                                     ? FontWeight.bold
//                                     : FontWeight.normal),
//                           ),
//                           subtitle: Text(device.address),
//                           trailing: ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor:
//                                   isConnected ? Colors.red : Colors.blue,
//                             ),
//                             onPressed: isConnected
//                                 ? bluetoothController.disconnectDevice
//                                 : () =>
//                                     bluetoothController.connectDevice(device),
//                             child: Text(isConnected ? 'Disconnect' : 'Connect'),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 if (bluetoothState.connectedDevice != null)
//                   _buildPrintSection(bluetoothState.connectedDevice!, context),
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

// Widget _buildPrintSection(BluetoothDevice device, BuildContext context) {
//   return Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: const Color(0xFF1E1E1E), // Fondo oscuro para el tema
//       borderRadius: const BorderRadius.only(
//         topLeft: Radius.circular(20),
//         topRight: Radius.circular(20),
//       ),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           blurRadius: 8,
//           spreadRadius: 2,
//         ),
//       ],
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Connected to: ${device.name}",
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           "Address: ${device.address}",
//           style: const TextStyle(
//             fontSize: 14,
//             color: Colors.grey,
//           ),
//         ),
//         const SizedBox(height: 16),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _buildActionButton(
//               icon: Icons.print,
//               label: "Imprimir",
//               onPressed: () async {
//                 final cmd = await CommandTool.tscSelfTestCmd();
//                 await BluetoothPrintPlus.write(cmd);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Print command sent!')),
//                 );
//               },
//             ),
//             _buildActionButton(
//               icon: Icons.settings,
//               label: "Prueba",
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => FunctionPage(device)),
//                 );
//               },
//             ),
//             _buildActionButton(
//               icon: Icons.info_outline,
//               label: "Desconectar",
//               onPressed: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Device information displayed.')),
//                 );
//               },
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }

// Widget _buildActionButton({
//   required IconData icon,
//   required String label,
//   required VoidCallback onPressed,
// }) {
//   return Column(
//     children: [
//       IconButton(
//         onPressed: onPressed,
//         icon: Icon(icon, color: Colors.blueAccent),
//         iconSize: 32,
//       ),
//       Text(
//         label,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 12,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     ],
//   );
// }
// }


// class BluetoothState {
//   final List<BluetoothDevice> scanResults;
//   final BluetoothDevice? connectedDevice;
//   final bool isScanning;
//   final bool isBluetoothOn;

//   BluetoothState({
//     this.scanResults = const [],
//     this.connectedDevice,
//     this.isScanning = false,
//     this.isBluetoothOn = false,
//   });

//   BluetoothState copyWith({
//     List<BluetoothDevice>? scanResults,
//     BluetoothDevice? connectedDevice,
//     bool? isScanning,
//     bool? isBluetoothOn,
//   }) {
//     return BluetoothState(
//       scanResults: scanResults ?? this.scanResults,
//       connectedDevice: connectedDevice ?? this.connectedDevice,
//       isScanning: isScanning ?? this.isScanning,
//       isBluetoothOn: isBluetoothOn ?? this.isBluetoothOn,
//     );
//   }
// }

// class BluetoothController extends StateNotifier<BluetoothState> {
//   BluetoothController() : super(BluetoothState()) {
//     _initialize();
//   }

//   late StreamSubscription<bool> _isScanningSubscription;
//   late StreamSubscription<BlueState> _blueStateSubscription;
//   late StreamSubscription<ConnectState> _connectStateSubscription;
//   late StreamSubscription<List<BluetoothDevice>> _scanResultsSubscription;

//   void _initialize() {
//     _scanResultsSubscription = BluetoothPrintPlus.scanResults.listen((devices) {
//       state = state.copyWith(scanResults: devices);
//     });

//     _isScanningSubscription =
//         BluetoothPrintPlus.isScanning.listen((isScanning) {
//       state = state.copyWith(isScanning: isScanning);
//     });

//     _blueStateSubscription = BluetoothPrintPlus.blueState.listen((blueState) {
//       state = state.copyWith(isBluetoothOn: blueState == BlueState.blueOn);
//     });

//     _connectStateSubscription =
//         BluetoothPrintPlus.connectState.listen((connectState) {
//       if (connectState == ConnectState.connected) {
//         // Mantén el dispositivo conectado en el estado.
//         final connectedDevice = state.connectedDevice;
//         if (connectedDevice != null) {
//           state = state.copyWith(connectedDevice: connectedDevice);
//         }
//       } else if (connectState == ConnectState.disconnected) {
//         // Actualiza el estado al desconectar.
//         state = state.copyWith(connectedDevice: null);
//       }
//     });
//   }

//   void startScan() async {
//     try {
//       await BluetoothPrintPlus.startScan(timeout: const Duration(seconds: 10));
//     } catch (e) {
//       print('Error during scanning: $e');
//     }
//   }

//   void stopScan() async {
//     try {
//       await BluetoothPrintPlus.stopScan();
//     } catch (e) {
//       print('Error stopping scan: $e');
//     }
//   }

//   Future<void> connectDevice(BluetoothDevice device) async {
//     try {
//       state = state.copyWith(connectedDevice: device);
//       await BluetoothPrintPlus.connect(device);
//     } catch (e) {
//       print('Error connecting to device: $e');
//     }
//   }

//   Future<void> disconnectDevice() async {
//     try {
//       await BluetoothPrintPlus.disconnect();
//       // No actualices el estado aquí; espera a que el flujo de `ConnectState` lo confirme.
//     } catch (e) {
//       print('Error disconnecting device: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _isScanningSubscription.cancel();
//     _blueStateSubscription.cancel();
//     _connectStateSubscription.cancel();
//     _scanResultsSubscription.cancel();
//     super.dispose();
//   }
// }

// final bluetoothProvider =
//     StateNotifierProvider<BluetoothController, BluetoothState>(
//   (ref) => BluetoothController(),
// );
