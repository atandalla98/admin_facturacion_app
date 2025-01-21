
import 'package:admin_facturacion_app/domain/entity/entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:flutter_thermal_printer/utils/printer.dart';

import '../core/routing/routing.dart';
import '../data/data.dart';
import '../data/models/factura/producto_factura.dart';
import '../domain/domain.dart';
import '../presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import '../presentation/administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../presentation/administrador/home/state/home_state.dart';
import '../presentation/administrador/home/state/home_text_to_speech_provider.dart';
import '../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../presentation/administrador/home/widgets/detalle_pago/detalle_pago_service.dart';
import '../presentation/administrador/home/widgets/home_cliente_selector.dart';
import '../presentation/administrador/home/widgets/home_input_buscar_producto.dart';
import '../presentation/administrador/settings/widgets/tipo_ambiente_selector.dart';
import '../presentation/administrador/settings/widgets/tipo_emision_selector.dart';
import '../presentation/administrador/settingsSRI/models/comprobante_electronico.dart';
import '../presentation/administrador/settingsSRI/providers/tipo_codigo_numerico_state.dart';
import '../presentation/administrador/sucursal/state/sucursal_state.dart';
import '../presentation/facturacion/facturacion_success.dart';
import '../presentation/facturacion/state/comprobante_state.dart';
import '../presentation/facturacion/state/detalle_factura_state.dart';
import '../presentation/facturacion/state/factura_state.dart';
import '../presentation/facturacion/state/payment_state.dart';
import '../presentation/facturacion/utils/calcular_digito_verificador.dart';
import '../presentation/facturacion/utils/obtener_fecha_formato.dart';
import '../presentation/facturacion/utils/send_payment_notification.dart';
import '../presentation/facturacion/xml/xml_factura.dart';
import '../print_screen.dart';

Future<void> confirmPaymentDeUna(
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


      // Preparar datos básicos
      final profile = await CapabilityProfile.load();
      final generator = Generator(PaperSize.mm80, profile);
      List<int> bytes = [];

      final partes = secuencialFactura.split('-');
      final serie = '${partes[0]}${partes[1]}';
      final establecimiento = serie.substring(0, 3);
      final puntoEmision = serie.substring(3, 6);
      final numeroComprobante = partes[2];

   final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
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
          productosSeleccionados.map((producto) {
        final cantidad = cantidades[producto] ?? 1;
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
        await ref.read(ttsProvider.notifier).speak("Pago Procesado correctamente, Gracias por utilizar zeroAPP.");
        
      } else {
        throw Exception('Error al crear la factura.');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      AppRouter.go(context, RouterNames.facturacionSuccess);
      await ref.read(ttsProvider.notifier).speak("Pago Procesado correctamente, Gracias por utilizar zeroAPP.");

      // Navigator.of(context).pop();
    }
  }
