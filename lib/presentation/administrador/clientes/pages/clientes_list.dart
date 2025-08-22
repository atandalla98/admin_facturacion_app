
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../shared/shared.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../state/cliente_state.dart';
import '../widgets/buscar_cliente.dart';
import '../widgets/cliente_card.dart';

class ClientesPage extends ConsumerWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = ScrollController();
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final clientes = ref.watch(clientesStateProvider(selectedEmpresaId ?? ''));
    final searchQuery = ref.watch(searchClienteQueryProvider);

    if (clientes.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen()
      );
    }

    return clientes.when(
      data: (clientes) {
        // Filtrar clientes basado en el término de búsqueda
        final filteredClientes = clientes.where((cliente) {
          final query = searchQuery.toLowerCase();
          return cliente.nombre.toLowerCase().contains(query) ||
              cliente.identificacion.toLowerCase().contains(query);
        }).toList();

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: CommonPageScaffold(
            title: 'Lista de Clientes',
       
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                AppRouter.go(
                  context,
                  RouterNames.clienteDetailPage,
                  pathParameters: {
                    'clienteId': 'new',
                  },
                );
              },
              child: const Icon(Icons.add_rounded),
            ),
            child: Column(
              children: [
                const BuscarCliente(),
                Expanded(
                  child: filteredClientes.isEmpty
                      ? const Center(
                          child: Text('No existen clientes con esa búsqueda.'),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          itemCount: filteredClientes.length,
                          itemBuilder: (context, index) {
                            return ClienteCard(
                              isEdit: true,
                              cliente: filteredClientes[index],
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
          child: Text('Error cargando clientes!'),
        );
      },
    );
  }
}
