import 'package:admin_facturacion_app/presentation/administrador/home/models/empresa_info_api.dart';
import 'package:admin_facturacion_app/data/models/order/producto_detalle_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import '../data/models/order/order.dart';
import '../data/models/order/producto_order.dart';
import '../presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../presentation/administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../presentation/administrador/home/state/home_text_to_speech_provider.dart';
import '../presentation/administrador/home/widgets/detalle_pago/detalle_pago_service.dart';
import '../presentation/administrador/home/widgets/home_cliente_selector.dart';

import '../presentation/facturacion/state/detalle_factura_state.dart';
import '../presentation/facturacion/state/detalle_product_order_state.dart';
import '../presentation/facturacion/state/factura_state.dart';
import '../presentation/facturacion/state/payment_state.dart';

import '../presentation/facturacion/utils/obtener_fecha_formato.dart';

import '../print_screen.dart';

Future<bool> confirmPaymentDeUna(
    BuildContext context,
    WidgetRef ref,
    String secuencialFactura,
    EmpresaInfoApi empresa,
    // Sucursal sucursal,
    // PuntosEmision puntoSeleccionado,
    List<TotalImpuestoModelo> totalImpuestos,
    List<ImpuestoModelo> impuestosByProducto,
    PaymentState formaPago,
    String totalPago,
    String user) async {
  try {
    final flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;

    // Preparar datos básicos
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm80, profile);
    List<int> bytes = [];

    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);

    final totales = ref.watch(totalProductOrderProvider);

    final puntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final String fechaFormateada = obtenerFechaFormatoDDMMAAAA();
    final selectedClient = ref.watch(selectedClientProvider);

    final List<ProductoOrderDataModel> listaProductosConCantidad =
        productosSeleccionados.map((producto) {
      final cantidad = cantidades[producto] ?? 1;
      return ProductoOrderDataModel(
        productoId: producto.idProducto,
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
      formaPago: formaPago.selectedPaymentMethod ?? '',
      numeroFactura: secuencialFactura,
      subtotal: totales.subtotal,
      idEmpresa: selectedEmpresaId ?? '',
      idUsuario: user,
      idCliente: selectedClient?.uid ?? '',
      listaProductosConCantidad: listaProductosConCantidad,
      pvpReal: totales.pvpr,
      totalImpuestos: totales.impuestos,
      total: totales.total,
      detallesPago: [],
      isEnabled: true,
      timestamp: DateTime.now(),
    );

    // await Future.wait(listaProductosConCantidad.map(
    //     (producto) => ref.read(productosUseCaseProvider).updateStockProducto(
    //           idProducto: producto.productoId,
    //           stock: producto.cantidad.toString(),
    //         )));

    // ref.read(incrementarSecuencialProvider(puntoEmisionId ?? ''));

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

    ref.read(lastGeneratedSelectedIdClientProvider.notifier).state =
        selectedClient;

    await ref
        .read(ttsProvider.notifier)
        .speak("Porfavor, Pase a la caja 10 con tus productos.");

    return true; // ✅ Éxito
  } catch (e) {
    debugPrint("❌ Error en confirmPayment: $e");

    return false;
  }
}
