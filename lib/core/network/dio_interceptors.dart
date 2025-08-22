// import 'package:dio/dio.dart';
// import 'package:fk_user_agent/fk_user_agent.dart';
// import 'package:flutter/cupertino.dart';

// import '../flavors/flavors_config.dart';
// import '../network/secure_store.dart';

// class Network with SecureStore {
//   Dio dio = Dio()
//     ..options.baseUrl = Flavor.server
//     ..options.headers['x-tipti'] = 'b5ae9f4b2dbd8975ad26052d9fd596beb02a9291';

//   Dio dioWithInterceptors() {
//     /// ** handle userAgent in case of connection lost;
//     String? userAgent;
//     try {
//       userAgent = FkUserAgent.userAgent;
//     } catch (err) {
//       debugPrint("USER_AGENT_ERROR: $err");
//       FkUserAgent.init().catchError((err) => err?.toString());
//     }
//     Dio dio = Dio();
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           options.headers['app-source'] = 'client-mobile-app';
//           options.headers['Authorization'] = Flavor.token;
//           if (userAgent != null) options.headers['user-agent'] = userAgent;
//           options.headers['app-version'] = Flavor.projectVersion;
//           options.baseUrl = Flavor.server;
//           return handler.next(options);
//         },
//       ),
//     );
//     return dio;
//   }
// }
