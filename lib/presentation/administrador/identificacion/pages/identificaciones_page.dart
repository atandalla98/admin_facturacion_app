
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../shared/shared.dart';
import '../../profile/state/profile_state.dart';
import '../state/cliente_state.dart';
import '../widgets/card_identificacion.dart';

class IdentificacionesPage extends ConsumerWidget {
  const IdentificacionesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    final identificaciones = ref.watch(identificacionesStateProvider);

    if (identificaciones.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return identificaciones.when(
      data: (identificaciones) {
        return CommonPageScaffold(
          title: 'Lista de Identificaciones',
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              AppRouter.go(
                context,
                RouterNames.identificacionPage,
                pathParameters: {
                  'idIdentificacion': 'new',
                },
              );
            },
            child: const Icon(Icons.add_rounded),
          ),
          child: identificaciones.isEmpty
              ? const Center(
                  child: Text(
                      'No existen identificaciones creados'),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IdentificacionesGrid(
                    isEdit: true,
                    currentUserId: currentUser.value!.uid,
                    identificaciones: identificaciones,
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
          child: Text('Error cargando identificaciones!'),
        );
      },
    );
  }
}


