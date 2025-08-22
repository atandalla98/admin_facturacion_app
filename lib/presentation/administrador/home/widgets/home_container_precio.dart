import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import '../../../../core/core.dart';
import '../../../../printer_riverpod.dart';
import '../../../facturacion/facturacion_detail_page.dart';
import '../../../facturacion/state/comprobante_state.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import '../../../facturacion/state/detalle_product_order_state.dart';
import '../state/animation_state.dart';

class HomeContainerPrecio extends ConsumerStatefulWidget {
  const HomeContainerPrecio({super.key});

  @override
  HomeContainerPrecioState createState() => HomeContainerPrecioState();
}

class HomeContainerPrecioState extends ConsumerState<HomeContainerPrecio>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Asociar el controlador con AnimationTriggerNotifier
    ref
        .read(animationTriggerProvider.notifier)
        .attachAnimationController(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;
    // final printer = ref.watch(printerProviderMain);

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode ? Colors.white : Colors.black87;

    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final totalGeneral = 
    ref.watch(totalProductOrderProvider);

    // Escuchar el estado de animationTriggerProvider para activar o detener la animación
    final isAnimating = ref.watch(animationTriggerProvider);

    if (isAnimating) {
      _animationController.repeat(reverse: true);
    } else {
      _animationController.stop();
    }

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return ScaleTransition(
          scale: Tween(begin: 0.99, end: 1.01).animate(CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          )),
          child: InkWell(
            onTap: productosSeleccionados.isNotEmpty
                ? () async {
                    ref.read(tipoComprobanteProvider.notifier).state = '01';

                    // final printer = ref.read(printerProviderMain);
                    // final flutterThermalPrinterPlugin =
                    //     FlutterThermalPrinter.instance;
                    // // AppRouter.go(context, RouterNames.facturacionDetailPage);
                    // // await ref.read(ttsProvider.notifier).speak("Que le dice pepito a juanito ? adivina. Nada por que no se llevan ");
                    // if (printer != null) {
                    //   final isConnected =
                    //       await flutterThermalPrinterPlugin.connect(printer);

                    //   if (isConnected) {
                    //     await flutterThermalPrinterPlugin.printData(
                    //       printer,
                    //       [],
                    //       longData: true,
                    //     );
                    //     debugPrint("✅ Impresión realizada correctamente.");
                    //   } else {
                    //     debugPrint("⚠️ No se pudo conectar a la impresora.");
                    //   }
                    // } else {
                    //   debugPrint("❌ No hay impresora configurada.");
                    // }

                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FacturacionDetailPage()
                          ));
                  }
                : null,
            child: SizedBox(
              height: ScreenSize.height(context) * 0.145,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: BorderSide(
                    color: productosSeleccionados.isNotEmpty
                        ? const Color.fromARGB(255, 83, 156, 85)
                        : Colors.grey.shade700,
                    width: 5,
                  ),
                ),
                elevation: 4,
                child: Column(
                  children: [
                    // Contenido superior
                    Expanded(
                      child: Container(
                        //height: 30,
                        color: Colors.white10,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Total",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineLarge
                                    ?.copyWith(
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.02,
                                      color: isDarkMode
                                          ? Colors.grey.shade400
                                          : Colors.grey.shade700,
                                    ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                "\$${totalGeneral.total}",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.04,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Botón "Pagar" en la parte inferior
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 19, horizontal: 16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: productosSeleccionados.isNotEmpty
                            ? const Color.fromARGB(255, 83, 156, 85)
                            : Colors.grey.shade700,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                      ),
                      child: Container(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Pagar",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.025,
                                  ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Icon(Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: ScreenSize.height(context) * 0.02)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
