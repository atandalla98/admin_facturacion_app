
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../../../shared/shared.dart';
import '../../state/producto_impuesto/producto_impuesto_state.dart';
import '../../widgets/card_producto_impuesto.dart';

class ProductoImpuestosPage extends ConsumerWidget {
  const ProductoImpuestosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = ScrollController();

    final productoImpuestos = ref.watch(productoImpuestosStateProvider);

    if (productoImpuestos.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return productoImpuestos.when(
      data: (productoImpuestos) {
        return CommonPageScaffold(
          title: 'Impuestos Productos',
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              AppRouter.go(
                context,
                RouterNames.productoImpuestoPage,
                pathParameters: {
                  'idProductoImpuesto': 'new',
                },
              );
            },
            child: const Icon(Icons.add_rounded),
          ),
          child: productoImpuestos.isEmpty
              ? const Center(
                  child: Text('No existen impuestos creados'),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: productoImpuestos.length,
                    itemBuilder: (context, index) {
                      final productoImpuesto = productoImpuestos[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: ProductoImpuestoCard(
                          productoImpuesto: productoImpuesto,
                          onTapEdit: () {
                            AppRouter.go(
                              context,
                              RouterNames.productoImpuestoPage,
                              pathParameters: {
                                'idProductoImpuesto': productoImpuesto.uid,
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
        );
      },
      loading: () {
        return const CommonPageScaffold(
          title: 'Cargando impuestos...',
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
      error: (error, stackTrace) {
        debugPrint('Error: $error');
        return const CommonPageScaffold(
          title: 'Error',
          child: Text('Error cargando impuestos!'),
        );
      },
    );
  }
}


