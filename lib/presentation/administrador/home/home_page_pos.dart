import 'package:animate_do/animate_do.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../auth/state/login_state.dart';
import '../../shared/shared.dart';

import 'cache/empresa_shared_preferences.dart';
import 'models/empresa_info_api.dart';
import 'state/home_state.dart';
import 'state/planes_comerciales_state.dart';
import 'state/productos_state.dart';
import 'widgets/home_card_empresa.dart';
import 'widgets/home_container_precio.dart';
import 'widgets/loading_carga_screen.dart';

// final modoAppProviderPos = StateProvider<String?>((ref) => null);
final codigoAutorizacionPosProvider = StateProvider<String?>((ref) => null);

class HomePagePos extends ConsumerStatefulWidget {
  const HomePagePos({super.key});

  @override
  ConsumerState<HomePagePos> createState() => _HomePagePosState();
}

class _HomePagePosState extends ConsumerState<HomePagePos> {
  final FocusNode keyboardListenerFocusNode =
      FocusNode(); // Focus para RawKeyboardListener
  final StringBuffer scannedBuffer = StringBuffer();
  DateTime lastKeyStrokeTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Solicitar foco para el RawKeyboardListener al construir el widget
      if (mounted) {
        // Solicitar foco solo si el widget está montado
        FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
      }
    });
  }

  @override
  void dispose() {
    keyboardListenerFocusNode.dispose();
    super.dispose();
  }

  void _onKeyPressed(KeyEvent event, WidgetRef ref) {
    if (event is KeyDownEvent) {
      final keyLabel = event.character; // Captura el carácter directamente
      if (keyLabel != null) {
        if (event.logicalKey == LogicalKeyboardKey.enter) {
          final scannedCode = scannedBuffer.toString().toLowerCase().trim();
          scannedBuffer.clear();
          if (scannedCode.isNotEmpty) {
            ref.read(scannedCodeProvider.notifier).updateCode(scannedCode);
          } else {
            _showErrorMessage('Por favor, escanee un código válido.');
          }
        } else {
          scannedBuffer.write(keyLabel);
        }
      }
    }
  }

  void _onKeyPressedAuthorization(
    KeyEvent event,
    WidgetRef ref,
  ) {
    if (event is KeyDownEvent) {
      final keyLabel = event.character; // Captura el carácter directamente
      if (keyLabel != null) {
        if (event.logicalKey == LogicalKeyboardKey.enter) {
          final scannedCode = scannedBuffer.toString().toLowerCase().trim();
          scannedBuffer.clear();
          if (scannedCode.isNotEmpty) {
            ref
                .read(scannedCodeAuthorizationProvider.notifier)
                .updateCodeAuthorization(scannedCode);
          } else {
            _showErrorMessage('Por favor, escanee un código válido.');
          }
        } else {
          scannedBuffer.write(keyLabel);
        }
      }
    }
  }

  void _showErrorMessage(String message) {
    showErrorMessage(context, message);
  }

  Future<void> _validarPuntoEmision(
      BuildContext context, WidgetRef ref, String uid) async {
    ref.read(validationStateProvider.notifier).startValidation();

    try {
      // final validateResult =
      //     await ref.read(validatePuntoEmisionStreamProvider(uid).future);

      final EmpresaInfoApi? validateResult =
          await ref.read(validatePuntoEmisionStreamProvider(uid).future);

      if (validateResult != null) {
        // final saveToSharedPreferences =
        //     ref.read(saveToSharedPreferencesProvider);
        await EmpresaSharedPreferences.saveEmpresa(validateResult);
        ref.read(empresaProvider.notifier).state = validateResult;

        //  // Guardar datos en SharedPreferences
        //   await saveToSharedPreferences({
        //     'selectedEmpresaId': validateResult.idEmpresa,
        //     'selectedSucursalId': validateResult.idSucursal,
        //     'selectedPuntoEmisionId': validateResult.idPuntoEmision,
        //     'nombreEmpresa': validateResult.nombreComercial,
        //     'rucEmpresa': validateResult.rucEmpresa,
        //     'modoApp': validateResult.modoApp,
        //     'codigoAutorizacion': validateResult.sriPunto, // Código de autorización ahora usa sriPunto
        //   });

        //     // Actualizar StateProviders
        //     ref.read(selectedEmpresaProvider.notifier).state = validateResult.idEmpresa;
        //     ref.read(selectedNombreEmpresaProvider.notifier).state = validateResult.nombreComercial;
        //     ref.read(selectedRucEmpresaProvider.notifier).state = validateResult.rucEmpresa;
        //     ref.read(selectedSucursalProvider.notifier).state = validateResult.idSucursal;
        //     ref.read(selectedPuntoEmisionProvider.notifier).state = validateResult.idPuntoEmision;
        //     ref.read(modoAppProvider.notifier).state = validateResult.modoApp;
        //     ref.read(codigoAutorizacionPosProvider.notifier).state = validateResult.sriPunto;

        //     //  final user = await ref.read(authRepositoryProvider).loginAnonymously();
        //     // debugPrint('Usuario anónimo autenticado: ${user.uid}');

        showSuccessMessage(context, 'Validación exitosa. Datos guardados.');
      }
    } on Exception catch (e) {
      showErrorMessage(context, e.toString());
      ref.read(scannedCodeProvider.notifier).reset();
    } finally {
      ref.read(validationStateProvider.notifier).stopValidation();
    }
  }

  bool _isValidatingAuthorization = false;

  Future<void> _validarCodigoAutorizacion(BuildContext context, WidgetRef ref,
      String codigoEscaneado, String codigoAutorizacion) async {
    if (_isValidatingAuthorization) return; // Evita múltiples ejecuciones
    _isValidatingAuthorization = true;

    try {
      if (codigoEscaneado.isNotEmpty) {
        // 1. Espera a que fetchAndSaveProductos se complete y verifica el resultado
        final bool isProductosGuardados = await ref
            .read(productoNotifierProvider.notifier)
            .fetchAndSaveProductos();

        final bool isPlanesGuardados = await ref
            .read(planComercialNotifierProvider.notifier)
            .fetchAndSavePlanesComerciales();

        if (!isProductosGuardados) {
          _showErrorMessage('Error al guardar Productos.');
          ref.read(scannedCodeAuthorizationProvider.notifier).reset();
          return;
        }

        if (!isPlanesGuardados) {
          _showErrorMessage('Error al guardar Planes Comerciales.');
          ref.read(scannedCodeAuthorizationProvider.notifier).reset();
          return;
        }

        // **2. Iniciar sesión anónima**

        await ref.read(loginStateProvider.notifier).loginWithAnonymous();

        showSuccessMessage(context, 'Código de autorización validado.');
      } else {
        _showErrorMessage('Código de autorización incorrecto');
        ref.read(scannedCodeAuthorizationProvider.notifier).reset();
      }
    } catch (e) {
      _showErrorMessage('Error durante la validación: $e');
      ref.read(scannedCodeAuthorizationProvider.notifier).reset();
    } finally {
      _isValidatingAuthorization = false;
      ref.read(validationStateProvider.notifier).stopValidation();
    }
  }

//  Future<void> _validarCodigoAutorizacion(
//       BuildContext context, WidgetRef ref, String codigoEscaneado, String codigoAutorizacion) async {
//    ref.read(validationStateProvider.notifier).startValidation();
//     try {
//       if (codigoEscaneado.isNotEmpty) {
//         final String empresaId = ref.watch(empresaProvider.notifier).state?.idEmpresa ?? '';
//         final String sucursalId = ref.watch(selectedSucursalProvider) ?? '';

//         // **1. Sincronizar productos antes de iniciar sesión**
//         await ref.read(guardarProductosApi(empresaId).future);

//         // **2. Iniciar sesión anónima**
//         await ref.read(loginStateProvider.notifier).loginWithAnonymous();

//         showSuccessMessage(context, 'Código de autorización validado.');
//       } else {
//         _showErrorMessage('Código de autorización incorrecto');
//         ref.read(scannedCodeAuthorizationProvider.notifier).reset();
//       }
//     } on Exception catch (e) {
//       showErrorMessage(context, e.toString());
//       ref.read(scannedCodeProvider.notifier).reset();
//     } finally {
//       ref.read(validationStateProvider.notifier).stopValidation();
//     }
//   }
  @override
  Widget build(BuildContext context) {
    // Verificar si los datos están inicializados
    final initializationStatus = ref.watch(initializeSelectionsProvider);
    final empresa = ref.watch(empresaProvider);

    if (initializationStatus.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final codigoAutorizacion = ref.watch(codigoAutorizacionPosProvider);

    // Si faltan datos, mostrar validación
    if (empresa?.idEmpresa == null ||
        empresa?.idSucursal == null ||
        empresa?.idPuntoEmision == null ||
        empresa?.modoApp == null) {
      return _buildValidationScreen(context, ref);
    }

    // Validar el código de autorización

    return _buildAuthorizationScreen(
      context,
      codigoAutorizacion,
    );
  }

  Widget _buildValidationScreen(BuildContext context, WidgetRef ref) {
    final scannedState = ref.watch(scannedCodeProvider);
    final isValidating = ref.watch(validationStateProvider);

    // Disparar la validación automáticamente si el código es válido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scannedState.isValid && !_isValidatingAuthorization) {
        _validarPuntoEmision(context, ref, scannedState.code);
      }
    });
    return KeyboardListener(
      focusNode: keyboardListenerFocusNode,
      onKeyEvent: (event) => _onKeyPressed(event, ref),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
        },
        child: PopScope(
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              false;
            }
          },
          canPop: false,
          child: CommonPageScaffold(
            automaticallyImplyLeading: false,
            withPadding: false,
            title: 'Punto de Emisión',
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Texto encima del AnimatedContainer
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 24.0, vertical: 16.0),
                        child: Text(
                          'Para ingresar a tu punto de venta vincula con tu dispositivo mediante código QR',
                          style: TextStyle(
                            fontSize: ScreenSize.height(context) * 0.02,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        height: ScreenSize.height(context) * 0.2,
                        width: ScreenSize.height(context) * 0.2,
                        decoration: BoxDecoration(
                          color: isValidating
                              ? Colors.blue
                              : scannedState.isValid
                                  ? Colors.green
                                  : Colors.grey[300],
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            if (isValidating)
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.6),
                                blurRadius: 25,
                                spreadRadius: 8,
                              ),
                            if (scannedState.isValid && !isValidating)
                              BoxShadow(
                                color: Colors.green.withOpacity(0.6),
                                blurRadius: 25,
                                spreadRadius: 8,
                              ),
                          ],
                        ),
                        child: Center(
                          child: isValidating
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : scannedState.isValid
                                  ? Icon(Icons.check_circle,
                                      size: ScreenSize.height(context) * 0.12,
                                      color: Colors.white)
                                  : Icon(Icons.qr_code_scanner,
                                      size: ScreenSize.height(context) * 0.12,
                                      color: Colors.grey[700]),
                        ),
                      ),
                      if (scannedState.isValid) ...[
                        const SizedBox(height: 20),
                        Text(
                          scannedState.code,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
                // Flecha animada con texto en la esquina inferior derecha
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 98, 208, 113),
                        // Color.fromARGB(255, 66, 66, 66),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                        )),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 35, vertical: 30),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () async {
                                await ref
                                    .read(
                                        planComercialNotifierProvider.notifier)
                                    .fetchAndSavePlanesComerciales();
                              },
                              icon: Icon(Icons.precision_manufacturing)),
                          IconButton(
                              onPressed: () async {
                                await ref
                                    .read(
                                        planComercialNotifierProvider.notifier)
                                    .fetchAndSavePlanesComerciales();
                              },
                              icon: Icon(Icons.abc)),
                          IconButton(
                              onPressed: () async {
                                await ref
                                    .read(productoNotifierProvider.notifier)
                                    .fetchAndSaveProductos();
                              },
                              icon: Icon(
                                Icons.production_quantity_limits_outlined,
                                size: 30,
                              )),
                          Text(
                            'Escanea aquí',
                            style: TextStyle(
                              fontSize: ScreenSize.height(context) * 0.02,
                              fontWeight: FontWeight.bold,
                              color: context.theme.colorScheme.surface,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Animación de rebote para la flecha
                          TweenAnimationBuilder(
                            tween: Tween<double>(begin: 0, end: 1),
                            duration: const Duration(seconds: 1),
                            curve: Curves.easeInOut,
                            builder: (context, value, child) {
                              return Transform.translate(
                                offset: Offset(0, -10 * (1 - value)),
                                child: child,
                              );
                            },
                            onEnd: () {
                              // Hacer que la animación sea cíclica
                              Future.delayed(const Duration(milliseconds: 500),
                                  () {
                                if (context.mounted) {
                                  (context as Element).markNeedsBuild();
                                }
                              });
                            },
                            child: Icon(
                              Icons.arrow_downward,
                              size: ScreenSize.height(context) * 0.05,
                              color: context.theme.colorScheme.surface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthorizationScreen(
    BuildContext context,
    String? codigoAutorizacion,
  ) {
    final scannedState = ref.watch(scannedCodeAuthorizationProvider);
    final isValidating = ref.watch(validationStateProvider);

    // Disparar la validación automáticamente si el código es válido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scannedState.isValid && !isValidating) {
        _validarCodigoAutorizacion(
            context, ref, scannedState.code, codigoAutorizacion ?? '');
      }
    });

    return Stack(
      children: [
        KeyboardListener(
          focusNode: keyboardListenerFocusNode,
          onKeyEvent: (event) => _onKeyPressedAuthorization(event, ref),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
            },
            child: CommonPageScaffold(
              automaticallyImplyLeading: false,
              withPadding: false,
              title: 'Autorización de acceso',
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: BounceInLeft(
                              child: const HomeEmpresaCard(),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: BounceInRight(
                              child: const HomeContainerPrecio(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 24.0, vertical: 16.0),
                          child: Text(
                            'Necesitas autorización para poder continuar con el sistema.',
                            style: TextStyle(
                              fontSize: ScreenSize.height(context) * 0.02,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                          height: ScreenSize.height(context) * 0.2,
                          width: ScreenSize.height(context) * 0.2,
                          decoration: BoxDecoration(
                            color: scannedState.isValid
                                ? Colors.green
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: scannedState.isValid
                                ? [
                                    BoxShadow(
                                      color: Colors.green.withOpacity(0.5),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ]
                                : [],
                          ),
                          child: Center(
                            child: scannedState.isValid
                                ? Icon(Icons.check_circle,
                                    size: ScreenSize.height(context) * 0.12,
                                    color: Colors.white)
                                : Icon(Icons.assignment_ind_rounded,
                                    size: ScreenSize.height(context) * 0.12,
                                    color: Colors.grey[700]),
                          ),
                        ),
                        if (scannedState.isValid) ...[
                          const SizedBox(height: 10),
                          Text(
                            scannedState.code,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 98, 208, 113),
                          // Color.fromARGB(255, 66, 66, 66),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                          )),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 35, vertical: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Escanea aquí',
                              style: TextStyle(
                                fontSize: ScreenSize.height(context) * 0.02,
                                fontWeight: FontWeight.bold,
                                color: context.theme.colorScheme.surface,
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Animación de rebote para la flecha
                            TweenAnimationBuilder(
                              tween: Tween<double>(begin: 0, end: 1),
                              duration: const Duration(seconds: 1),
                              curve: Curves.easeInOut,
                              builder: (context, value, child) {
                                return Transform.translate(
                                  offset: Offset(0, -10 * (1 - value)),
                                  child: child,
                                );
                              },
                              onEnd: () {
                                // Hacer que la animación sea cíclica
                                Future.delayed(
                                    const Duration(milliseconds: 500), () {
                                  if (context.mounted) {
                                    (context as Element).markNeedsBuild();
                                  }
                                });
                              },
                              child: Icon(
                                Icons.arrow_downward,
                                size: ScreenSize.height(context) * 0.05,
                                color: context.theme.colorScheme.surface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isValidating) const LoadingCargaScreen(),
      ],
    );
  }
}

final validationStateProvider =
    StateNotifierProvider.autoDispose<ValidationStateNotifier, bool>((ref) {
  return ValidationStateNotifier();
});

class ValidationStateNotifier extends StateNotifier<bool> {
  ValidationStateNotifier() : super(false);

  void startValidation() => state = true;
  void stopValidation() => state = false;
}

// Estado para gestionar el código escaneado y el color del contenedor
class ScannedCodeState {
  final String code;
  final bool isValid;

  ScannedCodeState({this.code = '', this.isValid = false});

  ScannedCodeState copyWith({String? code, bool? isValid}) {
    return ScannedCodeState(
      code: code ?? this.code,
      isValid: isValid ?? this.isValid,
    );
  }
}

class ScannedCodeNotifier extends StateNotifier<ScannedCodeState> {
  ScannedCodeNotifier() : super(ScannedCodeState());

  void updateCode(String code) {
    state = state.copyWith(code: code, isValid: true);
  }

  void reset() {
    state = ScannedCodeState();
  }
}

final scannedCodeProvider =
    StateNotifierProvider.autoDispose<ScannedCodeNotifier, ScannedCodeState>(
  (ref) => ScannedCodeNotifier(),
);

class ScannedCodeAuthorizationNotifier extends StateNotifier<ScannedCodeState> {
  ScannedCodeAuthorizationNotifier() : super(ScannedCodeState());

  void updateCodeAuthorization(String code) {
    state = state.copyWith(code: code, isValid: true);
  }

  void reset() {
    state = ScannedCodeState();
  }
}

final scannedCodeAuthorizationProvider = StateNotifierProvider.autoDispose<
    ScannedCodeAuthorizationNotifier, ScannedCodeState>(
  (ref) => ScannedCodeAuthorizationNotifier(),
);
