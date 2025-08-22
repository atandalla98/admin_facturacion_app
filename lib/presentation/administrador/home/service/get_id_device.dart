
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

/// **Obtener el ID único del dispositivo**
Future<String> getDeviceId() async {
  final deviceInfo = DeviceInfoPlugin();
  String deviceId;

  try {
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceId = androidInfo.id; 
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor ?? "unknown_ios_device"; 
    } else {
      throw Exception("Plataforma no soportada");
    }
  } catch (e) {
    deviceId = "unknown_device_${DateTime.now().millisecondsSinceEpoch}";
  }

  return deviceId;
}