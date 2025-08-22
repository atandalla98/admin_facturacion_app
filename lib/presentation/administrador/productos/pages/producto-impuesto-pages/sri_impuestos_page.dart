
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../../../shared/shared.dart';
import '../../../profile/state/profile_state.dart';
import '../../state/producto_impuesto/sri_impuesto_state.dart';
import '../../widgets/card_sri_impuesto_grid.dart';

class SRIImpuestosPage extends ConsumerWidget {
  const SRIImpuestosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    final sriImpuestos = ref.watch(sriImpuestosStateProvider);

    if (sriImpuestos.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return sriImpuestos.when(
      data: (sriImpuestos) {
        return CommonPageScaffold(
          title: 'Lista de Impuestos SRI',
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              AppRouter.go(
                context,
                RouterNames.sriImpuestoPage,
                pathParameters: {
                  'idImpuesto': 'new',
                },
              );
            },
            child: const Icon(Icons.add_rounded),
          ),
          child: sriImpuestos.isEmpty
              ? const Center(
                  child: Text(
                      'No existen identificaciones creados'),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CardSRIImpuestoGrid(
                    isEdit: true,
                    currentUserId: currentUser.value!.uid,
                    sriImpuesto: sriImpuestos,
                  ),
                ),
        );
      },
      loading: () {
        return const CommonPageScaffold(
          title: 'Cargando noticias...',
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
      error: (error, stackTrace) {
        debugPrint('Error: $error');
        return const CommonPageScaffold(
          title: 'Error',
          child: Text('Error cargando Impuestos!'),
        );
      },
    );
  }
}


