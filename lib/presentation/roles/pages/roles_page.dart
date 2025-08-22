import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../administrador/profile/state/profile_state.dart';
import '../../shared/shared.dart';
import '../state/rol_state.dart';
import '../widgets/rol_grid.dart';

class RolesPage extends ConsumerWidget {
  const RolesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserStateProvider);
    final roles = ref.watch(rolesStateProvider);

    if (roles.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return roles.when(
      data: (roles) {
        return CommonPageScaffold(
          title: 'Lista de Roles',
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              AppRouter.go(
                context,
                RouterNames.usuarioRolPage,
                pathParameters: {
                  'idRol': 'new',
                },
              );
            },
            child: const Icon(Icons.add_rounded),
          ),
          child: roles.isEmpty
              ? const Center(
                  child: Text('No existen roles creados'),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RolGrid(
                    isEdit: true,
                    currentUserId: currentUser.value!.uid,
                    roles: roles,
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
