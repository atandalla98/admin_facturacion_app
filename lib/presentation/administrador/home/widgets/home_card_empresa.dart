import 'package:admin_facturacion_app/core/design/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../empresa/state/empresa_state.dart';
import '../../profile/widgets/msg_no_empresa.dart';
import '../../sucursal/state/sucursal_state.dart';
import '../empresa_sucursal/empresa_seleccion_page.dart';
import '../empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../empresa_sucursal/sucursal_seleccion_page.dart';

class HomeEmpresaCard extends ConsumerWidget {
  const HomeEmpresaCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);
    final selectedPuntoEmisionId = ref.watch(selectedPuntoEmisionProvider);

    // Verificar que los IDs seleccionados no sean nulos antes de observar los detalles
    if (selectedEmpresaId == null ||
        selectedSucursalId == null ||
        selectedPuntoEmisionId == null) {
      return const MsgNoEmpresa();
    }

    // Observar los detalles de la empresa y sucursal seleccionadas
    final empresaAsyncValue =
        ref.watch(empresaDetailStateProvider(selectedEmpresaId));
    final sucursalAsyncValue =
        ref.watch(sucursalDetailStateProvider(selectedSucursalId));

    // Observar la lista de puntos de emisión para la sucursal seleccionada
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(selectedSucursalId));

    return empresaAsyncValue.when(
      data: (empresa) {
        return _buildEmpresaContent(context, empresa, sucursalAsyncValue,
            puntosEmisionAsync, selectedPuntoEmisionId);
      },
      loading: () => _buildLoadingState(context),
      error: (error, stack) => _buildErrorState(context, error),
    );
  }

  Widget _buildEmpresaContent(
    BuildContext context,
    Empresa empresa,
    AsyncValue<Sucursal> sucursalAsyncValue,
    AsyncValue<List<PuntosEmision>> puntosEmisionAsync,
    String selectedPuntoEmisionId,
  ) {
    return SizedBox(
      height: ScreenSize.height(context) * 0.144,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(
            color:Color.fromARGB(255, 41, 117, 179),
            // Color.fromARGB(255, 28, 74, 112),
            width: 5,
          ),
        ),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        empresa.nombreComercial,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.03,
                                  fontWeight: FontWeight.bold,
                                  color: context.theme.colorScheme.onSurface,
                                ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 4),
                      sucursalAsyncValue.when(
                        data: (sucursal) => Text(
                          sucursal.nombre,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                fontSize: MediaQuery.of(context).size.width * 0.02,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 133, 133, 132),
                              ),
                        ),
                        loading: () => const CircularProgressIndicator(),
                        error: (error, stack) =>
                            const Text("Error al cargar sucursal"),
                      ),
                      const SizedBox(height: 4),
                      // Mostrar el formato `001-(002)-00000000001`
                      sucursalAsyncValue.when(
                        data: (sucursal) => puntosEmisionAsync.when(
                          data: (puntosEmision) {
                            final puntoSeleccionado = puntosEmision.firstWhere(
                              (punto) => punto.uid == selectedPuntoEmisionId,
                              orElse: () => puntosEmision.first,
                            );

                            return Text(
                              '${sucursal.establecimiento}-${puntoSeleccionado.numero}-00000000${puntoSeleccionado.secuencial}',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontSize: MediaQuery.of(context).size.width * 0.01,
                                    fontWeight: FontWeight.bold,
                                    color: const Color.fromARGB(
                                        255, 133, 133, 132),
                                  ),
                            );
                          },
                          loading: () => const CircularProgressIndicator(),
                          error: (error, stack) =>
                              const Text("Error al cargar puntos de emisión"),
                        ),
                        loading: () => const CircularProgressIndicator(),
                        error: (error, stack) =>
                            const Text("Error al cargar sucursal"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: const BoxDecoration(
                color:Color.fromARGB(255, 41, 117, 179),
                // Color.fromARGB(255, 28, 74, 112),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Text(
                  'Empresa',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: MediaQuery.of(context).size.width * 0.025,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Estado de carga con animación de shimmer
  Widget _buildLoadingState(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      color: Theme.of(context).cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildShimmerBox(width: 150, height: 24),
            const SizedBox(height: 16),
            Divider(color: Theme.of(context).dividerColor),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 250, height: 20),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 200, height: 20),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 180, height: 20),
          ],
        ),
      ),
    );
  }

  // Estado de error
  Widget _buildErrorState(BuildContext context, Object error) {
    return Center(
      child: Text(
        "Error al cargar la empresa: ${error.toString()}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }

  // Método helper para construir cajas de shimmer
  Widget _buildShimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
