import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/core.dart';
import '../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../home/empresa_sucursal/puntos_emision_seleccion_page.dart';
import '../home/empresa_sucursal/sucursal_seleccion_page.dart';
import '../sucursal/state/sucursal_state.dart';
import 'state/profile_state.dart';
import 'widgets/card_profile.dart';
import 'widgets/card_profile_sucursal.dart';

class UserProfilePage extends ConsumerWidget {
  const UserProfilePage({
    super.key,
    required this.userId,
  });

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestedUser = ref.watch(userProfileProvider(userId));
    final currentUser = ref.watch(currentUserStateProvider).valueOrNull;
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final selectedSucursalId = ref.watch(selectedSucursalProvider);

    if (currentUser == null) {
      return const CommonPageScaffold(
        title: 'NotFound',
        child: Text('You are not logged in!'),
      );
    }

    // Verifica que los IDs seleccionados no sean nulos
    if (selectedEmpresaId == null || selectedSucursalId == null) {
      return _buildNoEmpresaMessage(context);
    }

    // Observa los detalles de la empresa y sucursal seleccionadas
    final sucursalAsyncValue =
        ref.watch(sucursalDetailStateProvider(selectedSucursalId));

    return requestedUser.when(
      data: (user) {
        return CommonPageScaffold(
          title: 'Mi perfil',
          actions: userId == user.uid
              ? [
                  IconButton(
                    onPressed: () {
                      AppRouter.go(
                        context,
                        RouterNames.settingsPage,
                      );
                    },
                    icon: const Icon(Icons.settings),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout_outlined),
                    onPressed: () async {
                      ref.read(signOutProvider);
                      final prefs = await SharedPreferences.getInstance();
                       prefs.remove('selectedEmpresaId'); 
                       prefs.remove('selectedSucursalId');
                       prefs.remove('selectedPuntoEmisionId');
                       prefs.remove('modoApp');
                       prefs.remove('codigoAutorizacion');
                       
                      ref.read(selectedEmpresaProvider.notifier).state = null; 
                      ref.read(selectedSucursalProvider.notifier).state = null;
                      ref.read(selectedPuntoEmisionProvider.notifier).state = null;
                      ref.read(modoAppProvider.notifier).state = null;
                    },
                  ),
                ]
              : null,
          child: SingleChildScrollView(
            child: Column(
              children: [
                BounceInLeft(child: AppUserCard(user: user, userId: userId)),
                const SizedBox(height: 10),
                sucursalAsyncValue.when(
                  // ignore: unnecessary_null_comparison
                  data: (sucursal) => sucursal != null
                      ? BounceInRight(
                          child: Column(
                            children: [
                              CardProfileSucursal(
                                nombre: sucursal.nombre,
                                direccion: sucursal.direccion,
                                ciudad: sucursal.ciudad,
                                telefono: sucursal.celular,
                              ),
                            ],
                          ),
                        )
                      : const Text('Sucursal no asignada.'),
                  loading: () => const CircularProgressIndicator(),
                  error: (error, _) =>
                      Text('Error al cargar la sucursal: $error'),
                ),
              ],
            ),
          ),
        );
      },
      error: (error, _) {
        return CommonPageScaffold(
          title: 'Error',
          child: Text('Error: $error'),
        );
      },
      loading: () => const CircularProgressIndicator(),
    );
  }

  Widget _buildNoEmpresaMessage(BuildContext context) {
    return const CommonPageScaffold(
      title: 'Sin Empresa',
      child: Text('No se ha seleccionado ninguna empresa o sucursal.'),
    );
  }
}
