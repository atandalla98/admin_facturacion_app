// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:tipti/core/flavors/flavors_config.dart';

// class SecureStore {
//   final secureStore = const FlutterSecureStorage();

//   Future<String?> getToken(String key) async {
//     final token = await secureStore.read(key: key);
//     Flavor.token = token;
//     return token;
//   }

//   Future<void> setToken(String data) async {
//     await secureStore.write(key: 'jwt', value: "JWT $data");
//     await getToken('jwt');
//   }

//   Future<bool?> containsToken() async {
//     try {
//       final containsToken = await secureStore.containsKey(key: 'jwt');
//       String? token;
//       if (containsToken) {
//         token = await getToken('jwt');
//       }
//       return containsToken && token!.isNotEmpty;
//     } catch (_) {
//       return false;
//     }
//   }
// }
