import 'package:admin_facturacion_app/presentation/administrador/home/state/home_text_to_speech_provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/common/widgets/widgets.dart';
import '../../presentation/administrador/home/widgets/home_card_empresa.dart';
import '../../presentation/administrador/home/widgets/home_container_precio_vacio.dart';
import '../../presentation/auth/state/login_state.dart';
import 'persona_api_provider.dart';

class IdentificacionPersonaScreen extends ConsumerStatefulWidget {
  const IdentificacionPersonaScreen({super.key});

  @override
  IdentificacionPersonaScreenState createState() =>
      IdentificacionPersonaScreenState();
}

class IdentificacionPersonaScreenState
    extends ConsumerState<IdentificacionPersonaScreen> {
  String identificationNumber = "";

  @override
  void initState() {
    super.initState();
    _listenToScanner();
  }

  void _listenToScanner() {
    RawKeyboard.instance.addListener((event) async {
      if (event is RawKeyDownEvent) {
        final key = event.logicalKey.keyLabel;
        if (key.length == 1 && RegExp(r'\d').hasMatch(key)) {
          if (identificationNumber.length < 10) {
            setState(() {
              identificationNumber += key;
            });

            if (identificationNumber.length == 10) {
              _verifyIdentification();
            }
          }
        } else if (event.logicalKey == LogicalKeyboardKey.backspace) {
          if (identificationNumber.isNotEmpty) {
            setState(() {
              identificationNumber = identificationNumber.substring(
                  0, identificationNumber.length - 1);
            });
          }
        }
      }
    });
  }

  Future<void> _verifyIdentification() async {
    if (identificationNumber.length == 10) {
      final persona = await ref
          .read(identificationProvider.notifier)
          .verifyIdentification(identificationNumber);

      if (persona != null) {
        ref.read(ttsProvider.notifier).speak("Identificación válida: Bienvenido ${persona.nombre}");
        // await ref.read(loginStateProvider.notifier).loginWithAnonymous();
      } else {
        ref.read(identificationProvider.notifier).resetIdentification();
        _showSnackbar(context, "❌ Identificación no válida", Colors.red);
      }
    }
  }

  void _showSnackbar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final identificationState = ref.watch(identificationProvider);

    return CommonPageScaffold(
      automaticallyImplyLeading: false,
      withPadding: false,
      title: 'Autorización de acceso',
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: 30),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: BounceInLeft(child: const HomeEmpresaCard()),
                ),
                Expanded(
                  flex: 3,
                  child: BounceInRight(child: const HomeContainerPrecioVacio()),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              textAlign: TextAlign.center,
              'Ingrese el número de identificación o escanéalo para continuar',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            /// **Campo de entrada de identificación**
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(12),
              child: Text(
                identificationNumber.isNotEmpty
                    ? identificationNumber
                    : "__________",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: size.height * 0.035,
                    ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 15),

            /// **Estado de la identificación**
            identificationState.when(
              data: (persona) {
                if (persona != null) {
                  return Text(
                      textAlign: TextAlign.center,
                      "✅ Identificación válida\n${persona.nombre}",
                      style: const TextStyle(
                          color: Colors.green,
                          fontSize: 30,
                          fontWeight: FontWeight.bold));
                } else {
                  return const SizedBox.shrink();
                }
              },
              loading: () => const CircularProgressIndicator(),
              error: (err, _) => Text("❌ Error: $err",
                  style: const TextStyle(color: Colors.red)),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  identificationNumber = "";
                });
                ref.read(identificationProvider.notifier).resetIdentification();
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
              child: const Text("Resetear",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),

            /// **Teclado numérico**
            GridView.builder(
              padding: const EdgeInsets.all(50),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.8,
              ),
              itemCount: 11,
              itemBuilder: (context, index) {
                if (index == 9) return _buildNumberButton(context, "0");
                if (index == 10) {
                  return GestureDetector(
                    onTap: identificationNumber.isNotEmpty
                        ? () {
                            setState(() {
                              identificationNumber =
                                  identificationNumber.substring(
                                      0, identificationNumber.length - 1);
                            });
                          }
                        : null,
                    child: Container(
                      decoration: BoxDecoration(
                        color: identificationNumber.isNotEmpty
                            ? Colors.redAccent.withOpacity(0.5)
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Icon(Icons.backspace_outlined,
                            color: Colors.redAccent, size: 50),
                      ),
                    ),
                  );
                }
                return _buildNumberButton(context, (index + 1).toString());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberButton(BuildContext context, String numero) {
    bool esSeleccionable = (numero != "0" || identificationNumber.isNotEmpty) &&
        identificationNumber.length < 10;
    return GestureDetector(
      onTap: esSeleccionable
          ? () {
              setState(() {
                identificationNumber += numero;
              });

              // Verificar cuando alcance los 10 dígitos
              if (identificationNumber.length == 10) {
                _verifyIdentification();
              }
            }
          : null,
      child: Container(
        decoration: BoxDecoration(
            color: esSeleccionable
                ? Colors.blueAccent.withOpacity(0.2)
                : Colors.grey[300],
            borderRadius: BorderRadius.circular(12)),
        child: Center(
            child: Text(numero,
                style: const TextStyle(
                    fontSize: 50, fontWeight: FontWeight.bold))),
      ),
    );
  }
}
