import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/presentation/administrador/home/state/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../data/data.dart';
import '../../domain/entity/entity.dart';
import '../administrador/clientes/state/cliente_state.dart';
import '../administrador/empresa/state/empresa_state.dart';
import '../administrador/facturacion/widgets/bluetooth_page.dart';
import '../administrador/facturacion/widgets/test_print_order.dart';
import '../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../administrador/profile/widgets/msg_no_empresa.dart';
import '../administrador/sucursal/state/sucursal_state.dart';
import '../usuarios/state/usuario_state.dart';
import 'entity/consumidor_final.dart';
import 'generar_pdf.dart';
import 'state/factura_state.dart';

class PaymentSuccessPage extends ConsumerStatefulWidget {
  const PaymentSuccessPage({super.key});

  @override
  PaymentSuccessPageState createState() => PaymentSuccessPageState();
}

class PaymentSuccessPageState extends ConsumerState<PaymentSuccessPage> {
  bool isProcessing = false; // Estado para rastrear si se está procesando

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final empresa = ref.read(empresaProvider);
      final modoApp = empresa?.modoApp;
      debugPrint("✅ Modo de aplicación: $modoApp");

      if (modoApp == 'POS') {
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            debugPrint("🚀 Redirigiendo a facturacionPage...");
            AppRouter.go(context, RouterNames.facturacionPage);
            // GoRouter.of(context).go(RouterNames.facturacionPage.name);
          } else {
            debugPrint("❌ No se pudo redirigir: Widget desmontado.");
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // TestPrintOrder testPrint = TestPrintOrder();

    final empresa = ref.watch(empresaProvider);
    final modoApp = empresa?.modoApp;
    final factura = ref.watch(lastGeneratedFacturaProvider.notifier).state;
    final detalleUsuario = ref.watch(detalleUsuarioProvider);

    final clienteId = factura?.idCliente;
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);
    final selectedPuntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
    final selectedClient = ref.watch(lastGeneratedSelectedIdClientProvider);

    if (selectedSucursalId == null || selectedPuntoEmisionId == null) {
      return const MsgNoEmpresa();
    }

    final sucursalAsyncValue =
        ref.watch(sucursalDetailStateProvider(selectedSucursalId));
    final empresaAsyncValue =
        ref.watch(empresaDetailStateProvider(selectedEmpresaId ?? ''));
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(selectedSucursalId));

    final clienteAsyncValue = (selectedClient?.uid == 'final-consumidor')
        ? AsyncValue.data(consumidorFinalDataModel)
        : (clienteId != null
            ? ref.watch(clienteDetailStateProvider(clienteId))
            : const AsyncValue<ClienteDataModel>.loading());

    final detallesPago = ref.watch(lastGeneratedListaPagoProvider);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Lottie.asset(
                    'assets/animations/success_lottie.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ),
                  Text(
                    modoApp == 'POS'
                        ? '¡Tu pago ha sido procesado con éxito!'
                        : '¡Tu pago ha sido procesado con éxito!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (modoApp == 'POS')
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(
                        color: Colors.amber.shade600,
                      ),
                    ),
                  Text(
                    modoApp == 'POS'
                        ? 'Espera un momento...'
                        : 'Gracias por tu compra. Puedes compartir tu factura procesada.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (modoApp != 'POS')
                    // empresaAsyncValue.when(
                    //     loading: () => const CircularProgressIndicator(),
                    //     error: (error, stack) => const Text(
                    //           'Error al cargar los datos de la empresa.',
                    //           style: TextStyle(color: Colors.red),
                    //         ),
                    //     data: (empresa) {
                    //       return clienteAsyncValue.when(
                    //         loading: () => const CircularProgressIndicator(),
                    //         error: (error, stack) => const Text(
                    //           'Error al cargar los datos del cliente.',
                    //           style: TextStyle(color: Colors.red),
                    //         ),
                    //         data: (cliente) {
                    //           return sucursalAsyncValue.when(
                    //             loading: () => const CircularProgressIndicator(),
                    //             error: (error, stack) => const Text(
                    //               'Error al cargar los datos de la sucursal.',
                    //               style: TextStyle(color: Colors.red),
                    //             ),
                    //             data: (sucursal) {
                    //               return puntosEmisionAsync.when(
                    //                 loading: () =>
                    //                     const CircularProgressIndicator(),
                    //                 error: (error, stack) => const Text(
                    //                   'Error al cargar los puntos de emisión.',
                    //                   style: TextStyle(color: Colors.red),
                    //                 ),
                    //                 data: (puntosEmision) {
                    //                   return detalleUsuario.when(
                    //                     loading: () =>
                    //                         const CircularProgressIndicator(),
                    //                     error: (error, stack) => const Text(
                    //                       'Error al cargar detalles del usuario.',
                    //                       style: TextStyle(color: Colors.red),
                    //                     ),
                    //                     data: (usuario) {
                    //                       final userImage = usuario.photoUrl ??
                    //                           'assets/images/deuna_logo.jpg';
                    //                       return ElevatedButton(
                    //                         onPressed: (factura != null &&
                    //                                 !isProcessing)
                    //                             ? () async {
                    //                                 setState(() {
                    //                                   isProcessing = true;
                    //                                 });
                    //                                 showDialog(
                    //                                   context: context,
                    //                                   barrierDismissible: false,
                    //                                   builder: (context) =>
                    //                                       AlertDialog(
                    //                                     content: Row(
                    //                                       children: [
                    //                                         CircularProgressIndicator(
                    //                                           color: context
                    //                                               .theme
                    //                                               .colorScheme
                    //                                               .primary,
                    //                                           strokeWidth: 2.5,
                    //                                         ),
                    //                                         const SizedBox(
                    //                                             width: 20),
                    //                                         Text(
                    //                                           'Generando documento...',
                    //                                           style: context
                    //                                               .typography
                    //                                               .headlineSmall,
                    //                                         ),
                    //                                       ],
                    //                                     ),
                    //                                   ),
                    //                                 );
                    //                                 try {
                    //                                   await generatePdf(
                    //                                     factura,
                    //                                     empresa,
                    //                                     cliente,
                    //                                     sucursal,
                    //                                     puntosEmision,
                    //                                     selectedPuntoEmisionId!,
                    //                                     detallesPago,
                    //                                     userImage, // Imagen del usuario
                    //                                   );
                    //                                   await sharePdf();
                    //                                 } finally {
                    //                                   setState(() {
                    //                                     isProcessing = false;
                    //                                   });
                    //                                   Navigator.pop(context);
                    //                                 }
                    //                               }
                    //                             : null,
                    //                         style: ElevatedButton.styleFrom(
                    //                           backgroundColor: Colors.green
                    //                               .withOpacity(0.8),
                    //                           padding: const EdgeInsets.symmetric(
                    //                               vertical: 12,
                    //                               horizontal: 24),
                    //                           textStyle: const TextStyle(
                    //                               fontSize: 18),
                    //                         ),
                    //                         child: Text(
                    //                           isProcessing
                    //                               ? 'Procesando...'
                    //                               : 'Compartir Documento',
                    //                           style: Theme.of(context)
                    //                               .textTheme
                    //                               .headlineMedium
                    //                               ?.copyWith(
                    //                                 fontWeight: FontWeight.bold,
                    //                                 fontSize: 14,
                    //                                 color: Theme.of(context)
                    //                                     .colorScheme
                    //                                     .onSurface,
                    //                               ),
                    //                         ),
                    //                       );
                    //                     },
                    //                   );
                    //                 },
                    //               );
                    //             },
                    //           );
                    //         },
                    //       );
                    //     }),

                    const SizedBox(height: 5),
                  if (modoApp != 'POS')
                    empresaAsyncValue.when(
                      data: (empresa) => ElevatedButton(
                        onPressed: () async {
                          AppRouter.go(
                            context,
                            RouterNames.impresoraSettingPage,
                            pathParameters: {
                              'idFactura': factura?.uid ?? '',
                            },
                          );

                          // Factura facturaTransformada =
                          //     Factura.fromDataModel(factura!);
                          // ref.read(isPrintingProvider.notifier).state = true;
                          // await testPrint.printFactura(
                          //     facturaTransformada, empresa);
                          // ref.read(isPrintingProvider.notifier).state = false;
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 44, 111, 165)
                                  .withOpacity(0.8),
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 24),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        child: Text(
                          'Imprimir Recibo',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 14),
                        ),
                      ),
                      loading: () => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      error: (error, _) => Center(
                        child: Text("Error cargando factura: $error"),
                      ),
                    ),
                  const SizedBox(height: 5),
                  if (modoApp != 'POS')
                    ElevatedButton(
                      onPressed: () {
                        ref.read(splashScreenStateProvider.notifier).state =
                            true;
                        context.go('/'); // Cambiar a tu ruta de inicio
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 24),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: Text(
                        'Volver al inicio',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontSize: 14),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final splashScreenStateProvider = StateProvider<bool>((ref) => false);
