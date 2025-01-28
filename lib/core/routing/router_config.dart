import 'package:admin_facturacion_app/presentation/administrador/combos/screens/promotion_create_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/combos/screens/promotion_list_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/home/home_modo_pos_page.dart';
import 'package:admin_facturacion_app/presentation/administrador/productos/pages/producto-impuesto-pages/menu_impuestos_page.dart';
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/screens/comprobante_electronico/comprobante_electronico_create_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/screens/forma_pago/forma_pago_create_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/screens/forma_pago/forma_pago_list_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/screens/tipo_ambiente/tipo_ambiente_create_screen.dart';
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/screens/tipo_ambiente/tipo_ambiente_list_screen.dart';
import 'package:admin_facturacion_app/presentation/presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/administrador/facturacion/pages/detalle_factura_page.dart';
import '../../presentation/administrador/home/home_page_pos.dart';
import '../../presentation/administrador/productos/pages/producto-impuesto-pages/producto_impuesto_page.dart';
import '../../presentation/administrador/productos/pages/producto-impuesto-pages/producto_impuestos_page.dart';
import '../../presentation/administrador/productos/pages/producto-impuesto-pages/sri_impuesto_page.dart';
import '../../presentation/administrador/productos/pages/producto-impuesto-pages/sri_impuestos_page.dart';
import '../../presentation/administrador/productos/pages/upload_productos_page.dart';
import '../../presentation/administrador/puntos_emision/pages/punto_emision_page.dart';
import '../../presentation/administrador/puntos_emision/pages/puntos_emision_list.dart';
import '../../presentation/administrador/settingsSRI/screens/menu_config_sri_screen.dart';
import '../../presentation/administrador/settingsSRI/screens/tipo_comprobante/tipo_comprobante_create_screen.dart';
import '../../presentation/administrador/settingsSRI/screens/tipo_comprobante/tipo_comprobante_list_screen.dart';
import '../../presentation/administrador/settingsSRI/screens/tipo_emision/tipo_emision_create_screen.dart';
import '../../presentation/administrador/settingsSRI/screens/tipo_emision/tipo_emision_list_screen.dart';
import '../../presentation/auth/pages/phone_login_page.dart';
import '../../presentation/facturacion/facturacion_detail_page.dart';
import '../../presentation/facturacion/facturacion_success.dart';

import '../../presentation/facturacion/home_facturacion.dart';
import 'auth_change_provider.dart';
import 'route_names.dart';

final routerConfig = Provider<GoRouter>(
  (ref) => GoRouter(
    redirect: (context, state) {
      final userState = ref.watch(routerAuthStateProvider);
      // final detalleUsuarioState = ref.watch(detalleUsuarioAuthStateProvider);

      final isAuthenticated = userState.value != null && userState.value!;

      final isAuthPath = state.fullPath?.startsWith('/auth') ?? false;
      final isPosQrLoginPath = state.fullPath?.startsWith('/pos-qr-login') ?? false;

      // Obtener dimensiones de la pantalla
      final mediaQuery = MediaQuery.of(context);
      final isMobile = mediaQuery.size.width < 600; // Considera dispositivos con ancho menor a 600px como móviles

      // Redirigir según dimensiones
      if (!isMobile && !isPosQrLoginPath && !isAuthenticated) {
        return '/auth/pos-qr-login'; // Ruta para dispositivos grandes
      } else if (!isAuthenticated && !isAuthPath) {
        return '/auth'; // Ruta de autenticación para dispositivos móviles
      }
      // if (!isAuthenticated && !isAuthPath) {
      //   return '/auth';
      // }
      // Si está autenticado, verificar idRol para redirigir según el rol
      // if (isAuthenticated && detalleUsuarioState.value != null) {
      //   final idRol = detalleUsuarioState.value!.idRol;

      //   if (idRol == 'User' && state.matchedLocation != '/modo-pos') {
      //     return '/modo-pos';
      //   } else if (idRol == 'Admin' && state.matchedLocation != '/') {
      //     return '/';
      //   }
      // }

      return null; // No hay redirección, continuar normalmente
    },

    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/auth',
        name: RouterNames.authPage.name,
        builder: (context, state) => const LoginPage(),
        routes: [
          GoRoute(
            path: 'register',
            name: RouterNames.registerPage.name,
            builder: (context, state) => const RegisterPage(),
          ),
          GoRoute(
            path: 'forgot-password',
            name: RouterNames.forgotPasswordPage.name,
            builder: (context, state) => ForgotPasswordPage(),
          ),
          GoRoute(
            path: 'login-phone',
            name: RouterNames.loginPhonePage.name,
            builder: (context, state) => const PhoneLoginPage(),
          ),
                   GoRoute(
            path: 'pos-qr-login',
            name: RouterNames.posQrPage.name,
            builder: (context, state) => const HomePagePos(),
          ),
        ],
      ),



      GoRoute(
        path: '/',
        name: RouterNames.homePage.name,
        builder: (context, state) => HomePage(),
        routes: [
          
          GoRoute(
            path: 'notificaciones',
            name: RouterNames.notificacionesPage.name,
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            path: 'facturacion',
            name: RouterNames.facturacionPage.name,
            builder: (context, state) => const HomeFacturacion(),
          ),
         
          GoRoute(
            path: 'modo-pos',
            name: RouterNames.homePageModoPos.name,
            builder: (context, state) => const HomeModoPosPage(),
          ),
         
          GoRoute(
            path: 'roles',
            name: RouterNames.usuarioRolesPage.name,
            builder: (context, state) => const RolesPage(),
          ),
          GoRoute(
            path: 'rol/:idRol',
            name: RouterNames.usuarioRolPage.name,
            builder: (context, state) => RolPage(
              idRol: state.pathParameters['idRol']!,
            ),
          ),

          GoRoute(
            path: 'profile/:userId',
            name: RouterNames.userProfilePage.name,
            builder: (context, state) => UserProfilePage(
              userId: state.pathParameters['userId']!,
            ),
          ),
          GoRoute(
            path: 'usuarios',
            name: RouterNames.usuariosPage.name,
            builder: (context, state) => const UsuariosPage(),
          ),
          GoRoute(
            path: 'usuario/:idUsuario',
            name: RouterNames.usuarioPage.name,
            builder: (context, state) => UsuarioPage(
              idUsuario: state.pathParameters['idUsuario']!,
            ),
          ),

          GoRoute(
            path: 'empresas',
            name: RouterNames.empresasPage.name,
            builder: (context, state) => const EmpresasPage(),
          ),
          GoRoute(
            path: 'empresa/:idEmpresa',
            name: RouterNames.empresaPage.name,
            builder: (context, state) => EmpresaPage(
              idEmpresa: state.pathParameters['idEmpresa']!,
            ),
          ),

          GoRoute(
            path: 'sucursales',
            name: RouterNames.sucursalesPage.name,
            builder: (context, state) => const SucursalesPage(),
          ),

          GoRoute(
            path: 'sucursal/:idSucursal',
            name: RouterNames.sucursalPage.name,
            builder: (context, state) => SucursalPage(
              idSucursal: state.pathParameters['idSucursal']!,
            ),
          ),

          GoRoute(
            path: 'puntos_emision',
            name: RouterNames.puntosEmisionPage.name,
            builder: (context, state) => const PuntosEmisionList(),
          ),
          GoRoute(
            path: 'punto_emision/:idPuntoEmision',
            name: RouterNames.puntoEmisionPage.name,
            builder: (context, state) => PuntoEmisionPage(
              idPuntoEmision: state.pathParameters['idPuntoEmision']!,
            ),
          ),

          // GoRoute(
          //   path: 'sucursal/:idSucursal',
          //   name: RouterNames.sucursalCompletePage.name,
          //   builder: (context, state) => SucursalPageComplete(
          //     idSucursal: state.pathParameters['idSucursal']!,
          //   ),
          // ),

          // GoRoute(
          //   path: 'facturacion',
          //   name: RouterNames.facturacionPage.name,
          //   builder: (context, state) => const FacturacionProductosScreen(),
          // ),

          GoRoute(
            path: 'facturacion-details',
            name: RouterNames.facturacionDetailPage.name,
            builder: (context, state) => const FacturacionDetailPage(),
          ),

          GoRoute(
            path: 'facturacion-success',
            name: RouterNames.facturacionSuccess.name,
            builder: (context, state) => const PaymentSuccessPage(),
          ),

          GoRoute(
            path: 'facturas',
            name: RouterNames.facturasPage.name,
            builder: (context, state) => const FacturasPage(),
          ),
          GoRoute(
            path: 'detalle-factura',
            name: RouterNames.detalleFacturaPage.name,
            builder: (context, state) => const DetalleFacturaPage(),
          ),
          // GoRoute(
          //   path: 'payment',
          //   name: RouterNames.paymentsPage.name,
          //   builder: (context, state) => const PaymentScreen(),
          // ),
          GoRoute(
            path: 'clientes',
            name: RouterNames.clientesPage.name,
            builder: (context, state) => const ClientesPage(),
          ),
          GoRoute(
            path: 'cliente/:clienteId',
            name: RouterNames.clienteDetailPage.name,
            builder: (context, state) => ClientePage(
              clienteId: state.pathParameters['clienteId']!,
            ),
          ),
          GoRoute(
            path: 'identificaciones',
            name: RouterNames.identificacionesPage.name,
            builder: (context, state) => const IdentificacionesPage(),
          ),
          GoRoute(
            path: 'identificacion/:idIdentificacion',
            name: RouterNames.identificacionPage.name,
            builder: (context, state) => IdentificacionPage(
              idIdentificacion: state.pathParameters['idIdentificacion']!,
            ),
          ),
          GoRoute(
            path: 'productos',
            name: RouterNames.productosPage.name,
            builder: (context, state) => const ProductosPage(),
          ),
           GoRoute(
            path: 'promociones',
            name: RouterNames.promocionesPage.name,
            builder: (context, state) => const PromotionListScreen(),
          ),
          GoRoute(
            path: 'promocion',
            name: RouterNames.promocionPage.name,
            builder: (context, state) => const AddPromotionScreen(),
          ),
          GoRoute(
            path: 'upload-productos',
            name: RouterNames.uploadProductosPage.name,
            builder: (context, state) => const ExcelUploadWidget(),
          ),
          GoRoute(
            path: 'producto/:idProducto',
            name: RouterNames.productoDetailPage.name,
            builder: (context, state) => ProductoPage(
              idProducto: state.pathParameters['idProducto']!,
            ),
          ),
          GoRoute(
            path: 'menu-impuestos',
            name: RouterNames.menuProductoImpuestoPage.name,
            builder: (context, state) => const MenuImpuestosProductosPage(),
          ),
          GoRoute(
            path: 'sri-impuesto',
            name: RouterNames.sriImpuestosPage.name,
            builder: (context, state) => const SRIImpuestosPage(),
          ),
          GoRoute(
            path: 'sri-impuesto/:idImpuesto',
            name: RouterNames.sriImpuestoPage.name,
            builder: (context, state) => SriImpuestoPage(
              idSriImpuesto: state.pathParameters['idImpuesto']!,
            ),
          ),
          GoRoute(
            path: 'producto-impuesto',
            name: RouterNames.productosImpuestosPage.name,
            builder: (context, state) => const ProductoImpuestosPage(),
          ),
          GoRoute(
            path: 'producto-impuesto/:idProductoImpuesto',
            name: RouterNames.productoImpuestoPage.name,
            builder: (context, state) => ProductoImpuestoPage(
              idProductoImpuesto: state.pathParameters['idProductoImpuesto']!,
            ),
          ),
          GoRoute(
            path: 'settings',
            name: RouterNames.settingsPage.name,
            builder: (context, state) => const SettingsPage(),
          ),
          // GoRoute(
          //   path: 'impresora-setting/:idFactura',
          //   name: RouterNames.impresoraSettingPage.name,
          //   builder: (context, state) => ImpresoraSettingsPage(
          //     idFactura: state.pathParameters['idFactura']!,
          //   ),
          // ),
          GoRoute(
            path: 'theme',
            name: RouterNames.themeChangerPage.name,
            builder: (context, state) => const ThemeChangerScreen(),
          ),
          GoRoute(
            path: 'notifications',
            name: RouterNames.notificationsPage.name,
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            path: 'provincias',
            name: RouterNames.provinciasPage.name,
            builder: (context, state) => const ProvinciasPage(),
          ),

          // Settings SRI
          GoRoute(
            path: 'menu-config-SRI',
            name: RouterNames.menuConfigScreenSRI.name,
            builder: (context, state) => const MenuConfigSRIScreen(),
          ),
          GoRoute(
            path: 'tipo-ambiente-create',
            name: RouterNames.tipoAmbienteCreateScreen.name,
            builder: (context, state) => const TipoAmbienteCreate(),
          ),
          GoRoute(
            path: 'tipo-ambiente-list',
            name: RouterNames.tipoAmbienteListScreen.name,
            builder: (context, state) => const TipoAmbienteListScreen(),
          ),
          GoRoute(
            path: 'tipo-emision-create',
            name: RouterNames.tipoEmisionCreateScreen.name,
            builder: (context, state) => const TipoEmisionCreate(),
          ),
          GoRoute(
            path: 'tipo-emision-list',
            name: RouterNames.tipoEmisionListScreen.name,
            builder: (context, state) => const TipoEmisionListScreen(),
          ),
          GoRoute(
            path: 'tipo-comprobante-create',
            name: RouterNames.tipoComprobanteCreateScreen.name,
            builder: (context, state) => const TipoComprobanteCreate(),
          ),
          GoRoute(
            path: 'tipo-comprobante-list',
            name: RouterNames.tipoComprobanteListScreen.name,
            builder: (context, state) => const TipoComprobanteListScreen(),
          ),
          GoRoute(
            path: 'forma-pago-create',
            name: RouterNames.formaPagoCreateScreen.name,
            builder: (context, state) => const FormaPagoCreateScreen(),
          ),
          GoRoute(
            path: 'forma-pago-list',
            name: RouterNames.formaPagoListScreen.name,
            builder: (context, state) => const FormaPagoListScreen(),
          ),
          GoRoute(
            path: 'comprobante-electronico-create',
            name: RouterNames.comprobanteElectronicoCreateScreen.name,
            builder: (context, state) => const ComprobanteElectronicoCreate(),
          ),
        ],
      ),
    ],
  ),
);
