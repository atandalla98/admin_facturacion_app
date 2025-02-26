import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/core.dart';
import '../../deuna_api/payment_deuna_screen.dart';
import '../../domain/domain.dart';

import '../administrador/home/models/producto_api_model.dart';
import '../administrador/settingsSRI/models/forma_pago.dart';
import '../administrador/settingsSRI/providers/forma_pago_state.dart';
import '../administrador/home/widgets/home_cliente_selector.dart';
import 'provider/formas_pago_api.dart';
import 'state/detalle_factura_state.dart';
import 'state/detalle_product_order_state.dart';
import 'state/payment_state.dart';
import 'widgets/card_detalle_by_producto.dart';
import 'widgets/confirm_payment_button.dart';
import 'widgets/productos_cardview__read.dart';
import 'widgets/widgets.dart';

class FacturacionDetailPage extends ConsumerWidget {
  const FacturacionDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final cantidades = ref.watch(cantidadesProvider);
    final paymentState = ref.watch(paymentStateNotifierProvider);
    final paymentNotifier = ref.watch(paymentStateNotifierProvider.notifier);
    final selectedClient = ref.watch(selectedClientProvider);

    // Calculamos el total al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      paymentNotifier.calculateTotal(productosSeleccionados, cantidades);
    });

    const appBarTitle = 'Detalle de Compra';

    return CommonPageScaffold(
      title: appBarTitle,
      automaticallyImplyLeading: false,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            shape: BoxShape.rectangle, // Botón redondo
            gradient: const LinearGradient(
              colors: [
                Color.fromARGB(255, 123, 123, 123), // Verde claro
                Color.fromARGB(255, 123, 123, 123), // Verde oscuro
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(2, 4), // Sombra en diagonal
              ),
            ],
          ),
          padding: const EdgeInsets.all(
              15), // Espaciado interno para que sea más grande
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_back,
                size: ScreenSize.height(context) * 0.03,
                color: Colors.white, // Ícono blanco
              ),
            ],
          ),
        ),
      ),
      withPadding: false,
      child: Column(
        children: [
          // Contenido principal con desplazamiento
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ClientSelectionScreen(),
                  BuildTotal(
                    subtotal: paymentState.subtotal,
                    ivaTotal: paymentState.ivaTotal,
                    total: paymentState.total,
                  ),
                  const SizedBox(height: 10),
                  ProductosCardViewContainerRead(),
                ],
              ),
            ),
          ),
          // Contenedor fijo en la parte inferior
          if (selectedClient != null)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 0, 0, 0),
                    borderRadius: const BorderRadius.only(),
                    border: Border.all(
                      color: const Color.fromARGB(255, 0, 0, 0),
                      width: 8.0,
                    ),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text(
                          'Selecciona una forma de pago para continuar.',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.width * 0.025,
                            fontWeight: FontWeight.bold,
                            color: context.theme.colorScheme.surface,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildPaymentMethodCards(
                        context,
                        ref,
                      ),
                      const SizedBox(height: 10),
                      ConfirmPaymentButton(
                        selectedClient: selectedClient,
                        productosSeleccionados: productosSeleccionados,
                        cantidades: cantidades,
                        isButtonEnabled: _isConfirmButtonEnabled(paymentState),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  // Verifica si el botón de Confirmar Pago debe estar habilitado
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

  Widget _buildPaymentMethodCards(
    BuildContext context,
    WidgetRef ref,
  ) {
    final formasPagoAsync = ref.watch(formasPagoProvider);
    final serviciosBancariosAsync = ref.watch(serviciosBancariosProvider);

    return formasPagoAsync.when(
      data: (formasPago) {
        final screenWidth = MediaQuery.of(context).size.width;
        final formasFiltradas =
            formasPago.where((forma) => forma.id != 16).toList();

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Wrap(
            spacing: screenWidth * 0.02,
            runSpacing: screenWidth * 0.02,
            children: formasFiltradas.map((forma) {
              final isPagosDigitales = forma.id == 13; // Solo "PAGOS DIGITALES"

              // Solo para "PAGOS DIGITALES", verificamos si debe cambiar a "DEUNA"
              final bool isDeuna = isPagosDigitales &&
                  serviciosBancariosAsync.maybeWhen(
                    data: (servicios) =>
                        servicios.length == 1 &&
                        servicios.first.descripcion.toUpperCase() == 'DEUNA',
                    orElse: () => false,
                  );

              final simplifiedTitle = isDeuna
                  ? "DEUNA"
                  : forma.descripcion.contains("TARJETA DE")
                      ? "TARJETA"
                      : forma.descripcion;

              final icon = forma.id == 1
                  ? Icons.money
                  : forma.id == 19
                      ? Icons.credit_card
                      : Icons.safety_check;

              return GestureDetector(
                onTap: () {
                  if (isPagosDigitales) {
                    serviciosBancariosAsync.whenData((servicios) {
                      if (servicios.length > 1) {
                        // Mostrar selección de servicio bancario
                        _mostrarDialogoSeleccionServicio(context, servicios);
                      } else if (servicios.length == 1) {
                        // Si solo hay un servicio bancario (DEUNA), abrir directamente
                        final unicoServicio = servicios.first;
                        if (unicoServicio.descripcion.toUpperCase() ==
                            'DEUNA') {
                          _abrirDeunaScreen(context);
                        }
                      }
                    });
                  }
                },
                child: Container(
                  width: screenWidth * 0.25,
                  padding: EdgeInsets.all(screenWidth * 0.03),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(screenWidth * 0.03),
                    gradient: isDeuna
                        ? const LinearGradient(
                            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isDeuna
                        ? null
                        : Colors
                            .grey.shade800, // Color normal cuando no es DEUNA
                    boxShadow: [
                      BoxShadow(
                        color:
                            isDeuna ? Colors.purple.shade700 : Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      isDeuna
                          ? Image.asset(
                              'assets/images/deuna.png',
                              width: screenWidth * 0.08,
                              fit: BoxFit.contain,
                            )
                          : Icon(
                              icon,
                              size: screenWidth * 0.08,
                              color: Colors.white,
                            ),
                      const SizedBox(height: 8),
                      Text(
                        simplifiedTitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.02,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text('Error: $error')),
    );
  }

  void _mostrarDialogoSeleccionServicio(
      BuildContext context, List<ServicioBancario> servicios) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Seleccione un servicio bancario"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: servicios.map((servicio) {
              return ListTile(
                title: Text(servicio.descripcion),
                onTap: () {
                  Navigator.pop(context);
                  if (servicio.descripcion.toUpperCase() == 'DEUNA') {
                    _abrirDeunaScreen(context);
                  } else {
                    print("Procesando pago con: ${servicio.descripcion}");
                  }
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _abrirDeunaScreen(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.8,
            child: PaymentDeunaScreen(),
          ),
        );
      },
    );
  }

  // Método para construir una tarjeta de pago individual
  Widget _buildPaymentCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    bool isImage = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          // Cambiar a gradiente morado solo si "Deuna!" está seleccionada
          gradient: title == "DEUNA" && isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: title == "DEUNA"
              ? (isSelected
                  ? null
                  : Colors
                      .grey.shade800) // Mantener gris si no está seleccionada
              : (isSelected ? const Color(0xFF4CAF50) : Colors.grey.shade800),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: title == "DEUNA"
                    ? Colors.purple.shade700
                    : Colors.green.shade700,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            const BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              !isImage
                  ? Icon(icon,
                      size: ScreenSize.width(context) * 0.08,
                      color: Colors.white)
                  : Image.asset(
                      'assets/images/deuna.png',
                      scale: ScreenSize.width(context) * 0.008 / 2,
                      // scale: ScreenSize.width(context) * 0.01,
                    ),
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenSize.width(context) * 0.018,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Mostrar el modal con el código QR y otra información
  void _showQrModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Pago con Deuna!',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/deuna_qr.jpg',
                height: 150,
                width: 150,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              Text(
                'Escanea este código QR para completar tu pago de forma segura.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: Colors.green.shade500,
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cerrar',
                style: context.typography.headlineSmall
                    ?.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardForm(BuildContext context,
      PaymentStateNotifier paymentNotifier, PaymentState paymentState) {
    final cardState = paymentState.creditCardState;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Datos de la Tarjeta',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        TextField(
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            labelText: 'Número de Tarjeta',
          ),
          onChanged: (value) {
            paymentNotifier.updateCreditCard(
                value, cardState?.expiryDate ?? '', cardState?.cvv ?? '');
          },
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.datetime,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelText: 'Fecha de Expiración (MM/AA)',
                ),
                onChanged: (value) {
                  paymentNotifier.updateCreditCard(
                      cardState?.cardNumber ?? '', value, cardState?.cvv ?? '');
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  labelText: 'CVV',
                ),
                onChanged: (value) {
                  paymentNotifier.updateCreditCard(cardState?.cardNumber ?? '',
                      cardState?.expiryDate ?? '', value);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class BuildTotal extends ConsumerWidget {
  final double subtotal;
  final double ivaTotal;
  final double total;
  const BuildTotal(
      {super.key,
      required this.subtotal,
      required this.ivaTotal,
      required this.total});

  @override
  Widget build(BuildContext context, ref) {
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);
    final total = ref.watch(totalProductOrderProvider);

    return SizedBox(
      height: ScreenSize.height(context) * 0.18,
      child: Card(
        margin: EdgeInsets.zero,
        color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.5),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
            crossAxisAlignment:
                CrossAxisAlignment.center, // Centra horizontalmente
            children: [
              Text(
                'Detalle de Pago',
                style: context.typography.headlineMedium?.copyWith(
                    fontSize: ScreenSize.width(context) * 0.02,
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8), // Espaciado entre elementos
              _buildDetailRow(context, 'Subtotal', total.subtotal.toString()),
              _buildDetailRow(context, 'IVA', total.impuestos.toString()),
              _buildDetailRow(context, 'Total a Pagar', total.total.toString()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: context.typography.headlineMedium?.copyWith(
                fontSize: ScreenSize.height(context) * 0.015,
                fontWeight: FontWeight.bold),
          ),
          Text(
            '\$${amount}',
            style: TextStyle(
                fontSize: ScreenSize.height(context) * 0.015,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

//
Widget _buildProductList(
    List<Producto> productosSeleccionados, Map<Producto, int> cantidades) {
  return Column(
    children: productosSeleccionados.map((producto) {
      final cantidad = cantidades[producto] ?? 1;
      final precio = double.parse(producto.precio);
      final ivaquemado = '12';
      final iva = double.parse(ivaquemado) / 100;

      final subtotalProducto = precio * cantidad;
      final ivaProducto = subtotalProducto * iva;
      final totalProducto = subtotalProducto + ivaProducto;

      return Card(
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 5),
        child: ListTile(
          title: Text(producto.nombre),
          subtitle: Text('Cantidad: $cantidad'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Precio: \$${precio.toStringAsFixed(2)}'),
              Text('IVA: ${ivaquemado}%'),
              Text('Total: \$${totalProducto.toStringAsFixed(2)}'),
            ],
          ),
        ),
      );
    }).toList(),
  );
}

void _showProductoDetailInfo(
    BuildContext context, List<ProductoApiModel> productosSeleccionados) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        backgroundColor:
            Theme.of(context).colorScheme.surface.withOpacity(0.95),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Center(
                      child: Text(
                        'Detalle de Productos',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.03),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Mostrar cada producto en el modal
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: productosSeleccionados.length,
                      itemBuilder: (context, index) {
                        return CardDetalleProducto(
                            producto: productosSeleccionados[index]);
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Botón de cierre en la esquina superior derecha
            Positioned(
              top: 20,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 164, 164, 164),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 2,
                        offset: const Offset(1, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.width * 0.03,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

// Método auxiliar para definir la prioridad de cada forma de pago
int _getPaymentPriority(FormaPagoSRIDataModel forma) {
  if (forma.codigo == '01') {
    return 1; // Efectivo
  } else if (forma.codigo == '19') {
    return 2; // Tarjeta de crédito
  } else if (forma.nombre.toUpperCase() == 'DEUNA') {
    return 3; // Deuna
  } else {
    return 4; // Otras formas de pago
  }
}
