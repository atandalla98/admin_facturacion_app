import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../../../permissions/permissions.dart';
import '../../../facturacion/entity/consumidor_final.dart';
import '../../../facturacion/factura_generar_pdf.dart';
import '../../../facturacion/state/factura_state.dart';
import '../../clientes/state/cliente_state.dart';
import '../../empresa/state/empresa_state.dart';
import '../state/bluetooth_state.dart';
import '../widgets/bottom_sheet_impresora_error.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../../home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../../profile/state/profile_state.dart';
import '../../sucursal/state/sucursal_state.dart';

class FacturasPage extends ConsumerWidget {
  const FacturasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Suponiendo que tienes un provider que devuelve la lista de facturas
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final facturasAsyncValue =
        ref.watch(facturasStateProvider(selectedEmpresaId ?? ''));
    const appBarTitle = 'Lista de Facturas';

    return CommonPageScaffold(
      title: appBarTitle,
      child: facturasAsyncValue.when(
        data: (facturas) {
          if (facturas.isEmpty) {
            return const Center(child: Text('No hay facturas disponibles'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(0),
            itemCount: facturas.length,
            itemBuilder: (context, index) {
              final factura = facturas[index];
              return FacturaCard(factura: factura);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Error al cargar las facturas: $error')),
      ),
    );
  }
}

class FacturaCard extends ConsumerWidget {
  final Factura factura;

  const FacturaCard({required this.factura, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Control de cliente "Consumidor Final"
    if (factura.idCliente == "final-consumidor") {
      return _buildFacturaCard(context, factura, ref,
          cliente: "Consumidor Final");
    }

    // Obtenemos el cliente mediante el provider
    final clienteAsyncValue =
        ref.watch(clienteDetailStateProvider(factura.idCliente));

    return clienteAsyncValue.when(
      data: (cliente) => _buildFacturaCard(
        context,
        factura,
        ref,
        cliente: '${cliente.nombre} ${cliente.apellido}',
      ),
      loading: () => _buildFacturaCard(
        context,
        factura,
        ref,
        cliente: "Cargando cliente...",
      ),
      error: (error, stackTrace) => _buildFacturaCard(
        context,
        factura,
        ref,
        cliente: "Cliente no disponible",
      ),
    );
  }

  Widget _buildFacturaCard(BuildContext context, Factura factura, WidgetRef ref,
      {required String cliente}) {
    final isLoading = ref.watch(buttonLoadingProvider(factura.uid));
    final currentUser = ref.watch(currentUserStateProvider);
    final permissions = ref.watch(permissionsProvider);
    // final bluetoothState = ref.watch(bluetoothProvider);

    return GestureDetector(
      onTap: () {
        AppRouter.go(
          context,
          RouterNames.detalleFacturaPage,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        child: ClipPath(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[900]!
                      : Colors.grey[200]!,
                  Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[800]!
                      : Colors.grey[100]!,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.black.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Factura',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.grey[400]
                                          : Colors.grey[700],
                                    ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            cliente,
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.white
                                      : Colors.blueGrey,
                                ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            factura.numeroFactura,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.grey[400]
                                          : Colors.grey[700],
                                    ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Column(
                        children: [
                          Text(
                            '\$${factura.total}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${factura.timestamp.day}/${factura.timestamp.month}/${factura.timestamp.year}',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[400],
                                    ),
                          ),
                          const SizedBox(height: 3),
                          Align(
                            alignment: Alignment.centerRight,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 300),
                              opacity: factura.isEnabled ? 1.0 : 0.6,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: factura.isEnabled
                                        ? Colors.green
                                        : Colors.red,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  factura.isEnabled
                                      ? 'Validado SRI'
                                      : 'En Proceso',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      // Botón Compartir
                      TextButton.icon(
                        onPressed: isLoading
                            ? null
                            : () async {
                                ref
                                    .read(buttonLoadingProvider(factura.uid)
                                        .notifier)
                                    .state = true;

                                try {
                                  final empresaId = ref.watch(selectedEmpresaProvider);
                                  final sucursalId = ref.watch(selectedSucursalProvider);

                                  final empresaAsyncValue = ref.watch(
                                      empresaDetailStateProvider(
                                          empresaId ?? ''));
                                  final sucursalAsyncValue = ref.watch(
                                      sucursalDetailStateProvider(
                                          sucursalId ?? ''));

                                           // Verificar si el cliente es "final-consumidor"
                                final clienteAsyncValue = factura.idCliente == "final-consumidor"
                                    ? AsyncData(consumidorFinal) // Usa tu modelo predefinido
                                    : ref.watch(clienteDetailStateProvider(factura.idCliente));
                
                                  if (empresaAsyncValue is AsyncData &&
                                      sucursalAsyncValue is AsyncData &&
                                      clienteAsyncValue is AsyncData) {
                                    final empresa = empresaAsyncValue.value;
                                    final sucursal = sucursalAsyncValue.value;
                                    final cliente = clienteAsyncValue.value;


                                    // Generar y compartir PDF
                                    final pdfFile = await facturaGeneratePdf(
                                      currentUser.value!,
                                      factura,
                                      empresa!,
                                      cliente!,
                                      sucursal!,
                                    );

                                    await Share.shareXFiles(
                                      [XFile(pdfFile.path)],
                                      text: 'Factura generada',
                                    );

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'PDF compartido exitosamente.')),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text('Cargando datos...')),
                                    );
                                  }
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Error al generar el PDF: $e')),
                                  );
                                } finally {
                                  ref
                                      .read(buttonLoadingProvider(factura.uid)
                                          .notifier)
                                      .state = false;
                                }
                              },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 12),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: isLoading
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              )
                            : Icon(
                                Icons.share,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        label: Text(
                          isLoading ? 'Cargando...' : 'Compartir',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Botón XML
                      TextButton.icon(
                        onPressed: () {
                          if (permissions.bluetoothGranted) {
                            AppRouter.go(
                                context, RouterNames.impresoraSettingPage,
                                pathParameters: {'idFactura': factura.uid});
                          }else{
                            showPrinterErrorBottomSheet(context, factura.uid);
                          }
                          
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 12),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .secondary
                              .withOpacity(0.1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          Icons.print,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                        label: Text(
                          'Imprimir',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
           
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Define un StateProvider para controlar el estado del botón
final buttonLoadingProvider =
    StateProvider.family<bool, String>((ref, id) => false);

/// Custom Clipper for ticket-style edges
class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const radius = 10.0;
    const gap = 15.0;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);

    for (double i = 0; i < size.height; i += gap) {
      path.addOval(Rect.fromCircle(
          center: Offset(size.width, i + gap / 2), radius: radius));
    }

    path.lineTo(0, size.height);
    for (double i = 0; i < size.height; i += gap) {
      path.addOval(
          Rect.fromCircle(center: Offset(0, i + gap / 2), radius: radius));
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
