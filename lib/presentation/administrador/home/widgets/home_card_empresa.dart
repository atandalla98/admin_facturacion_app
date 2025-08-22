import 'package:admin_facturacion_app/core/design/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../empresa/state/empresa_state.dart';
import '../../profile/widgets/msg_no_empresa.dart';
import '../../sucursal/state/sucursal_state.dart';
import '../empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../models/empresa_info_api.dart';
import '../state/home_state.dart';

class HomeEmpresaCard extends ConsumerWidget {
  const HomeEmpresaCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
  
    final empresa = ref.watch(empresaProvider);
    

    // Verificar que los IDs seleccionados no sean nulos antes de observar los detalles
    if (empresa?.idEmpresa == null ||
        empresa?.idSucursal == null ||
        empresa?.idPuntoEmision == null) {
      return const MsgNoEmpresa();
    }

    // Observar los detalles de la empresa y sucursal seleccionadas
    final empresaAsyncValue =
        ref.watch(empresaDetailStateProvider(empresa?.idEmpresa ?? ''));
    final sucursalAsyncValue =
        ref.watch(sucursalDetailStateProvider(empresa?.idSucursal ?? ''));

    // Observar la lista de puntos de emisión para la sucursal seleccionada
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(empresa?.idSucursal ?? ''));

        return _buildEmpresaContent(context, empresa!
          );
  }

  Widget _buildEmpresaContent(
    BuildContext context,
    EmpresaInfoApi empresa,
  ) {
    return SizedBox(
      height: ScreenSize.height(context) * 0.144,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(
            color:Color.fromARGB(255, 66, 141, 202),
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
                      Text(
                          'MEDICAMPHARMA\tBOYACA',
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
                      const SizedBox(height: 4),
                      Text(
                              '${empresa.establecimientoSri}-${empresa.sriPunto}-00000000${empresa.secuencialFactura}',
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
                            )
 
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: const BoxDecoration(
                color:Color.fromARGB(255, 66, 141, 202),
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
