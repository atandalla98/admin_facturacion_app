import 'package:admin_facturacion_app/core/core.dart';
import 'package:admin_facturacion_app/core/routing/router.dart';
import 'package:admin_facturacion_app/presentation/administrador/settings/widgets/tipo_emision_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';
import 'package:go_router/go_router.dart';

import 'package:lottie/lottie.dart';
import '../../../data/data.dart';
import '../../../data/models/factura/producto_factura.dart';
import '../../../domain/domain.dart';
import '../../../print_screen.dart';
import '../../administrador/empresa/state/empresa_state.dart';
import '../../administrador/home/state/home_text_to_speech_provider.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../../administrador/home/widgets/home_input_buscar_producto.dart';
import '../../administrador/profile/state/profile_state.dart';
import '../../administrador/settings/widgets/tipo_ambiente_selector.dart';
import '../../administrador/settingsSRI/providers/tipo_codigo_numerico_state.dart';
import '../../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../../administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../../administrador/home/state/home_state.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_service.dart';
import '../../administrador/home/widgets/home_cliente_selector.dart';
import '../../administrador/settingsSRI/models/comprobante_electronico.dart';
import '../../administrador/sucursal/state/sucursal_state.dart';
import '../../shared/shared.dart';
import '../facturacion_success.dart';
import '../state/comprobante_state.dart';
import '../state/detalle_factura_state.dart';
import '../state/factura_state.dart';
import '../state/payment_state.dart';
import '../utils/calcular_digito_verificador.dart';
import '../utils/obtener_fecha_formato.dart';
import '../utils/send_payment_notification.dart';
import '../xml/xml_factura.dart';

class ConfirmPaymentButton extends ConsumerStatefulWidget {
  final Cliente? selectedClient;
  final List<Producto> productosSeleccionados;
  final Map<Producto, int> cantidades;
  final bool isButtonEnabled;

  const ConfirmPaymentButton({
    super.key,
    required this.selectedClient,
    required this.productosSeleccionados,
    required this.cantidades,
    required this.isButtonEnabled,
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


void confirmPayment(
      BuildContext context,
      WidgetRef ref,
      String secuencialFactura,
      Empresa empresa,
      Sucursal sucursal,
      PuntosEmision puntoSeleccionado,
      List<TotalImpuestoModelo> totalImpuestos,
      List<ImpuestoModelo> impuestosByProducto,
      PaymentState formaPago,
      DetallePagoTotal totalPago,
      String user) async {
    try {
      final flutterThermalPrinterPlugin = FlutterThermalPrinter.instance;

      // Mostrar overlay de carga
      _showLoadingOverlay(context);

      // Preparar datos básicos
      final profile = await CapabilityProfile.load();
      final generator = Generator(PaperSize.mm80, profile);
      List<int> bytes = [];

      final partes = secuencialFactura.split('-');
      final serie = '${partes[0]}${partes[1]}';
      final establecimiento = serie.substring(0, 3);
      final puntoEmision = serie.substring(3, 6);
      final numeroComprobante = partes[2];

      final totales = ref.watch(totalPagoProvider);
      final subtotalSinImpuestos = totales.pvpReal;
      final puntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
      final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
      final String fechaFormateada = obtenerFechaFormatoDDMMAAAA();

      final isContribuyenteEspecial = empresa.obligadoLlevarContabilidad == true ? 'SI' : 'NO';

      final selectedClient = ref.watch(selectedClientProvider);

      // Convertir totalImpuestos y impuestosByProducto
      final List<TotalImpuestoModelo> listaImpuestos = totalImpuestos
          .map((impuesto) => TotalImpuestoModelo(
                sriCodigo: impuesto.sriCodigo,
                codigoPorcentaje: impuesto.codigoPorcentaje,
                baseImponible: impuesto.baseImponible,
                valor: impuesto.valor,
              ))
          .toList();

      final List<ImpuestoModelo> listaImpuestosByProducto = impuestosByProducto
          .map((impuesto) => ImpuestoModelo(
                sriCodigo: impuesto.sriCodigo,
                tarifa: impuesto.tarifa,
                codigoPorcentaje: impuesto.codigoPorcentaje,
                baseImponible: impuesto.baseImponible,
                valor: impuesto.valor,
              ))
          .toList();

      final tipoComprobante = ref.watch(tipoComprobanteProvider);
      final codigoNumerico = ref.watch(selectedCodigoNumericoProvider);
      final tipoAmbiente = ref.watch(selectedTipoAmbienteProvider);
      final tipoEmision = ref.watch(selectedTipoEmisionProvider);

      final List<ProductoFacturaDataModel> listaProductosConCantidad =
          widget.productosSeleccionados.map((producto) {
        final cantidad = widget.cantidades[producto] ?? 1;
        return ProductoFacturaDataModel(
          productoId: producto.uid,
          codigo: producto.codigo,
          precioUnitario: double.parse(producto.precio),
          nombre: producto.nombre,
          cantidad: cantidad,
        );
      }).toList();

      // Crear modelo de comprobante electrónico
      final comprobanteElectronico = ComprobanteElectronicoSRIDataModel(
        uid: '',
        fechaEmision: fechaFormateada,
        tipoComprobante: tipoComprobante ?? 'Desconocido',
        numeroRUC: selectedClient?.identificacion ?? '',
        tipoAmbiente: tipoAmbiente?.codigo ?? '',
        serie: serie,
        numeroComprobante: numeroComprobante,
        codigoNumerico: codigoNumerico ?? 'Desconocido',
        tipoEmision: tipoEmision?.codigo ?? '',
        digitoVerificador: '',
        isEnabled: true,
        timestamp: DateTime.now(),
      );

      final claveAccesoParcial = comprobanteElectronico.generarClaveAcceso();
      final digitoVerificador =
          calcularDigitoVerificadorClaveAcceso(claveAccesoParcial);

      final comprobanteFinal = comprobanteElectronico.copyWith(
        digitoVerificador: digitoVerificador.toString(),
      );

      final claveAccesoFinal = comprobanteFinal.generarClaveAcceso();

      final detallesAsyncValue = ref.watch(detallesPagoProvider);
      List<DetallePagoModelo> detallesPago = [];
      detallesAsyncValue.when(
        data: (detallesList) {
          detallesPago = detallesList;
        },
        loading: () {
          print('Cargando detalles...');
        },
        error: (error, stackTrace) {
          print('Error al cargar detalles: $error');
        },
      );

      final FacturaDataModel factura = FacturaDataModel(
        uid: '',
        formaPago: formaPago.selectedPaymentMethod ?? '',
        numeroFactura: secuencialFactura,
        claveAcceso: claveAccesoFinal,
        tipoEmision: tipoEmision?.nombre ?? 'Desconocido',
        guiaRemision: secuencialFactura,
        tipoAmbiente: tipoAmbiente?.nombre ?? 'Desconocido',
        idEmpresa: selectedEmpresaId ?? '',
        idUsuario: user,
        idCliente: selectedClient?.uid ?? '',
        listaProductosConCantidad: listaProductosConCantidad,
        subtotalConIVA: totales.subtotalConIVA,
        subtotalSinIVA: totales.subtotalSinIVA,
        impuestoICE: totales.impuestoICE,
        impuestoIRBPNR: totales.impuestoIRBPNR,
        impuestoIVA: totales.impuestoIVA,
        pvpReal: totales.pvpReal,
        totalImpuestos: totales.totalImpuestos,
        total: totales.total,
        detallesPago: detallesPago,
        isEnabled: true,
        timestamp: DateTime.now(),
      );

      final facturaXML = FacturaXMLDataModel(
          uid: '',
          idEmpresa: selectedEmpresaId ?? '',
          infoTributaria: InfoTributaria(
              ambiente: tipoAmbiente?.codigo ?? '',
              tipoEmision: tipoEmision?.codigo ?? '',
              razonSocial: empresa.razonSocial,
              nombreComercial: empresa.nombreComercial,
              ruc: empresa.ruc,
              claveAcceso: claveAccesoFinal,
              codDoc: tipoComprobante ?? 'Desconocido',
              estab: establecimiento,
              ptoEmi: puntoEmision,
              secuencial: numeroComprobante,
              dirMatriz: empresa.direccion),
          infoFactura: InfoFactura(
              fechaEmision: obtenerFechaFormatoNormal(),
              dirEstablecimiento: sucursal.direccion,
              contribuyenteEspecial: empresa.contribuyenteEspecial ?? '',
              obligadoContabilidad: isContribuyenteEspecial,
              tipoIdentificacionComprador:
                  selectedClient?.tipoIdentificacion ?? '',
              guiaRemision: secuencialFactura,
              razonSocialComprador:
                  '${selectedClient?.nombre} ${selectedClient?.apellido}',
              identificacionComprador: selectedClient?.identificacion ?? '',
              direccionComprador: selectedClient?.direccion ?? '',
              totalSinImpuestos: subtotalSinImpuestos,
              totalDescuento: '0.00',
              totalConImpuestos: listaImpuestos.map(
                (impuesto) {
                  return TotalImpuesto(
                      codigo: impuesto.sriCodigo,
                      codigoPorcentaje: impuesto.codigoPorcentaje,
                      baseImponible: impuesto.baseImponible.toStringAsFixed(2),
                      valor: impuesto.valor.toStringAsFixed(2));
                },
              ).toList(),
              propina: '',
              importeTotal: totalPago.total,
              moneda: 'DOLAR',
              pagos: [
                Pago(
                    formaPago: formaPago.codigo ?? '',
                    total: totalPago.total,
                    plazo: '1',
                    unidadTiempo: '30'),
              ],
              valorRetIva: '',
              valorRetRenta: ''),
          detalles: listaProductosConCantidad.map(
            (productoFactura) {
              return Detalle(
                  codigoPrincipal: productoFactura.codigo,
                  codigoAuxiliar: productoFactura.codigo,
                  descripcion: productoFactura.nombre,
                  cantidad: productoFactura.cantidad.toStringAsFixed(2),
                  precioUnitario:
                      productoFactura.precioUnitario.toStringAsFixed(2),
                  descuento: '0.00',
                  precioTotalSinImpuesto: (productoFactura.cantidad *
                          productoFactura.precioUnitario)
                      .toStringAsFixed(2),
                  detallesAdicionales: [],
                  impuestos: listaImpuestosByProducto.map(
                    (impuesto) {
                      return Impuesto(
                          codigo: impuesto.sriCodigo,
                          codigoPorcentaje: impuesto.codigoPorcentaje,
                          tarifa: impuesto.tarifa,
                          baseImponible:
                              impuesto.baseImponible.toStringAsFixed(2),
                          valor: impuesto.valor.toStringAsFixed(2));
                    },
                  ).toList());
            },
          ).toList(),
          infoAdicional: [],
          timestamp: '');

      final nueva = facturaXML;

      final facturaResult = await ref.read(createFacturaStateProvider(factura).future);

      if (facturaResult != null && facturaResult.uid.isNotEmpty) {
        await Future.wait(listaProductosConCantidad.map((producto) =>
            ref.read(productosUseCaseProvider).updateStockProducto(
                  idProducto: producto.productoId,
                  stock: producto.cantidad.toString(),
                )));

        ref.read(incrementarSecuencialProvider(puntoEmisionId ?? ''));

        detallesAsyncValue.when(
          data: (detallesList) {
            ref.read(lastGeneratedListaPagoProvider.notifier).state =
                detallesList;
          },
          loading: () {
            print('Cargando detalles...');
          },
          error: (error, stackTrace) {
            print('Error al cargar detalles: $error');
          },
        );

        // await ref.read(ttsProvider.notifier).speak("Espera un momento, se está imprimiendo la factura");
        
        bytes += await generateInvoiceContent(
            generator, facturaResult, selectedClient!, empresa);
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
      await sendPaymentConfirmationNotification(
        facturaId: facturaResult.numeroFactura,
        empresaId: selectedEmpresaId ?? '',
        pagoTotal: double.parse(totalPago.total),
      );

        resetProviders(ref);
        ref.read(showNoResultsProvider.notifier).state = false;
        ref.read(productosResultadosProvider.notifier).state = [];
        ref.read(selectedClientIdProvider.notifier).state = null;
        ref.read(selectedClientProvider.notifier).state = null;

        ref.read(lastGeneratedFacturaProvider.notifier).state = facturaResult;
        ref.read(lastGeneratedSelectedIdClientProvider.notifier).state = selectedClient;
        ref.read(lastGeneratedFacturaXMLProvider.notifier).state = facturaXML;
        ref.read(facturaProcesadaExito.notifier).state = true;
        ref.read(paymentStateNotifierProvider.notifier).state = PaymentState();
        ref.read(splashScreenStateProvider.notifier).state = true;
        
        AppRouter.go(context, RouterNames.facturacionSuccess);
        await ref.read(ttsProvider.notifier).speak("Porfavor, Pase a la caja 10 con tus productos.");
        
      } else {
        throw Exception('Error al crear la factura.');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      _hideLoadingOverlay();
      AppRouter.go(context, RouterNames.facturacionSuccess);
        await ref.read(ttsProvider.notifier).speak("Porfavor, Pasa a la caja 10 con tus productos.");

      // Navigator.of(context).pop();
    }
  }


  @override
  Widget build(BuildContext context) {
    final puntoEmisionId = ref.watch(selectedPuntoEmisionProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final totalImpuestos = ref.watch(totalImpuestosProvider);
    final impuestosByProducto = ref.watch(impuestosByProductoProvider);
    final formaPago = ref.watch(paymentStateNotifierProvider);
    final totalPago = ref.watch(totalPagoProvider);
    final currentUserAsync = ref.watch(currentUserStateProvider);

     if (currentUserAsync.isLoading ) {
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

    // Providers para obtener los detalles de empresa, sucursal, punto de emisión y secuencial
    final empresaAsyncValue =
        ref.watch(empresaDetailStateProvider(selectedEmpresaId));
    final sucursalAsyncValue =
        ref.watch(sucursalDetailStateProvider(selectedSucursalId));
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(selectedSucursalId));
    final secuencialAsyncValue =
        ref.watch(secuencialFacturaProvider(puntoEmisionId));

    // Mostrar el botón con la información completa
    return empresaAsyncValue.when(
      data: (empresa) {
        return sucursalAsyncValue.when(
          data: (sucursal) {
            return puntosEmisionAsync.when(
              data: (puntosEmision) {
                // Buscar el punto de emisión seleccionado
                final puntoSeleccionado = puntosEmision.firstWhere(
                  (punto) => punto.uid == puntoEmisionId,
                  orElse: () => puntosEmision.first,
                );

                return secuencialAsyncValue.when(
                  data: (secuencial) {
                    // Formato completo de establecimiento-numero-secuencial
                    final formatoFactura =
                        '${sucursal.establecimiento}-${puntoSeleccionado.numero}-${secuencial.toString().padLeft(9, '0')}';

                    // Enviar toda la información necesaria a _confirmPayment
                    return GestureDetector(
                      onTap: widget.isButtonEnabled
                          ? () => confirmPayment(
                              context,
                              ref,
                              formatoFactura,
                              empresa,
                              sucursal,
                              puntoSeleccionado,
                              totalImpuestos,
                              impuestosByProducto,
                              formaPago,
                              totalPago,
                              currentUser.id)
                          : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 30),
                        decoration: BoxDecoration(
                          gradient: widget.isButtonEnabled
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF6A1B9A),
                                    Color(0xFF8E24AA)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.grey.shade900,
                                    Colors.grey.shade900
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: widget.isButtonEnabled
                              ? [
                                  BoxShadow(
                                    color:
                                        Colors.purple.shade700.withOpacity(0.4),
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
                                  ? const Icon(Icons.payment,
                                      color: Colors.white)
                                  : const Icon(Icons.lock_rounded,
                                      color: Colors.white),
                              const SizedBox(width: 8),
                              Text(
                                'Confirmar Pago',
                                style:
                                    context.typography.headlineMedium?.copyWith(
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
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (error, stack) =>
                      Text('Error al obtener secuencial: $error'),
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (error, stack) =>
                  Text('Error al obtener puntos de emisión: $error'),
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => Text('Error al obtener sucursal: $error'),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('Error al obtener empresa: $error'),
    );
  }


  /// Método público para disparar el pago
  Future<void> triggerPayment() async {
    if (!widget.isButtonEnabled) return;

    // Obtenemos los valores de los streams
    final puntoEmisionId = ref.read(selectedPuntoEmisionProvider);
    final selectedSucursalId = ref.read(selectedSucursalProvider);
    final selectedEmpresaId = ref.read(selectedEmpresaProvider);
    final totalImpuestos = ref.read(totalImpuestosProvider);
    final impuestosByProducto = ref.read(impuestosByProductoProvider);
    final formaPago = ref.read(paymentStateNotifierProvider);
    final totalPago = ref.read(totalPagoProvider);
    final currentUserAsync = ref.read(currentUserStateProvider);

    if (currentUserAsync.isLoading) return; // Aseguramos que el usuario esté cargado

    final currentUser = currentUserAsync.value;

    if (puntoEmisionId == null ||
        selectedSucursalId == null ||
        selectedEmpresaId == null ||
        currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Faltan datos para completar el pago')),
      );
      return;
    }

    final empresaAsyncValue =
        await ref.read(empresaDetailStateProvider(selectedEmpresaId).future);
    final sucursalAsyncValue =
        await ref.read(sucursalDetailStateProvider(selectedSucursalId).future);
    final puntosEmisionAsync =
        await ref.read(puntosEmisionBySucursalProvider(selectedSucursalId).future);
    final secuencialAsyncValue =
        await ref.read(secuencialFacturaProvider(puntoEmisionId).future);

    final puntoSeleccionado = puntosEmisionAsync.firstWhere(
      (punto) => punto.uid == puntoEmisionId,
      orElse: () => puntosEmisionAsync.first,
    );

    final formatoFactura =
        '${sucursalAsyncValue.establecimiento}-${puntoSeleccionado.numero}-${secuencialAsyncValue.toString().padLeft(9, '0')}';

    try {
      _showLoadingOverlay(context);

      // Lógica del pago
      confirmPayment(
        context,
        ref,
        formatoFactura,
        empresaAsyncValue,
        sucursalAsyncValue,
        puntoSeleccionado,
        totalImpuestos,
        impuestosByProducto,
        formaPago,
        totalPago,
        currentUser.id,
      );

      // Acción exitosa
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pago confirmado exitosamente')),
      );
    } catch (e) {
      // Manejo de errores
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al confirmar el pago: $e')),
      );
    } finally {
      _hideLoadingOverlay();
    }
  }
}


