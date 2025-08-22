import 'package:admin_facturacion_app/presentation/administrador/home/home_page_pos.dart';
import 'package:admin_facturacion_app/presentation/shared/custom_snackbar.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/core.dart';
import '../profile/state/profile_state.dart';
import 'empresa_sucursal/empresa_seleccion_page.dart';
import 'empresa_sucursal/puntos_emision_seleccion_page.dart';
import 'empresa_sucursal/sucursal_seleccion_page.dart';
import 'state/change_punto_emision_state.dart';
import 'state/home_state.dart';

class ChangePuntoEmisionPage extends ConsumerStatefulWidget {
  const ChangePuntoEmisionPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChangePuntoEmisionPageState();
}

class _ChangePuntoEmisionPageState
    extends ConsumerState<ChangePuntoEmisionPage> {
  final FocusNode keyboardListenerFocusNode =
      FocusNode(); // Focus para RawKeyboardListener
  final StringBuffer scannedBuffer = StringBuffer();
  DateTime lastKeyStrokeTime = DateTime.now();
  bool isValidationComplete = false; // Nueva variable de estado
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Solicitar foco para el RawKeyboardListener al construir el widget
      FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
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
            ref
                .read(scannedCodeAuthorizationExitProvider.notifier)
                .updateCode(scannedCode);
          } else {
            showErrorMessage(context, 'Por favor, escanee un código válido.');
          }
        } else {
          scannedBuffer.write(keyLabel);
        }
      }
    }
  }

  void _validarPuntoEmision(BuildContext context, WidgetRef ref,
      String scannedCode, String codigoAutorizacion) {
    // Realiza la lógica de validación aquí
    // Si la validación es exitosa, cambia el estado
    if (scannedCode.isNotEmpty) {
      setState(() {
        isValidationComplete = true;
      });
    } else {
      showErrorMessage(context, 'Código de autorización incorrecto');
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final initializationStatus = ref.watch(initializeSelectionsProvider);

    if (initializationStatus.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final codigoAutorizacion = ref.watch(codigoAutorizacionPosProvider);

    if (!isValidationComplete) {
      // Mostrar la pantalla de validación primero
      return _buildValidationScreen(context, ref, codigoAutorizacion ?? '');
    }

    return CommonPageScaffold(
      title: "Cambiar Punto de Emisión",
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "¿Deseas cambiar el punto de emisión?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ModernButton(
                  label: "No",
                  icon: Icons.cancel,
                  color: Colors.redAccent,
                  onPressed: () => Navigator.pop(context),
                ),
                _ModernButton(
                  label: "Sí",
                  icon: Icons.check,
                  color: Colors.greenAccent,
                  onPressed: () => _onConfirm(context, ref),
                  isLoading: isLoading, // Pasar el estado de carga
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildValidationScreen(
      BuildContext context, WidgetRef ref, String codigoAutorizacion) {
    final scannedState = ref.watch(scannedCodeAuthorizationExitProvider);
    final isValidating = ref.watch(validationStateProvider);

    // Disparar la validación automáticamente si el código es válido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scannedState.isValid && !isValidating) {
        _validarPuntoEmision(
            context, ref, scannedState.code, codigoAutorizacion);
      }
    });
    return KeyboardListener(
      focusNode: keyboardListenerFocusNode,
      onKeyEvent: (event) => _onKeyPressed(event, ref),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
        },
        child: CommonPageScaffold(
          withPadding: false,
          title: 'Autorización',
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Texto encima del AnimatedContainer
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 30.0, vertical: 16.0),
                      child: Text(
                        'Necesitas autorización para acceder a la configuracion del punto de emisión',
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
    );
  }

  Future<void> _onConfirm(BuildContext context, WidgetRef ref) async {
    setState(() {
      isLoading = true; // Activar estado de carga
    });

    try {
      final firestore = FirebaseFirestore.instance;
      final prefs = await SharedPreferences.getInstance();

      // Obtener los IDs almacenados
      final puntoEmisionId = prefs.getString('selectedPuntoEmisionId');
      final empresa = ref.watch(empresaProvider);

      if (empresa?.rucEmpresa != null) {
        // Eliminar punto de emisión en Firebase
        try {
          await firestore
              .collection('dispositivosAsignados')
              .doc(empresa?.rucEmpresa)
              .delete();
          print("Documento eliminado correctamente.");
        } catch (e) {
          print("Error al intentar eliminar el documento: $e");
        }

           // **Limpiar los datos locales**
        prefs.remove('empresaInfo');
        prefs.remove('access_token');
        ref.read(empresaProvider.notifier).state = null;
    
        ref.read(codigoAutorizacionPosProvider.notifier).state = null;

        ref.read(signOutProvider);

        /// !!! REVISAR
        // ref.read(validationStateProvider.notifier).stopValidation();
      }

      // AppRouter.go(context, RouterNames.homePage);
      Navigator.pop(context);
    } catch (e) {
      print("Error durante la confirmación: $e");
      showErrorMessage(
          context, "Error durante la operación. Intenta nuevamente.");
    } finally {
      setState(() {
        isLoading = false; // Desactivar estado de carga
      });
    }
  }
}

class _ModernButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final bool isLoading; // Nueva propiedad

  const _ModernButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
    this.isLoading = false, // Valor predeterminado
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading
          ? null
          : onPressed, // Desactivar interacción si está cargando
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: isLoading
              ? Colors.grey
              : color, // Cambiar color al estado de carga
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            if (!isLoading)
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 4),
                blurRadius: 8,
              ),
          ],
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
