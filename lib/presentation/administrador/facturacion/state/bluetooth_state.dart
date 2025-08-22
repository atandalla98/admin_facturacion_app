// import 'package:blue_thermal_printer/blue_thermal_printer.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// final bluetoothProvider =
//     StateNotifierProvider<BluetoothNotifier, BluetoothState>((ref) {
//   return BluetoothNotifier();
// });

// class BluetoothNotifier extends StateNotifier<BluetoothState> {
//   BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;

//   BluetoothNotifier() : super(BluetoothState()) {
//     initBluetooth();
//   }

//   Future<BluetoothDevice?> getConnectedDevice() async {
//     if (state.isConnected && state.selectedDevice != null) {
//       return state.selectedDevice;
//     }
//     return null;
//   }

//   Future<void> initBluetooth() async {
//     await updateBluetoothOnState();
//     // Escucha los cambios de estado de Bluetooth
//     bluetooth.onStateChanged().listen((bluetoothState) async {
//       switch (bluetoothState) {
//         case BlueThermalPrinter.CONNECTED:
//           //connected = true;
//           // Obtén el dispositivo conectado actual y actualiza el estado
//           BluetoothDevice? connectedDevice = await getConnectedDevice();
//           state = state.copyWith(
//               isBluetoothOn: true,
//               isConnected: true,
//               selectedDevice: connectedDevice);
//           state = state.copyWith(
//             isBluetoothOn: true,
//             isConnected: true,
//           );
//           break;
//         case BlueThermalPrinter.DISCONNECTED:
//           state = state.copyWith(isConnected: false, selectedDevice: null);
//           break;
//         case BlueThermalPrinter.STATE_OFF:
//           state = state.copyWith(
//               isBluetoothOn: false, devices: [], isConnected: false);
//           break;
//         case BlueThermalPrinter.STATE_ON:
//           state = state.copyWith(isBluetoothOn: true, isConnected: false);
//           await fetchDevices();
//           break;
//         default:
//           break;
//       }
//     });


// // Comprueba si hay un dispositivo conectado al iniciar
//   bool? isConnected = await bluetooth.isConnected;
//   if (isConnected == true) {
//     List<BluetoothDevice> devices = await bluetooth.getBondedDevices();

//     for (BluetoothDevice device in devices) {
//       try {
//         // Intenta conectar al dispositivo para verificar su estado
//         await bluetooth.connect(device);
//         state = state.copyWith(
//           selectedDevice: device,
//           isConnected: true,
//         );
//         break; // Sale del bucle después de conectar con éxito
//       } catch (e) {
//         print("Error conectando con dispositivo ${device.name}: $e");
//       }
//     }
//   }
    
//   }

//   Future<void> updateBluetoothOnState() async {
//     try {
//       bool? isBluetoothEnabled = await bluetooth.isOn;
//       state = state.copyWith(isBluetoothOn: isBluetoothEnabled ?? false);
//       if (isBluetoothEnabled == true) {
//         await fetchDevices();
//       }
//     } catch (e) {
//       // Manejar el error, por ejemplo, reseteando el estado del dispositivo seleccionado
//       state = state.copyWith(
//         isConnected: false,
//         selectedDevice: null,
//         devices: [],
//       );
//       print("Error al actualizar el estado de Bluetooth: $e");
//     }
//   }

//   Future<void> checkActualBluetoothConnection() async {
//     bool? isBluetoothEnabled = await bluetooth.isOn;
//     bool? isConnected = await bluetooth.isConnected;

//     state = state.copyWith(
//       isBluetoothOn: isBluetoothEnabled ?? false,
//       isConnected: isConnected,
//     );

//     if (isBluetoothEnabled == true) {
//       await fetchDevices();
//     }
//   }

//   Future<void> fetchDevices() async {
//     try {
//       List<BluetoothDevice> devices = await bluetooth.getBondedDevices();
//       bool isSelectedDeviceAvailable = devices
//           .any((device) => device.address == state.selectedDevice?.address);

//       if (!isSelectedDeviceAvailable) {
//         state = state.copyWith(selectedDevice: null);
//       }

//       state = state.copyWith(devices: devices);
//     } catch (e) {
//       print("Error al obtener dispositivos Bluetooth: $e");
//     }
//   }

//   Future<bool> connect(BluetoothDevice device) async {
//     state = state.copyWith(isConnecting: true);
//     try {
//       await bluetooth.connect(device);
//       state = state.copyWith(
//           selectedDevice: device, isConnected: true, isConnecting: false);
//       // Actualizar dispositivos después de conectar
//       await fetchDevices();
//       return true; // Indica éxito
//     } catch (e) {
//       state = state.copyWith(isConnected: false, isConnecting: false);
//       print("Error al conectar: $e");
//       return false; // Indica error
//     }
//   }

//   Future<void> disconnect() async {
//     state = state.copyWith(isConnecting: true);
//     try {
//       await bluetooth.disconnect();
//       state = state.copyWith(
//           isConnected: false,
//           selectedDevice: null,
//           isConnecting: false,
//           isBluetoothOn: true);
//     } catch (e) {
//       state = state.copyWith(isConnecting: false);
//     }
//   }
// }

// class BluetoothState {
//   final List<BluetoothDevice> devices;
//   final BluetoothDevice? selectedDevice;
//   final bool isConnected;
//   final bool isBluetoothOn; // Nuevo estado para Bluetooth encendido/apagado
//   final bool isConnecting;
//   final bool isFetching;

//   BluetoothState({
//     this.devices = const [],
//     this.selectedDevice,
//     this.isConnected = false,
//     this.isBluetoothOn = false, // Inicialmente falso
//     this.isConnecting = false,
//     this.isFetching = false,
//   });

//   BluetoothState copyWith({
//     List<BluetoothDevice>? devices,
//     BluetoothDevice? selectedDevice,
//     bool? isConnected,
//     bool? isBluetoothOn,
//     bool? isConnecting,
//     bool? isFetching,
//   }) {
//     return BluetoothState(
//       devices: devices ?? this.devices,
//       selectedDevice: selectedDevice ?? this.selectedDevice,
//       isConnected: isConnected ?? this.isConnected,
//       isBluetoothOn: isBluetoothOn ?? this.isBluetoothOn,
//       isConnecting: isConnecting ?? this.isConnecting,
//       isFetching: isFetching ?? this.isFetching,
//     );
//   }
// }
