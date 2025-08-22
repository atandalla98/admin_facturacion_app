import 'package:admin_facturacion_app/presentation/administrador/home/models/empresa_info_api.dart';
import 'package:admin_facturacion_app/data/models/order/producto_detalle_order.dart';
import 'package:admin_facturacion_app/presentation/facturacion/models/factura_api_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import '../data/models/order/order.dart';
import '../data/models/order/producto_order.dart';
import '../presentation/administrador/facturacion/models/order_total.dart';
import '../presentation/administrador/facturacion/utils/funcion_calcular_pedido_total.dart';
import '../presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';

import '../presentation/administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../presentation/administrador/home/state/home_text_to_speech_provider.dart';

import '../presentation/administrador/home/widgets/home_cliente_selector.dart';

import '../presentation/facturacion/provider/formas_pago_api.dart';
import '../presentation/facturacion/state/detalle_factura_state.dart';
import '../presentation/facturacion/state/detalle_product_order_state.dart';
import '../presentation/facturacion/state/factura_state.dart';

import '../print_screen.dart';
import 'mapper/detalle_factura_mapper.dart';

Future<bool> confirmPaymentDeUna(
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

    // Preparar datos básicos
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm80, profile);
    List<int> bytes = [];

    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);

    final totales = ref.watch(totalProductOrderProvider);

    final selectedClient = ref.watch(selectedClientProvider);

    final List<ProductoOrderDataModel> listaProductosConCantidad =
        productosSeleccionados.map((producto) {
      final cantidad = cantidades[producto] ?? 1;
      return ProductoOrderDataModel(
        productoId: producto.idProducto.toString(),
        codigo: producto.codigoFranquicia,
        precioUnitario: double.parse(producto.preciosAgencias.precio),
        nombre: producto.nombre,
        cantidad: cantidad,
      );
    }).toList();

    final detallesAsyncValue = ref.watch(productOrderListProvider);

    final OrderTotal orderTotal = calculateOrderTotalCart(detallesAsyncValue);

    List<ProductoDetalleOrder> detallesPago = detallesAsyncValue;
    // Mapea la lista de ProductoDetalleOrder a una lista de Detalle
    List<Detalle> detalles = mapearDetalles(detallesPago);


    ref.read(lastGeneratedListaPagoProvider.notifier).state =
        detallesAsyncValue;

    final OrderDataModel factura = OrderDataModel(
      uid: '',
      formaPago: formaPago.descripcion,
      numeroFactura: secuencialFactura,
      subtotal: totales.subtotal,
      idEmpresa: '',
      idUsuario: 'colocar',
      idCliente: selectedClient?.uid ?? '',
      listaProductosConCantidad: listaProductosConCantidad,
      pvpReal: totales.pvpr,
      totalImpuestos: totales.impuestos,
      total: totales.total,
      detallesPago: detallesPago,
      isEnabled: true,
      timestamp: DateTime.now(),
    );

    final nuevaFactura = FacturaApiModel(
      informacion: Informacion(
        idFirebase: "abc123",
        idEmpresa: empresa.idEmpresa,
        idAgencia: empresa.idAgencia,
        idPuntoEmision: empresa.idPuntoEmision,
      ),
      factura: Factura(
        fechaEmision: "27/02/2025 14:30:00",
        subtotal: double.parse(orderTotal.subtotal),
        subtotalConIva: double.parse(orderTotal.subtotalConIVA),
        subtotalSinIva: double.parse(orderTotal.subtotalSinIVA),
        valorIva: double.parse(orderTotal.totalImpuestos),
        descuento: double.parse(orderTotal.descuento),
        total: double.parse(orderTotal.total),
        valorNeto: double.parse(orderTotal.total),
        usuarioCreacion: "admin",
        ivaCodigo: totales.ivaCodigo,
        cliente: Cliente(
          cedulaCliente: selectedClient?.identificacion ?? '',
          nombreCliente: selectedClient?.nombre ?? '',
          apellidoCliente: selectedClient?.apellido ?? '',
          emailCliente: selectedClient?.correo ?? '',
          direccionCliente: selectedClient?.direccion ?? '',
          celularCliente: selectedClient?.celular ?? '',
        ),
        detalles: detalles,
        pagos: [
          Pago(
            idFormaPago: 1,
            valorCancelado: 12.0,
            numeroDocumento: "XYZ123456",
            idServicioBancario: 1,
          ),
        ],
      ),
    );

    // await Future.wait(listaProductosConCantidad.map(
    //     (producto) => ref.read(productosUseCaseProvider).updateStockProducto(
    //           idProducto: producto.productoId,
    //           stock: producto.cantidad.toString(),
    //         )));

    // ref.read(incrementarSecuencialProvider(puntoEmisionId ?? ''));
    return false;
    // bytes += await generateInvoiceContent(
    //     generator, factura, selectedClient!, empresa);
    // bytes += generator.cut();
    // await flutterThermalPrinterPlugin.printData(
    //   Printer(
    //     address: "1155",
    //     connectionType: ConnectionType.USB,
    //     isConnected: true,
    //     name: "ICOD_Thermal_Printer",
    //     productId: "30016",
    //     vendorId: "1155",
    //   ),
    //   bytes,
    //   longData: true,
    // );

    // ref.read(lastGeneratedSelectedIdClientProvider.notifier).state =
    //     selectedClient;

    // await ref
    //     .read(ttsProvider.notifier)
    //     .speak("Gracias por utizar TicketTron, vuelve pronto");

    // return true; // ✅ Éxito
  } catch (e) {
    debugPrint("❌ Error en confirmPayment: $e");

    return false;
  }
}
