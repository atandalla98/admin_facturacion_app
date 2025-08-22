import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/presentation/administrador/home/models/empresa_info_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import 'package:lottie/lottie.dart';
import '../../../data/models/order/order.dart';
import '../../../data/models/order/producto_order.dart';
import '../../../domain/domain.dart';
import '../../../print_screen.dart';
import '../../../data/models/order/producto_detalle_order.dart';
import '../../administrador/home/models/producto_api_model.dart';
import '../../administrador/home/state/home_text_to_speech_provider.dart';
import '../../administrador/home/widgets/home_input_buscar_producto.dart';
import '../../administrador/profile/state/profile_state.dart';

import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../../administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../../administrador/home/state/home_state.dart';

import '../../administrador/home/widgets/home_cliente_selector.dart';

import '../../shared/shared.dart';
import '../facturacion_success.dart';
import '../provider/formas_pago_api.dart';

import '../state/detalle_factura_state.dart';
import '../state/detalle_product_order_state.dart';
import '../state/factura_state.dart';

class ConfirmPaymentButton extends ConsumerStatefulWidget {
  final Cliente? selectedClient;
  final List<ProductoApiModel> productosSeleccionados;
  final Map<ProductoApiModel, int> cantidades;
  final bool isButtonEnabled;

  const ConfirmPaymentButton({
    super.key,
    required this.selectedClient,
    required this.productosSeleccionados,
    required this.cantidades,
    this.isButtonEnabled = false,
  });

  @override
  ConfirmPaymentButtonState createState() => ConfirmPaymentButtonState();
}

class ConfirmPaymentButtonState extends ConsumerState<ConfirmPaymentButton> {
  OverlayEntry? _loadingOverlay;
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

  Future<bool> confirmPayment(
    BuildContext context,
    WidgetRef ref,
    String secuencialFactura,
    EmpresaInfoApi empresa,
    // Sucursal sucursal,
    // PuntosEmision puntoSeleccionado,
    FormaPago formaPago,
    String totalPago,
  ) async {
    try {
      final flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;

      // Mostrar overlay de carga
      _showLoadingOverlay(context);

      // Preparar datos básicos
      final profile = await CapabilityProfile.load();
      final generator = Generator(PaperSize.mm80, profile);
      List<int> bytes = [];

      final totales = ref.watch(totalProductOrderProvider);
      final selectedEmpresaId = ref.watch(selectedEmpresaProvider);

      final selectedClient = ref.watch(selectedClientProvider);

      final List<ProductoOrderDataModel> listaProductosConCantidad =
          widget.productosSeleccionados.map((producto) {
        final cantidad = widget.cantidades[producto] ?? 1;
        return ProductoOrderDataModel(
          productoId: producto.idProducto.toString(),
          codigo: producto.codigoFranquicia,
          precioUnitario: double.parse(producto.preciosAgencias.precio),
          nombre: producto.nombre,
          cantidad: cantidad,
        );
      }).toList();

      final detallesAsyncValue = ref.watch(productOrderListProvider);
      List<ProductoDetalleOrder> detallesPago = detallesAsyncValue;

      ref.read(lastGeneratedListaPagoProvider.notifier).state =
          detallesAsyncValue;

      final OrderDataModel factura = OrderDataModel(
        uid: '',
        formaPago: formaPago.descripcion ?? '',
        numeroFactura: secuencialFactura,
        subtotal: totales.subtotal,
        idEmpresa: selectedEmpresaId ?? '',
        idUsuario: 'poner el user',
        idCliente: selectedClient?.uid ?? '',
        listaProductosConCantidad: listaProductosConCantidad,
        pvpReal: totales.pvpr,
        totalImpuestos: totales.impuestos,
        total: totales.total,
        detallesPago: detallesPago,
        isEnabled: true,
        timestamp: DateTime.now(),
      );

      // await Future.wait(listaProductosConCantidad.map((producto) =>
      //     ref.read(productosUseCaseProvider).updateStockProducto(
      //           idProducto: producto.productoId,
      //           stock: producto.cantidad.toString(),
      //         )));

      // await ref.read(ttsProvider.notifier).speak("Espera un momento, se está imprimiendo la factura");

      bytes += await generateInvoiceContent(
          generator, factura, selectedClient!, empresa);
      bytes += generator.cut();
      await flutterThermalPrinterPlugin.printData(
        Printer(
          address: "1155",
          connectionType: ConnectionType.USB,
          isConnected: true,
          name: "ICOD_Thermal_Printer",
          productId: "30016",
          vendorId: "1155",
        ),
        bytes,
        longData: true,
      );

      // Llamar a la función para enviar la notificación
      // await sendPaymentConfirmationNotification(
      //   facturaId: '123',
      //   empresaId: selectedEmpresaId ?? '',
      //   pagoTotal: double.parse(totalPago),
      // );

      ref.read(lastGeneratedSelectedIdClientProvider.notifier).state =
          selectedClient;

      await ref
          .read(ttsProvider.notifier)
          .speak("Porfavor, Pase a la caja 10 con tus productos.");

      _hideLoadingOverlay();

      return true; // ✅ Éxito
    } catch (e) {
      debugPrint("❌ Error en confirmPayment: $e");

      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final empresa = ref.watch(empresaProvider);
    final puntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final totalImpuestos = ref.watch(totalImpuestosProvider);
    final impuestosByProducto = ref.watch(impuestosByProductoProvider);
    final formaPago = ref.watch(formasPagoApiNotifier);
    final totalPago = ref.watch(totalProductOrderProvider);
    final currentUserAsync = ref.watch(currentUserStateProvider);

    if (currentUserAsync.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    final currentUser = currentUserAsync.value!;

    // Validamos que todos los IDs estén disponibles
    if (puntoEmisionId == null ||
        selectedSucursalId == null ||
        selectedEmpresaId == null) {
      return const Text('Por favor, selecciona los datos necesarios.');
    }

    // Mostrar el botón con la información completa
    // Formato completo de establecimiento-numero-secuencial
    final formatoFactura =
        '${empresa?.establecimientoSri}-${empresa?.sriPunto}-${empresa?.secuencialFactura.toString().padLeft(9, '0')}';

    // Enviar toda la información necesaria a _confirmPayment
    return GestureDetector(
      onTap: widget.isButtonEnabled
          ? () async {
              bool isSuccess = await confirmPayment(
                context,
                ref,
                formatoFactura,
                empresa!,
                formaPago!,
                totalPago.toString(),
              );

              if (isSuccess) {
                debugPrint("✅ Pago exitoso, redirigiendo...");

                resetProviders(ref);
                ref.read(showNoResultsProvider.notifier).state = false;
                ref.read(productosResultadosProvider.notifier).state = [];
                ref.read(selectedClientIdProvider.notifier).state = null;
                ref.read(selectedClientProvider.notifier).state = null;

                ref.read(facturaProcesadaExito.notifier).state = true;
                ref.read(formasPagoApiNotifier.notifier).state = null;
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
            }
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 30),
        decoration: BoxDecoration(
          gradient: widget.isButtonEnabled
              ? const LinearGradient(
                  colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [Colors.grey.shade900, Colors.grey.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: widget.isButtonEnabled
              ? [
                  BoxShadow(
                    color: Colors.purple.shade700.withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.isButtonEnabled
                  ? const Icon(Icons.payment, color: Colors.white)
                  : const Icon(Icons.lock_rounded, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                'Confirmar Pago',
                style: context.typography.headlineMedium?.copyWith(
                  fontSize: ScreenSize.width(context) * 0.020,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//   /// Método público para disparar el pago
//   Future<void> triggerPayment() async {
//     if (!widget.isButtonEnabled) return;

//     // Obtenemos los valores de los streams
//     final puntoEmisionId = ref.read(selectedPuntoEmisionProvider);
//     final selectedSucursalId = ref.read(selectedSucursalProvider);
//     final selectedEmpresaId = ref.read(selectedEmpresaProvider);
//     final totalImpuestos = ref.read(totalImpuestosProvider);
//     final impuestosByProducto = ref.read(impuestosByProductoProvider);
//     final formaPago = ref.read(paymentStateNotifierProvider);
//     final totalPago = ref.read(totalPagoProvider);
//     final currentUserAsync = ref.read(currentUserStateProvider);

//     if (currentUserAsync.isLoading) return; // Aseguramos que el usuario esté cargado

//     final currentUser = currentUserAsync.value;

//     if (puntoEmisionId == null ||
//         selectedSucursalId == null ||
//         selectedEmpresaId == null ||
//         currentUser == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Faltan datos para completar el pago')),
//       );
//       return;
//     }

//     final empresaAsyncValue =
//         await ref.read(empresaDetailStateProvider(selectedEmpresaId).future);
//     final sucursalAsyncValue =
//         await ref.read(sucursalDetailStateProvider(selectedSucursalId).future);
//     final puntosEmisionAsync =
//         await ref.read(puntosEmisionBySucursalProvider(selectedSucursalId).future);
//     final secuencialAsyncValue =
//         await ref.read(secuencialFacturaProvider(puntoEmisionId).future);

//     final puntoSeleccionado = puntosEmisionAsync.firstWhere(
//       (punto) => punto.uid == puntoEmisionId,
//       orElse: () => puntosEmisionAsync.first,
//     );

//     final formatoFactura =
//         '${sucursalAsyncValue.establecimiento}-${puntoSeleccionado.numero}-${secuencialAsyncValue.toString().padLeft(9, '0')}';

//     try {
//       _showLoadingOverlay(context);

//       // Lógica del pago
//       confirmPayment(
//         context,
//         ref,
//         formatoFactura,
//         empresaAsyncValue,
//         sucursalAsyncValue,
//         puntoSeleccionado,
//         totalImpuestos,
//         impuestosByProducto,
//         formaPago,
//         totalPago,
//         currentUser.id,
//       );

//       // Acción exitosa
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Pago confirmado exitosamente')),
//       );
//     } catch (e) {
//       // Manejo de errores
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error al confirmar el pago: $e')),
//       );
//     } finally {
//       _hideLoadingOverlay();
//     }
//   }
// }


