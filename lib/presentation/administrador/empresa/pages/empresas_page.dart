

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../shared/shared.dart';
import '../state/empresa_state.dart';
import '../widgets/widgets.dart';

class EmpresasPage extends ConsumerWidget {
  const EmpresasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = ScrollController();
    //final empresas = ref.watch(empresasStateProvider);
    final empresas = ref.watch(empresasByUserStateProvider);
    final searchQuery = ref.watch(searchEmpresaQueryProvider);

    if (empresas.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen()
      );
    }

    return empresas.when(
      data: (empresas) {
        // Filtrar clientes basado en el término de búsqueda
        final filteredEmpresas = empresas.where((empresa) {
          final query = searchQuery.toLowerCase();
          return empresa.nombreComercial.toLowerCase().contains(query) ||
              empresa.ruc.toLowerCase().contains(query);
              
        }).toList();

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: CommonPageScaffold(
            title: 'Lista de Empresas',
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_alt_rounded),
                onPressed: () {},
              ),
            ],
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                AppRouter.go(
                  context,
                  RouterNames.empresaPage,
                  pathParameters: {
                    'idEmpresa': 'new',
                  },
                );
              },
              child: const Icon(Icons.add_rounded),
            ),
            child: Column(
              children: [
                const BuscarEmpresa(),
                Expanded(
                  child: filteredEmpresas.isEmpty
                      ? const Center(
                          child: Text('No existen empresas con esa búsqueda.'),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          itemCount: filteredEmpresas.length,
                          itemBuilder: (context, index) {
                            return EmpresaCard(
                              empresa: filteredEmpresas[index],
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
