import 'package:admin_facturacion_app/core/routing/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/core.dart';
import '../../../domain/entity/entity.dart';
import '../../facturacion/reportes_ventas_grafico.dart';
import '../../facturacion/state/factura_state.dart';
import '../../facturacion/utils/send_payment_notification.dart';
import '../../facturacion/widgets/upload_firma_electronica_container.dart';
import '../../shared/shared.dart';
import '../profile/state/profile_state.dart';
import '../settings/model/menu_config.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../../data/data.dart';
import '../sucursal/state/sucursal_state.dart';
import 'empresa_sucursal/empresa_seleccion_page.dart';
import 'empresa_sucursal/puntos_emision_seleccion_page.dart';
import 'empresa_sucursal/sucursal_seleccion_page.dart';
import 'service/notification_riverpod.dart';
import 'widgets/build_qr_view.dart';
import 'widgets/button_configuracion_pos.dart';

class HomeAdminScreenPage extends ConsumerStatefulWidget {
  const HomeAdminScreenPage({super.key});

  @override
  HomeAdminScreenPageState createState() => HomeAdminScreenPageState();
}

class HomeAdminScreenPageState extends ConsumerState<HomeAdminScreenPage> {
  bool isCardExpanded = false; // Estado de expansión del card

  @override
  Widget build(BuildContext context) {
    final idEmpresa = ref.watch(selectedEmpresaProvider);
    final currentUserAsync = ref.watch(currentUserStateProvider);

    if (currentUserAsync.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    final currentUser = currentUserAsync.value!;

    return CommonPageScaffold(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 8,
                  child: Text('${currentUser.name} ',
                      style: GoogleFonts.mochiyPopOne(fontSize: 18)),
                ),
                const Spacer(),
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero, // Sin margen interno
                        visualDensity: VisualDensity.compact, // Ajuste compacto
                        icon: Icon(
                          Icons.person_rounded,
                          color: context.theme.colorScheme.onSurface,
                        ),
                        onPressed: () async {
                          AppRouter.go(
                            context,
                            RouterNames.userProfilePage,
                            pathParameters: {
                              'userId': currentUser.uid,
                            },
                          );
                        },
                      ),
                      Text('Perfil',
                          style: GoogleFonts.mochiyPopOne(
                              fontSize: 10, height: 0.5)),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.notifications_rounded,
                            color: context.theme.colorScheme.onSurface,
                          ),
                          onPressed: () {
                            final empresaId =
                                ref.watch(selectedEmpresaProvider);
                            if (empresaId != null) {
                              AppRouter.go(
                                context,
                                RouterNames.notificacionesPage,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Por favor, selecciona una empresa.')),
                              );
                            }
                          },
                        ),
                        Text(
                          'Push',
                          style: GoogleFonts.mochiyPopOne(
                              fontSize: 10, height: 0.5),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Consumer(
                        builder: (context, ref, _) {
                          final idEmpresa =
                              ref.watch(selectedEmpresaProvider) ?? '';
                          if (idEmpresa.isEmpty) {
                            return const SizedBox(); // Si no hay empresa, no muestra notificaciones
                          }
                          final notificationCount = ref.watch(
                              notificationCountProvider(idEmpresa ?? ''));
                          return Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color.fromARGB(255, 251, 143, 27),
                            ),
                            child: Center(
                              child: Text(
                                '$notificationCount',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   mainAxisSize: MainAxisSize.min,
                //   children: [
                //     IconButton(
                //       padding: EdgeInsets.zero, // Sin margen interno
                //       visualDensity: VisualDensity.compact, // Ajuste compacto
                //       icon: Icon(
                //         Icons.logout_outlined,
                //         color: context.theme.colorScheme.onSurface,
                //       ),
                //       onPressed: () async {
                //         ref.read(signOutProvider);
                //         final prefs = await SharedPreferences.getInstance();
                //         prefs.remove('selectedEmpresaId');
                //         prefs.remove('selectedSucursalId');
                //         prefs.remove('selectedPuntoEmisionId');
                //         prefs.remove('userRole');
                //         ref.read(selectedEmpresaProvider.notifier).state = null;
                //         ref.read(selectedSucursalProvider.notifier).state =
                //             null;
                //         ref.read(selectedPuntoEmisionProvider.notifier).state =
                //             null;
                //       },
                //     ),
                //     Text('Salir',
                //         style: GoogleFonts.mochiyPopOne(
                //             fontSize: 10, height: 0.5)),
                //   ],
                // ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          // Card Expandable

          buildExpandableCardFacturas(context),

          //_buildExpandableCardFacturas(context),
          const SizedBox(height: 10),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth < 600 ? 2 : 4;
                final cardWidth = constraints.maxWidth / crossAxisCount;

                return ListView(
                  children: [
                    // Agrega el widget _buildExpandableCardFacturas como el primer elemento

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: UploadFirmaElectronicaContainer(
                        type: FileTypeFactura.file,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    //   child: _buildExpandableCard(context),
                    // ),
                    // const SizedBox(height: 6),

                    ReportesVentasGrafico(
                      idEmpresa: idEmpresa ?? '',
                    ),

                    ButtonConfiguracionPos(),

                    // IconButton(
                    //   icon: const Icon(Icons.notification_add),
                    //   onPressed: () async {
                    //     await sendPaymentConfirmationNotification(
                    //       facturaId: '001001000000003',
                    //       empresaId: idEmpresa ?? '',
                    //       pagoTotal: 25.80,
                    //     );
                    //   },
                    // )
                    // Renderiza el GridView como un segundo elemento
                    // GridView.builder(
                    //   physics: const NeverScrollableScrollPhysics(),
                    //   shrinkWrap: true,
                    //   padding: const EdgeInsets.all(1.0),
                    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //     crossAxisCount: crossAxisCount,
                    //     childAspectRatio: cardWidth / (cardWidth + 1),
                    //     crossAxisSpacing: 12.0,
                    //     mainAxisSpacing: 12.0,
                    //   ),
                    //   itemCount: menuItemsConfig.length,
                    //   itemBuilder: (context, index) {
                    //     final menuItem = menuItemsConfig[index];
                    //     return _buildMenuCard(context, menuItem);
                    //   },
                    // ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildExpandableCardFacturas(BuildContext context) {
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final facturasAsync =
        ref.watch(facturasStateProvider(selectedEmpresaId ?? ''));

    return facturasAsync.when(
      data: (facturas) {
        if (facturas.isEmpty) {
          // Manejo de caso cuando no hay facturas
          return GestureDetector(
            onTap: () {
              AppRouter.go(
                context,
                RouterNames.facturasPage,
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10.0),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 222, 90, 78),
                    Color.fromARGB(255, 255, 163, 24),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Resumen de Ventas',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'No hay facturas disponibles.',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Lottie.asset(
                    'assets/animations/bee-lottie2.json',
                    width: 60,
                    height: 60,
                  ),
                ],
              ),
            ),
          );
        }

        // Si hay facturas, calcula los valores
        final totalFacturas = facturas.length;
        final totalVentas = facturas.fold<double>(
          0.0,
          (previousValue, factura) {
            final total = double.tryParse(factura.total) ?? 0.0;
            return previousValue + total;
          },
        );

        return GestureDetector(
          onTap: () {
            context.go('/facturas');
            // AppRouter.go(
            //   context,
            //   RouterNames.facturasPage,
            // );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10.0),
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromARGB(255, 222, 90, 78),
                  Color.fromARGB(255, 255, 163, 24),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Resumen de Ventas',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Facturas acumuladas: $totalFacturas',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Ventas totales: \$${totalVentas.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Lottie.asset(
                  'assets/animations/bee-lottie2.json',
                  width: 60,
                  height: 60,
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (error, stackTrace) => const Center(
        child: Text('Error al cargar los datos'),
      ),
    );
  }

  Widget _buildExpandableCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                isCardExpanded = !isCardExpanded;
              });
            },
            child: ListTile(
              leading: const Icon(Icons.qr_code_2_outlined, size: 40),
              title: const Text(
                'Escanea el siguiente código QR para acceder a tu punto de venta',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              trailing: Icon(
                isCardExpanded ? Icons.expand_less : Icons.expand_more,
              ),
            ),
          ),
          if (isCardExpanded) _buildSucursalPuntosQr(context, ref)
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, MenuConfig menuItem) {
    return InkWell(
      onTap: () {
        AppRouter.go(context, menuItem.route);
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              menuItem.icon,
              size: 40,
            ),
            const SizedBox(height: 8),
            Text(
              menuItem.label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildSucursalPuntosQr(BuildContext context, WidgetRef ref) {
  final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
  final sucursalesAsync =
      ref.watch(sucursalesByEmpresaStateProvider(selectedEmpresaId ?? ''));

  // Mostrar loader mientras se cargan las sucursales
  if (sucursalesAsync.isLoading) {
    return const CommonPageScaffold(
      title: 'Cargando...',
      child: FullLoaderScreen(),
    );
  }

  final sucursales = sucursalesAsync.value ?? [];

  if (sucursales.isEmpty) {
    return const Center(child: Text('No hay sucursales registradas.'));
  }

  // Verificar si solo hay una sucursal con un único punto de emisión
  if (sucursales.length == 1 && sucursales.first.puntosEmision.length == 1) {
    final sucursal = sucursales.first;
    final unicoPunto = sucursal.puntosEmision.first;

    // Renderizar directamente el QR
    return Center(
      child: buildQrView(context, unicoPunto),
    );
  }

  return SizedBox(
    height: 120, // Altura fija para la lista horizontal
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: sucursales.length,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      itemBuilder: (context, index) {
        final sucursal = sucursales[index];
        return GestureDetector(
          onTap: () {
            final puntosEmision = sucursal.puntosEmision;

            // Lógica para manejar el caso de un único punto de emisión
            if (puntosEmision.isNotEmpty && puntosEmision.length == 1) {
              // Mostrar directamente el QR
              final unicoPunto = puntosEmision.first;
              showDialog(
                context: context,
                builder: (_) => Dialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Código QR para el punto: ${unicoPunto.numero}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        buildQrView(context, unicoPunto),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              // Mostrar el diálogo para seleccionar puntos de emisión
              showDialog(
                context: context,
                builder: (_) => Dialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Puntos de emisión: ${sucursal.nombre}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        _buildPuntosEmision(context, sucursal),
                      ],
                    ),
                  ),
                ),
              );
            }
          },
          child: Card(
            color: context.theme.colorScheme.onSecondary.withOpacity(0.6),
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              width: 180, // Ancho fijo para cada tarjeta
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.store_mall_directory,
                      size: 30, color: context.theme.colorScheme.onSurface),
                  const SizedBox(height: 4),
                  Text(
                    sucursal.nombre,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontWeight: FontWeight.bold, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Establecimiento: ${sucursal.establecimiento}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

Widget _buildPuntosEmision(BuildContext context, SucursalDataModel sucursal) {
  final puntosEmision = sucursal.puntosEmision;

  if (puntosEmision.isEmpty) {
    return const Text('No hay puntos de emisión disponibles.');
  }

  return SizedBox(
    height: 160, // Altura fija para la lista horizontal
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: puntosEmision.length,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemBuilder: (context, index) {
        final punto = puntosEmision[index];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => Dialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Código QR para el punto: ${punto.numero}',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      buildQrView(context, punto),
                    ],
                  ),
                ),
              ),
            );
          },
          child: Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              width: 200, // Ancho fijo para cada tarjeta
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.qr_code, size: 50, color: Colors.green),
                  const SizedBox(height: 8),
                  Text(
                    'Punto: ${punto.numero}',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Secuencial: ${punto.secuencial}',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
