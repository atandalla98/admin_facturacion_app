import 'package:admin_facturacion_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/core.dart';
import 'domain/domain.dart';
import 'permissions/permissions.dart';
import 'printer_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final container = ProviderContainer();
  container
      .read(printerProviderMain.notifier); // Inicia la conexión automáticamente

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    ref.read(permissionsProvider.notifier).checkPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appStateProvider.notifier).state = state;
    if (state == AppLifecycleState.resumed) {
      ref.read(permissionsProvider.notifier).checkPermissions();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final appRouter = ref.watch(AppRouter.config);

    final AppTheme appTheme = ref.watch(themeNotifierProvider);
    return MaterialApp.router(
      theme: appTheme.getTheme(context),
      title: "Admin Facturacion App",
      routerConfig: appRouter,
      builder: (context, child) {
        final notification = ref.watch(notificationUseCaseProvider);
        notification.onDeviceTokenRefresh().listen((token) {
          debugPrint('Device Token Refreshed: $token');
          ref
              .read(
                notificationUseCaseProvider,
              )
              .registerCurrentUserDeviceToken();
        });

        notification.onMessageWhenBackground().listen((message) {
          debugPrint('Message Received background: ${message.toString()}');
          AppRouter.go(context, RouterNames.facturasPage);
        });

        notification
            .onReceiveMessageWhenOpened()
            .distinct((prev, next) => prev.hashCode == next.hashCode)
            .listen(
          (message) {
            debugPrint('Message Received: ${message.toString()}');
            // ignore: use_build_context_synchronously
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                showCloseIcon: true,
                duration: const Duration(seconds: 15),
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(message.title),
                    Text(message.body),
                  ],
                ),
              ),
            );
          },
        );
        return child!;
      },
    );
  }
}

// class MyApp extends ConsumerWidget {
//   const MyApp({super.key});
  
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {

//     final appRouter = ref.watch(AppRouter.config);

//     final AppTheme appTheme = ref.watch( themeNotifierProvider ); 
//     return MaterialApp.router(
//       theme: appTheme.getTheme(context),
//       title: "Admin Facturacion App",  
//       routerConfig: appRouter,
//       builder: (context, child) {
//         final notification = ref.watch(notificationUseCaseProvider);
//         notification.onDeviceTokenRefresh().listen((token) {
//           debugPrint('Device Token Refreshed: $token');
//           ref.read(notificationUseCaseProvider,).registerCurrentUserDeviceToken();
//         });

//         notification.onMessageWhenBackground().listen((message) {
//           debugPrint('Message Received background: ${message.toString()}');
//         });
   
//         notification.onReceiveMessageWhenOpened()
//             .distinct((prev, next) => prev.hashCode == next.hashCode)
//             .listen(
//           (message) { 
//             debugPrint('Message Received: ${message.toString()}');
//             // ignore: use_build_context_synchronously
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 showCloseIcon: true,
//                 duration: const Duration(seconds: 15),
//                 content: 
//                   Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(message.title),
//                     Text(message.body),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//         return child!;
//       },
//     );
//   }
// }