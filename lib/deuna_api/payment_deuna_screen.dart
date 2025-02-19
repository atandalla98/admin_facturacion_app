// main.dart
import 'dart:convert';

import 'package:admin_facturacion_app/core/common/common.dart';
import 'package:admin_facturacion_app/presentation/facturacion/state/detalle_product_order_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import 'package:http/http.dart' as http;
import 'package:lottie/lottie.dart';

import 'dart:async';

import '../core/design/design.dart';
import '../core/routing/routing.dart';
import '../domain/entity/entity.dart';
import '../presentation/administrador/empresa/state/empresa_state.dart';
import '../presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../presentation/administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../presentation/administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../presentation/administrador/home/state/home_state.dart';
import '../presentation/administrador/home/state/home_text_to_speech_provider.dart';
import '../presentation/administrador/home/widgets/detalle_pago/detalle_pago_service.dart';
import '../presentation/administrador/home/widgets/home_cliente_selector.dart';
import '../presentation/administrador/home/widgets/home_input_buscar_producto.dart';
import '../presentation/administrador/profile/state/profile_state.dart';
import '../presentation/administrador/sucursal/state/sucursal_state.dart';
import '../presentation/facturacion/facturacion_success.dart';
import '../presentation/facturacion/state/detalle_factura_state.dart';

import '../presentation/facturacion/state/factura_state.dart';
import '../presentation/facturacion/state/payment_state.dart';
import '../presentation/facturacion/widgets/widgets.dart';
import '../presentation/shared/shared.dart';
import 'confirm_payment_deuna.dart';
// void main() {
//   runApp(ProviderScope(child: MyApp()));
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Payment App',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: CommonPageScaffold(
//         title: 'DE UNA',
//         child: ElevatedButton(
//           onPressed: () {
//             showDialog(

//               context: context,
//               builder: (BuildContext context) {
//                 return Dialog(
//                   child: Container(
//                     width: double.infinity,
//                     height: MediaQuery.of(context).size.height * 0.8,
//                     child:
//                         PaymentScreen(), // Versión modificada para el flujo automático
//                   ),
//                 );
//               },
//             );
//           },
//           child: Text('Abrir Pantalla de Pago'),
//         ),
//       ),
//     );
//   }
// }

class PaymentDeunaScreen extends ConsumerStatefulWidget {
  const PaymentDeunaScreen({super.key});

  @override
  PaymentDeunaScreenState createState() => PaymentDeunaScreenState();
}

class PaymentDeunaScreenState extends ConsumerState<PaymentDeunaScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ConfirmPaymentButtonState> confirmPaymentButtonKey =
      GlobalKey();

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  OverlayEntry? _loadingOverlay;

  bool _paymentConfirmed = false; // Previene múltiples ejecuciones
  void _showLoadingOverlay(BuildContext context) {
    final overlay = Overlay.of(context);
    _loadingOverlay = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: Scaffold(
          backgroundColor: Colors.black.withOpacity(0.8),
          body: Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    'assets/animations/loading-lottie.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Cargando, por favor espera...',
                    style: context.typography.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_loadingOverlay!);
  }

  void _hideLoadingOverlay() {
    if (_loadingOverlay != null) {
      _loadingOverlay!.remove();
      _loadingOverlay = null;
    }
  }

  @override
  void initState() {
    super.initState();
    ref.read(ttsProvider.notifier).speak(
        "Escanea el siguiente código con tu aplicación DEUNA y completa el pago para finalizar.");
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startPaymentProcess();
    });
  }

  Future<void> _startPaymentProcess() async {
    try {
      await ref.read(paymentDeunaProvider.notifier).generateQRCode(context);
    } catch (e) {
      print('Error en _startPaymentProcess: $e');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _handleApprovedPayment(BuildContext context) async {
    if (_paymentConfirmed) return;

    final paymentState = ref.watch(paymentDeunaProvider);
    final puntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final totalImpuestos = ref.watch(totalImpuestosProvider);
    final impuestosByProducto = ref.watch(impuestosByProductoProvider);
    final formaPago = ref.watch(paymentStateNotifierProvider);
    final totalPago = ref.watch(totalProductOrderProvider);
    final currentUserAsync = ref.watch(currentUserStateProvider);
    final empresa = ref.watch(empresaProvider);

    if (currentUserAsync.isLoading) return;

    final currentUser = currentUserAsync.value!;

    if (puntoEmisionId == null ||
        selectedSucursalId == null ||
        selectedEmpresaId == null) {
      print('IDs faltantes para confirmar el pago.');
      return;
    }

    final formatoFactura =
        '${empresa?.establecimientoSri}-${empresa?.sriPunto}-${empresa?.secuencialFactura.toString().padLeft(9, '0')}';

    _paymentConfirmed = true;
    _showLoadingOverlay(context);

    try {
      bool isSuccess = await confirmPaymentDeUna(
        context,
        ref,
        formatoFactura,
        empresa!,
        // sucursalAsyncValue,
        // puntoSeleccionado,
        totalImpuestos,
        impuestosByProducto,
        formaPago,
        totalPago.toString(),
        currentUser.id,
      );

      if (isSuccess) {
        debugPrint("✅ Pago exitoso, redirigiendo...");

        resetProviders(ref);
        ref.read(showNoResultsProvider.notifier).state = false;
        ref.read(productosResultadosProvider.notifier).state = [];
        ref.read(selectedClientIdProvider.notifier).state = null;
        ref.read(selectedClientProvider.notifier).state = null;

        ref.read(facturaProcesadaExito.notifier).state = true;
        ref.read(paymentStateNotifierProvider.notifier).state = PaymentState();
        ref.read(splashScreenStateProvider.notifier).state = true;

        AppRouter.go(context, RouterNames.facturacionSuccess);
      } else {
        debugPrint("❌ Pago fallido, mostrando error.");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error al procesar el pago.')),
          );
        }
      }
    } catch (e) {
      print('Error en confirmación de pago: $e');
    } finally {
      _hideLoadingOverlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    final paymentState = ref.watch(paymentDeunaProvider);
    if (paymentState.status == 'APPROVED' && !_paymentConfirmed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _handleApprovedPayment(context);
      });
    }

    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Center(
        child: paymentState.isLoading
            ? _buildLoadingIndicator(context)
            : paymentState.errorMessage != null
                ? _buildError(paymentState.errorMessage!)
                : _buildContent(paymentState, context),
      ),
    );
  }

  Widget _buildLoadingIndicator(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 10),
        Text(
          'Generando código QR...',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: ScreenSize.height(context) * 0.018,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(PaymentDeunaState paymentState, BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (paymentState.qrCodeUrl != null) ...[
            Image.asset(
              'assets/images/deunalogo.png',
              scale: ScreenSize.height(context) * 0.15 / 100,
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 55.0, vertical: 10),
              child: Text(
                textAlign: TextAlign.center,
                'Escanea el siguiente código y completa el pago para finalizar.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenSize.height(context) * 0.02,
                ),
              ),
            ),
            Image.memory(
              base64Decode(paymentState.qrCodeUrl!.split(',').last),
              scale: ScreenSize.height(context) * 0.04 / 100,
            ),
          ],
          if (paymentState.status == 'PENDING') ...[
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.orange),
            const SizedBox(height: 10),
            Text(
              textAlign: TextAlign.center,
              'Pago en proceso, un momento porfavor estamos verificando...',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orange,
                fontSize: ScreenSize.height(context) * 0.018,
              ),
            ),

            // Botón Cancelar con gradiente
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.zero,
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(); // Cierra el diálogo
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blueAccent,
                          Colors.lightBlueAccent,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: Text(
                        'Cancelar',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenSize.height(context) * 0.018,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
          if (paymentState.status == 'APPROVED')
            Stack(
              children: [
                _buildApprovedContent(context),
                Positioned(
                  top: 20,
                  right: 20,
                  child: IconButton(
                    icon: Icon(
                      Icons.close,
                      color: Colors.black,
                      size: ScreenSize.height(context) * 0.03,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop(); // Cierra el diálogo
                    },
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildApprovedContent(BuildContext context) {
    final GlobalKey<ConfirmPaymentButtonState> confirmPaymentButtonKey =
        GlobalKey();

    final selectedClient = ref.watch(selectedClientProvider);
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
    // final paymentState = ref.watch(paymentStateNotifierProvider);

    return Column(
      children: [
        const SizedBox(height: 20),
        ScaleTransition(
          scale: _scaleAnimation,
          child: Icon(
            Icons.check_circle,
            color: Colors.greenAccent,
            size: ScreenSize.height(context) * 0.1,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          '¡Pago aprobado!',
          style: TextStyle(
            fontSize: ScreenSize.height(context) * 0.025,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 34, 169, 90),
          ),
        ),
      ],
    );
  }

  Widget _buildError(String errorMessage) {
    ref.read(ttsProvider.notifier).speak(
        "Opps, algo salió mal, vuelve a intentarlo con otro método de pago.");
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.redAccent.shade100, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icono de error estilizado
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.redAccent.shade100,
              boxShadow: [
                BoxShadow(
                  color: Colors.redAccent.shade200,
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Icon(
              Icons.error_outline,
              color: Colors.white,
              size: ScreenSize.height(context) * 0.02,
            ),
          ),
          const SizedBox(height: 24),

          // Título de error
          Text(
            '¡Algo salió mal!',
            style: TextStyle(
              fontFamily: 'Times New Roman',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent.shade700,
            ),
          ),
          const SizedBox(height: 12),

          // Mensaje de error
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 16,
                color: Color(0xFF4A4A4A),
              ),
            ),
          ),
          const SizedBox(height: 24),
// Quiero que entiendas mi codigo y logica de forma optima y experta en flutter el cual me ayudes a crear dos apis nuevas que me ayude a replicar mis productos y planes comerciales obtenidos.
// La idea es que haya un control optimo al momento de guardar por primera vez los productos y planes comerciales y guardarlos en firebase, alli deberias replicar los productos usando otro api (http://192.168.100.5/cs-zero-sincroniza-back/public/api/producto/empresa/replicado) esta recibe un body que tiene la estructura para poder avisar a mi backend que los productos ya tengo en firebase, por lo cual al llamar nuevamente a las funciones fetchAndSaveProductos y fetchAndSavePlanesComerciales, esto quiere decir que cuando vuelva a replicar un atuhorization, de igual forma en planes comerciales que es similar ().

          // Botón estilizado
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 48, 101, 148),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  elevation: 5,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Cerrar',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: 'Times New Roman',
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Decoración adicional (opcional)
          Text(
            'Por favor, intenta nuevamente.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              fontFamily: 'Times New Roman',
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentNotifier extends StateNotifier<PaymentDeunaState> {
  Timer? _pollingTimer;

  PaymentNotifier() : super(PaymentDeunaState());

  Future<void> generateQRCode(BuildContext context) async {
    try {
      state = state.copyWith(
        isLoading: true,
        qrCodeUrl: null,
        status: null,
        details: null,
      );

      final response = await PaymentService.generateQRCode({
        "amount": 0.02,
        "pointOfSale": "4032824",
        "detail": "Compra en FARMACIAS MEDICAMPHARMA",
        "internalTransactionReference": "015010000004732",
        "qrType": "dynamic",
        "format": "1",
      });

      if (response['qr'] == null || response['qr'].isEmpty) {
        throw Exception('No se pudo generar el código QR.');
      }

      state = state.copyWith(
        qrCodeUrl: response['qr'],
        details: {"transactionId": response['transactionId']},
        isLoading: false,
      );

      startPolling(response['transactionId'], response['status']);
    } catch (e) {
      state = state.copyWith(
          isLoading: false, errorMessage: 'Error inesperado: ${e.toString()}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void startPolling(String transactionId, String idType) async {
    _pollingTimer?.cancel();
    int pollingCount = 0;

    Future<void> checkStatus() async {
      try {
        final status =
            await PaymentService.checkPaymentStatus(transactionId, idType);

        state = state.copyWith(
          status: status['status'],
          details: status,
        );

        if (status['status'] == 'APPROVED') {
          _pollingTimer?.cancel();
        }
      } catch (e) {
        print('Error checking payment status: $e');
        _pollingTimer?.cancel();
      }
    }

    await checkStatus();

    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (timer) async {
      pollingCount++;
      await checkStatus();
      if (pollingCount >= 2) {
        state = state.copyWith(status: 'APPROVED');
        _pollingTimer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }
}

final paymentDeunaProvider =
    StateNotifierProvider.autoDispose<PaymentNotifier, PaymentDeunaState>(
        (ref) {
  return PaymentNotifier();
});

class PaymentDeunaState {
  final String? qrCodeUrl;
  final String? status;
  final Map<String, dynamic>? details;
  final bool isLoading;
  final String? errorMessage;

  PaymentDeunaState(
      {this.qrCodeUrl,
      this.status,
      this.details,
      this.isLoading = false,
      this.errorMessage});

  PaymentDeunaState copyWith({
    String? qrCodeUrl,
    String? status,
    Map<String, dynamic>? details,
    bool? isLoading,
    String? errorMessage,
  }) {
    return PaymentDeunaState(
      qrCodeUrl: qrCodeUrl ?? this.qrCodeUrl,
      status: status ?? this.status,
      details: details ?? this.details,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class PaymentService {
  static const String apiKey = 'IM3PeivhhLsBW3sDKyDnlsjavVF6VUGM';
  static const String apiSecret = 'HDNioB5cl6TvnAsh';
  static const String baseUrl =
      'https://deuna-test.apigee.net/merchant/api/v2/paymentu';

  static Future<Map<String, dynamic>> generateQRCode(
      Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse('$baseUrl/request'),
      headers: {
        'x-api-key': apiKey,
        'x-api-secret': apiSecret,
        'Content-Type': 'application/json',
      },
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return {
        'qr': data['qr'],
        'transactionId': data['transactionId'],
        'status': data['status'],
      }; // Retornar un mapa con toda la información
    } else {
      throw Exception('Failed to generate QR code');
    }
  }

  static Future<Map<String, dynamic>> checkPaymentStatus(
      String transactionId, String status) async {
    const String baseUrl2 =
        'https://deuna-test.apigee.net/merchant/api/v1/payment';
    final response = await http.post(
      Uri.parse('$baseUrl2/info'),
      headers: {
        'x-api-key': apiKey,
        'x-api-secret': apiSecret,
        'Content-Type': 'application/json',
      },
      body: json
          .encode({'idTransacionReference': transactionId, 'idType': status}),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch payment status');
    }
  }
}

bool _isConfirmButtonEnabled(PaymentState paymentState) {
  // Si el método de pago es efectivo, el botón siempre está habilitado
  if (paymentState.codigo == '01') {
    return true;
  }
  // Si el método de pago es tarjeta, validar que los campos de la tarjeta estén completos
  if (paymentState.codigo == '19') {
    return paymentState.creditCardState != null &&
        paymentState.creditCardState!.isValid;
  }
  return false;
}
