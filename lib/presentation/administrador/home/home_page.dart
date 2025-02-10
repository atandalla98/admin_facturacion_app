import 'package:admin_facturacion_app/presentation/administrador/home/home_admin_screen_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/core.dart';
import '../../../domain/domain.dart';
import '../../facturacion/home_facturacion.dart';

import '../../presentation.dart';
import '../empresa/state/empresa_state.dart';
import '../profile/state/profile_state.dart';

import '../settingsSRI/providers/tipo_ambiente_state.dart';
import '../settingsSRI/providers/tipo_emision_state.dart';
import '../sucursal/state/sucursal_state.dart';
import 'cache/empresa_shared_preferences.dart';
import 'empresa_sucursal/empresa_seleccion_page.dart';
import 'empresa_sucursal/puntos_emision_seleccion_page.dart';
import 'empresa_sucursal/sucursal_seleccion_page.dart';
import 'home_error_user.dart';
import 'splash_screen.dart';
import 'state/home_state.dart';
import 'state/productos_state.dart';
import 'widgets/home_welcome_card.dart';

class HomePage extends ConsumerStatefulWidget {
  HomePage({super.key});

  final ScrollController scrollController = ScrollController();

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool noEmpresasRegistradas = false; // Variable para controlar el estado

  @override
  void initState() {
    super.initState();
    _initializeSelections(); // Nueva función para inicializar seleccionados
    _hideKeyboardOnInit();

    // Configuramos el splashDelay para desactivarlo después de 2 segundos
    // (se verifica que currentUser ya no esté cargando).

  }

  Future<void> _initializeSelections() async {
    final empresa = await EmpresaSharedPreferences.loadEmpresa();
    if (empresa != null) {
      ref.read(empresaProvider.notifier).state = empresa;
    }

    if (empresa?.idEmpresa != null) {
      ref.read(selectedEmpresaProvider.notifier).state = empresa?.idEmpresa;
      if (empresa?.idSucursal != null) {
        ref.read(selectedSucursalProvider.notifier).state = empresa?.idSucursal;
        if (empresa?.idPuntoEmision != null) {
          ref.read(selectedPuntoEmisionProvider.notifier).state =
              empresa?.idPuntoEmision;
        } else {
          await _checkAndSelectPuntoEmision(empresa?.idSucursal ?? '');
        }
      } else {
        await _checkAndSelectSucursal(empresa?.idEmpresa ?? '');
      }
    } else {
      await _checkAndSelectEmpresa();
    }
  }

  // Método para ocultar el teclado en el inicio
  void _hideKeyboardOnInit() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
  }

  @override
  Widget build(BuildContext context) {
    // Se observan los providers necesarios
    final empresaInfo = ref.watch(empresaProvider);
    final tipoAmbienteState = ref.watch(tipoAmbienteProvider);
    final tipoEmisionState = ref.watch(tipoEmisionProvider);
    final currentUserAsync = ref.watch(currentUserStateProvider);
    final productos = ref.watch(productoNotifierProvider);

    Widget content;
    String title = 'Cargando...';
    // Agrupamos el estado de carga: si la empresa no está cargada,
    // si el usuario está cargando, si el splashDelay está activo o si
    // los productos aún están en estado loading.
    final bool isLoading = (empresaInfo == null) ||
        (currentUserAsync.isLoading) ||
        (productos.isLoading);
    if (empresaInfo == null) {
      // Si aún no se ha cargado la empresa, mostramos SplashScreen.
      content = const SplashScreen();
    } else if (tipoAmbienteState.hasError || tipoEmisionState.hasError) {
      // En caso de error en alguno de estos providers, se muestra un error.
      content = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Ocurrió un error al cargar los datos. Intente nuevamente.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Invalidamos para forzar la recarga
                ref.invalidate(tipoAmbienteProvider);
                ref.invalidate(tipoEmisionProvider);
              },
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    } else if (isLoading) {
      // Mientras el usuario o los productos estén cargando, o el splashDelay
      // esté activo, se muestra el SplashScreen.
      content = const SplashScreen();
    } else if (!currentUserAsync.hasValue || currentUserAsync.hasError) {
      // Si el usuario no se pudo cargar correctamente, mostramos HomeErrorUser.
      content = const HomeErrorUser();
    } else {
      // Si todo se cargó correctamente, mostramos HomeFacturacion.
      content = HomeFacturacion();
      title = 'Home Facturación';
    }

    return CommonPageScaffold(
      child: content,
    );
  }

  Future<void> _checkAndSelectEmpresa() async {
    final empresas = await ref.read(empresasByUserStateProvider.future);

    if (empresas.isEmpty) {
      setState(() {
        noEmpresasRegistradas = true; // No hay empresas registradas
      });
      return;
    }

    if (empresas.length == 1) {
      final empresaId = empresas.first.uid;
      await _setSelectedEmpresa(
          empresaId); // Seleccionar automáticamente si hay una empresa
    } else {
      ref.read(selectedEmpresaProvider.notifier).state =
          null; // Solicitar selección manual
    }
  }

  Future<void> _setSelectedEmpresa(String empresaId) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('selectedEmpresaId', empresaId);
    ref.read(selectedEmpresaProvider.notifier).state = empresaId;

    // Verificar si la empresa tiene sucursales antes de redirigir
    final hasSucursales = await _checkAndSelectSucursal(empresaId);
    if (!hasSucursales) {
      // Limpiar la selección de empresa si no hay sucursales
      ref.read(selectedEmpresaProvider.notifier).state = null;
      prefs.remove('selectedEmpresaId');
      // Muestra EmpresaSelectionPage nuevamente para seleccionar otra empresa
    }
  }

  Future<bool> _checkAndSelectSucursal(String empresaId) async {
    final sucursales =
        await ref.read(sucursalesByEmpresaStateProvider(empresaId).future);

    if (sucursales.isNotEmpty) {
      if (sucursales.length == 1) {
        final sucursalId = sucursales.first.uid;
        await _setSelectedSucursal(sucursalId);
      } else {
        ref.read(selectedSucursalProvider.notifier).state = null;
      }
      return true;
    } else {
      ref.read(selectedSucursalProvider.notifier).state = null;
      return false;
    }
  }

  Future<void> _setSelectedSucursal(String sucursalId) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('selectedSucursalId', sucursalId);
    ref.read(selectedSucursalProvider.notifier).state = sucursalId;

    // Verificar si la empresa tiene sucursales antes de redirigir
    final hasSucursales = await _checkAndSelectPuntoEmision(sucursalId);
    if (!hasSucursales) {
      // Limpiar la selección de empresa si no hay sucursales
      ref.read(selectedSucursalProvider.notifier).state = null;
      prefs.remove('selectedSucursalId');
      // Muestra EmpresaSelectionPage nuevamente para seleccionar otra empresa
    }
  }

  Future<bool> _checkAndSelectPuntoEmision(String sucursalId) async {
    final puntosEmisionAsync =
        await ref.read(puntosEmisionBySucursalProvider(sucursalId).future);
    if (puntosEmisionAsync.isNotEmpty) {
      if (puntosEmisionAsync.length == 1) {
        final puntoEmisionId = puntosEmisionAsync.first.uid;
        final modoApp = puntosEmisionAsync.first.modoApp;
        await _setSelectedPuntoEmision(puntoEmisionId);
        await _setSelectedModoApp(modoApp);
      } else {
        ref.read(selectedPuntoEmisionProvider.notifier).state = null;
      }
      return true;
    } else {
      ref.read(selectedPuntoEmisionProvider.notifier).state = null;
      return false;
    }
  }

  Future<void> _setSelectedPuntoEmision(String puntoEmisionId) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('selectedPuntoEmisionId', puntoEmisionId);
    ref.read(selectedPuntoEmisionProvider.notifier).state = puntoEmisionId;
  }

  Future<void> _setSelectedModoApp(String modoApp) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('modoApp', modoApp);
    ref.read(modoAppProvider.notifier).state = modoApp;
  }
}

final splashDelayProvider = StateProvider<bool>((ref) => true);
