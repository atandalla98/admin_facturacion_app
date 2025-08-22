

import 'package:admin_facturacion_app/presentation/shared/full_loader_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../state/sucursal_state.dart';
import '../widgets/widgets.dart';

class SucursalesPage extends ConsumerWidget {
  const SucursalesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = ScrollController();
    //final sucursales = ref.watch(sucursalesStateProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final sucursales = ref.watch(sucursalesByEmpresaStateProvider(selectedEmpresaId ?? ''));
    final searchQuery = ref.watch(searchSucursalQueryProvider);

    if (sucursales.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return sucursales.when(
      data: (empresas) {
        // Filtrar clientes basado en el término de búsqueda
        final filteredSucursales = empresas.where((empresa) {
          final query = searchQuery.toLowerCase();
          return empresa.nombre.toLowerCase().contains(query) ||
              empresa.celular.toLowerCase().contains(query);
              
        }).toList();

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: CommonPageScaffold(
            title: 'Lista de Sucursales',
     
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                AppRouter.go(
                  context,
                  RouterNames.sucursalPage,
                  pathParameters: {
                    'idSucursal': 'new',
                  },
                );
              },
              child: const Icon(Icons.add_rounded),
            ),
            child: Column(
              children: [
                const BuscarSucursal(),
                Expanded(
                  child: filteredSucursales.isEmpty
                      ? const Center(
                          child: Text('No existen sucursales con esa búsqueda.'),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          itemCount: filteredSucursales.length,
                          itemBuilder: (context, index) {
                            return CardSucursal(
                              sucursal: filteredSucursales[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () {
        return const CommonPageScaffold(
          title: 'Cargando empresas...',
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
      error: (error, stackTrace) {
        debugPrint('Error: $error');
        return const CommonPageScaffold(
          title: 'Error',
          child: Text('Error cargando clientes!'),
        );
      },
    );
  }
}
