import 'package:admin_facturacion_app/core/common/common.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/routing/routing.dart';
import '../../home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../../home/widgets/build_qr_view.dart';
import '../../sucursal/state/sucursal_state.dart';

class PuntosEmisionList extends ConsumerWidget {
  const PuntosEmisionList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sucursalId = ref.watch(selectedSucursalProvider);
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(sucursalId ?? ''));

    return CommonPageScaffold(
      title: 'Puntos de Emisión',
      child: puntosEmisionAsync.when(
        data: (puntosEmision) {
          if (puntosEmision.isEmpty) {
            return const Center(
                child: Text('No hay puntos de emisión disponibles.'));
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Puntos de emisión',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                          fontSize: 18,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: ListView.builder(
                    itemCount: puntosEmision.length,
                    itemBuilder: (context, index) {
                      final punto = puntosEmision[index];

                      return GestureDetector(
                        onTap: () {
                          AppRouter.go(
                            context,
                            RouterNames.puntoEmisionPage,
                            pathParameters: {
                              'idPuntoEmision': punto.uid,
                            },
                          );
                        },
                        child: Card(
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                  Column(
                                    children: [
                                      Text(
                                        "Punto de Emisión: ${punto.numero}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall!
                                            .copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        "Modo APP: ${punto.modoApp}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        "Secuencial: ${punto.secuencial}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  Column(children: [
                                    buildOnlyQrView(context, punto),
                                  ])
                                ]),
                         
                                if (punto.nombrePersonal != null &&
                                    punto.nombrePersonal!.isNotEmpty) ...[
                                  Divider(),
                                  Text(
                                    "Nombre de Personal: ${punto.nombrePersonal}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                        ),
                                  ),
                                ],
                                if (punto.codigoAutorizacion != null &&
                                    punto.codigoAutorizacion!.isNotEmpty)
                                  Text(
                                    "Código de Autorización: ${punto.codigoAutorizacion}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                        ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            const Center(child: Text('Error al cargar puntos de emisión')),
      ),
    );
  }
}
