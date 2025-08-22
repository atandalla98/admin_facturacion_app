// import 'package:admin_facturacion_app/presentation/administrador/home/home_admin_screen_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../core/core.dart';
// import '../../../domain/domain.dart';
// import '../../facturacion/facturacion_success.dart';
// import '../../facturacion/home_facturacion.dart';

// import '../../presentation.dart';
// import '../../shared/shared.dart';
// import '../clientes/state/cliente_state.dart';
// import '../empresa/state/empresa_state.dart';
// import '../profile/state/profile_state.dart';

// import '../settingsSRI/providers/tipo_ambiente_state.dart';
// import '../settingsSRI/providers/tipo_codigo_numerico_state.dart';
// import '../settingsSRI/providers/tipo_emision_state.dart';
// import '../sucursal/state/sucursal_state.dart';
// import 'cache/empresa_shared_preferences.dart';
// import 'empresa_sucursal/empresa_seleccion_page.dart';
// import 'empresa_sucursal/puntos_emision_seleccion_page.dart';
// import 'empresa_sucursal/sucursal_seleccion_page.dart';
// import 'home_error_user.dart';
// import 'home_page_pos.dart';
// import 'splash_screen.dart';
// import 'splash_screen_success.dart';
// import 'state/home_state.dart';
// import 'state/productos_state.dart';
// import 'widgets/home_welcome_card.dart';

// class HomePage extends ConsumerStatefulWidget {
//   HomePage({super.key});

//   final ScrollController scrollController = ScrollController();

//   @override
//   ConsumerState<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends ConsumerState<HomePage> {
//   bool noEmpresasRegistradas = false; // Variable para controlar el estado
//   late PersistentTabController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _initializeSelections(); // Nueva función para inicializar seleccionados
//     _hideKeyboardOnInit();

//     _controller = PersistentTabController(
//         initialIndex: 2); // Elemento central por defecto
//   }

//   List<Widget> _buildScreens(AppUser currentUser) {
//     return [
//       const HomeAdminScreenPage(),
//       const FacturasPage(),
//       const HomeFacturacion(),
//       const ProductosPage(),
//       const SettingsPage(),
//     ];
//   }

//   List<PersistentBottomNavBarItem> _navBarsItems() {
//     return [
//       PersistentBottomNavBarItem(
//         routeAndNavigatorSettings: const RouteAndNavigatorSettings(),
//         icon: const Icon(Icons.home),
//         textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
//         title: ("Inicio"),
//         opacity: 0.9,
//         activeColorPrimary: const Color.fromARGB(255, 49, 123, 201),
//         inactiveColorPrimary: Colors.grey,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.bar_chart),
//         title: ("Facturas"),
//         textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
//         activeColorPrimary: const Color.fromARGB(255, 49, 123, 201),
//         inactiveColorPrimary: Colors.grey,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(
//           Icons.receipt_long,
//         ),
//         title: ("POS"),
//         textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
//         activeColorPrimary: const Color.fromARGB(255, 49, 123, 201),
//         inactiveColorPrimary: Colors.grey,
//         iconSize: 36, // Tamaño del icono más grande
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.shopping_cart),
//         title: ("Productos"),
//         activeColorPrimary: const Color.fromARGB(255, 49, 123, 201),
//         inactiveColorPrimary: Colors.grey,
//       ),
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.settings),
//         title: ("Ajustes"),
//         activeColorPrimary: const Color.fromARGB(255, 49, 123, 201),
//         inactiveColorPrimary: Colors.grey,
//       ),
//     ];
//   }

//   void showWelcomeDrawer(BuildContext context, String userName) {
//     showDialog(
//       context: context,
//       barrierDismissible: true, // Permite cerrar el diálogo al presionar fuera
//       builder: (BuildContext context) {
//         return WelcomeDialog(
//           userName: userName,
//           icon: Icons.account_circle_rounded,
//         );
//       },
//     );
//   }

//   Future<void> _initializeSelections() async {
//     final prefs = await SharedPreferences.getInstance();
    

//     final empresa = await EmpresaSharedPreferences.loadEmpresa();
//     if (empresa != null) {
//       ref.read(empresaProvider.notifier).state = empresa;
//     }

//     // final empresaId = prefs.getString('selectedEmpresaId');
//     // final sucursalId = prefs.getString('selectedSucursalId');
//     // final puntoEmisionId = prefs.getString('selectedPuntoEmisionId');
//     // final modoApp = prefs.getString('modoApp');
//     // final codigoAutorizacion = prefs.getString('codigoAutorizacion');

//     // ref.read(modoAppProvider.notifier).state = empresa?.modoApp ?? '';
//     // ref.read(codigoAutorizacionPosProvider.notifier).state = codigoAutorizacion;

//     if (empresa?.idEmpresa != null) {
//       ref.read(selectedEmpresaProvider.notifier).state = empresa?.idEmpresa;
//       if (empresa?.idSucursal != null) {
//         ref.read(selectedSucursalProvider.notifier).state = empresa?.idSucursal;
//         if (empresa?.idPuntoEmision != null) {
//           ref.read(selectedPuntoEmisionProvider.notifier).state =
//               empresa?.idPuntoEmision;
//         } else {
//           await _checkAndSelectPuntoEmision(empresa?.idSucursal ?? '');
//         }
//       } else {
//         await _checkAndSelectSucursal(empresa?.idEmpresa ?? '');
//       }
//     } else {
//       await _checkAndSelectEmpresa();
//     }
//   }

//   // Método para ocultar el teclado en el inicio
//   void _hideKeyboardOnInit() {
//     SystemChannels.textInput.invokeMethod('TextInput.hide');
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isNewSplashScreenVisible = ref.watch(splashScreenStateProvider);
//     // Mostrar el nuevo SplashScreen si está activado
//     if (isNewSplashScreenVisible) {
//       return SplashScreenSuccess(
//         onComplete: () {
//           ref.read(splashScreenStateProvider.notifier).state =
//               false; // Volver al estado inicial
//         },
//       );
//     }

//     // Verificar el estado combinado de los providers
//     final empresaInfo = ref.watch(empresaProvider);
//     // **Si aún no se ha cargado la información de la empresa, mostrar pantalla de carga**
//   if (empresaInfo == null) {
//     return const CommonPageScaffold(
//       title: 'Cargando...',
//       child: SplashScreen(),
//     );
//   }

//     final tipoAmbienteState = ref.watch(tipoAmbienteProvider);
//     final tipoEmisionState = ref.watch(tipoEmisionProvider);
//     final selectedCodigoNumerico = ref.watch(selectedCodigoNumericoProvider);

//     // Mostrar un SplashScreen mientras los datos están cargando
//     // if (tipoAmbienteState.isLoading || tipoEmisionState.isLoading) {
//     //   return const SplashScreen(); // Pantalla de carga
//     // }

//     // Manejar errores de los providers
//     if (tipoAmbienteState.hasError || tipoEmisionState.hasError) {
//       return CommonPageScaffold(
//         title: 'Error',
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error_outline, size: 50, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Ocurrió un error al cargar los datos. Intente nuevamente.',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.bodyMedium,
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () {
//                   // Invalidar los providers para forzar una recarga
//                   ref.invalidate(tipoAmbienteProvider);
//                   ref.invalidate(tipoEmisionProvider);
//                 },
//                 child: const Text('Reintentar'),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     // Muestra la pantalla de admin si el rol es 'Admin'

//     final currentUserAsync = ref.watch(currentUserStateProvider);
//     // final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
//     // final selectedSucursalId = ref.watch(selectedSucursalProvider);
//     // final selectedPuntoEmisionId = ref.watch(selectedPuntoEmisionProvider);

//     final clientes = ref.watch(clientesStateProvider(empresaInfo.idEmpresa ?? ''));
//     final isProfileComplete = ref.watch(profileCompletionProvider);

//     final splashDelay = ref.watch(splashDelayProvider);

//     // final productos = ref.watch(productoNotifierProvider);
//     final productos = ref.watch(productosApiProvider);
//     // Si todavía está cargando o el retraso artificial está activo
//     if (currentUserAsync.isLoading || clientes.isLoading || splashDelay || productos.isNotEmpty) {
//       // Configurar un retraso para ocultar el SplashScreen después de 2 segundos
//       Future.delayed(const Duration(seconds: 2), () {
//         if (!currentUserAsync.isLoading && !clientes.isLoading) {
//           ref.read(splashDelayProvider.notifier).state = false;
//         }
//       });

//       return const CommonPageScaffold(
//         title: 'Cargando...',
//         child: SplashScreen(),
//       );
//     }

//     // if (!currentUserAsync.hasValue || currentUserAsync.hasError) {
//     //   return const HomeErrorUser();
//     // }

//     if (!currentUserAsync.hasValue || currentUserAsync.hasError) {
//       return const HomeErrorUser();
//     }

//     final currentUser = currentUserAsync.value!;

//     /// Cliente
//     if (currentUser.idRol == 'Anonimo' ) {
//       return const HomeFacturacion();
//     }

//     final bool userHasCompleteProfile =    
//         (currentUser.firstName != null && currentUser.firstName!.isNotEmpty) &&
//             (currentUser.lastName != null) &&
//             (currentUser.cedulaRuc != null);

//     if (!userHasCompleteProfile &&
//         !isProfileComplete &&
//         currentUser.idRol != 'Anonimo') {
//       return CompleteProfilePage(
//           idUsuario: currentUser.uid, currentUser: currentUser);
//     }

//     // Verificar y redirigir correctamente según los valores actuales
//     if (empresaInfo.idEmpresa == null) {
//       return EmpresaSelectionPage(onEmpresaSelected: _setSelectedEmpresa);
//     }

//     if (empresaInfo.idSucursal == null) {
//       final sucursales = ref
//           .watch(sucursalesByEmpresaStateProvider(empresaInfo.idEmpresa ))
//           .maybeWhen(
//             data: (sucursales) => sucursales,
//             orElse: () => [],
//           );

//       // Solo muestra SucursalSelectionPage si hay sucursales disponibles
//       if (sucursales.isNotEmpty) {
//         return SucursalSelectionPage(
//           onSucursalSelected: _setSelectedSucursal,
//           empresaId: empresaInfo.idEmpresa,
//         );
//       } else {
//         // Si no hay sucursales, muestra EmpresaSelectionPage
//         return EmpresaSelectionPage(onEmpresaSelected: _setSelectedEmpresa);
//       }
//     }

//     if (empresaInfo.idPuntoEmision == null) {
//       return PuntoEmisionSelectionPage(
//         onPuntoEmisionSelected: _setSelectedPuntoEmision,
//         sucursalId: empresaInfo.idEmpresa,
//       );
//     }

//     // Mostrar la página principal

//     return PersistentTabView(
//       context,
//       controller: _controller,
//       screens: _buildScreens(currentUser),
//       items: _navBarsItems(),
//       confineToSafeArea: true,

//       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
//       backgroundColor:
//           context.theme.cardColor, // Fondo de la barra de navegación
//       handleAndroidBackButtonPress: true,
//       resizeToAvoidBottomInset: true,
//       stateManagement: true,
//       navBarHeight: kBottomNavigationBarHeight * 1.35,
//       hideNavigationBarWhenKeyboardAppears: true,

//       decoration: NavBarDecoration(
//         borderRadius: BorderRadius.circular(10.0),
//         colorBehindNavBar: context.theme.cardColor,
//       ),

//       navBarStyle: NavBarStyle.style14, // Estilo personalizado
//     );
//   }

//   Future<void> _checkAndSelectEmpresa() async {
//     final empresas = await ref.read(empresasByUserStateProvider.future);

//     if (empresas.isEmpty) {
//       setState(() {
//         noEmpresasRegistradas = true; // No hay empresas registradas
//       });
//       return;
//     }

//     if (empresas.length == 1) {
//       final empresaId = empresas.first.uid;
//       await _setSelectedEmpresa(
//           empresaId); // Seleccionar automáticamente si hay una empresa
//     } else {
//       ref.read(selectedEmpresaProvider.notifier).state =
//           null; // Solicitar selección manual
//     }
//   }

//   Future<void> _setSelectedEmpresa(String empresaId) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('selectedEmpresaId', empresaId);
//     ref.read(selectedEmpresaProvider.notifier).state = empresaId;

//     // Verificar si la empresa tiene sucursales antes de redirigir
//     final hasSucursales = await _checkAndSelectSucursal(empresaId);
//     if (!hasSucursales) {
//       // Limpiar la selección de empresa si no hay sucursales
//       ref.read(selectedEmpresaProvider.notifier).state = null;
//       prefs.remove('selectedEmpresaId');
//       // Muestra EmpresaSelectionPage nuevamente para seleccionar otra empresa
//     }
//   }

//   Future<bool> _checkAndSelectSucursal(String empresaId) async {
//     final sucursales =
//         await ref.read(sucursalesByEmpresaStateProvider(empresaId).future);

//     if (sucursales.isNotEmpty) {
//       if (sucursales.length == 1) {
//         final sucursalId = sucursales.first.uid;
//         await _setSelectedSucursal(sucursalId);
//       } else {
//         ref.read(selectedSucursalProvider.notifier).state = null;
//       }
//       return true;
//     } else {
//       ref.read(selectedSucursalProvider.notifier).state = null;
//       return false;
//     }
//   }

//   Future<void> _setSelectedSucursal(String sucursalId) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('selectedSucursalId', sucursalId);
//     ref.read(selectedSucursalProvider.notifier).state = sucursalId;

//     // Verificar si la empresa tiene sucursales antes de redirigir
//     final hasSucursales = await _checkAndSelectPuntoEmision(sucursalId);
//     if (!hasSucursales) {
//       // Limpiar la selección de empresa si no hay sucursales
//       ref.read(selectedSucursalProvider.notifier).state = null;
//       prefs.remove('selectedSucursalId');
//       // Muestra EmpresaSelectionPage nuevamente para seleccionar otra empresa
//     }
//   }

//   Future<bool> _checkAndSelectPuntoEmision(String sucursalId) async {
//     final puntosEmisionAsync =
//         await ref.read(puntosEmisionBySucursalProvider(sucursalId).future);
//     if (puntosEmisionAsync.isNotEmpty) {
//       if (puntosEmisionAsync.length == 1) {
//         final puntoEmisionId = puntosEmisionAsync.first.uid;
//         final modoApp = puntosEmisionAsync.first.modoApp;
//         await _setSelectedPuntoEmision(puntoEmisionId);
//         await _setSelectedModoApp(modoApp);
//       } else {
//         ref.read(selectedPuntoEmisionProvider.notifier).state = null;
//       }
//       return true;
//     } else {
//       ref.read(selectedPuntoEmisionProvider.notifier).state = null;
//       return false;
//     }
//   }

//   Future<void> _setSelectedPuntoEmision(String puntoEmisionId) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('selectedPuntoEmisionId', puntoEmisionId);
//     ref.read(selectedPuntoEmisionProvider.notifier).state = puntoEmisionId;
//   }

//   Future<void> _setSelectedModoApp(String modoApp) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('modoApp', modoApp);
//     ref.read(modoAppProvider.notifier).state = modoApp;
//   }
// }

// final splashDelayProvider = StateProvider<bool>((ref) => true);
