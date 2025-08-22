import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';

final createClienteStateProvider = FutureProvider.autoDispose.family<ClienteDataModel?, ClienteDataModel>(
  (ref, cliente) async {
    return ref.watch(clientesUseCaseProvider).createCliente(cliente);
  },
);

final clientesStateProvider = StreamProvider.autoDispose.family<List<Cliente>, String>(
  (ref, idEmpresa) {
    return ref.watch(clientesUseCaseProvider).getClientesStream(idEmpresa);
  },
);

final getUserInfoStateProvider = StreamProvider.autoDispose.family<AppUser?, String>(
  (ref, ownerId) {
    return ref.watch(userUseCaseProvider).getUserInfo(ownerId);
  },
);

final clienteDetailStateProvider = StreamProvider.autoDispose.family<Cliente, String>(
  (ref, clienteId) {
    return ref
        .watch(
          clientesUseCaseProvider,
        )
        .getClienteDetail(clienteId);
  },
);

final clienteByIdentificacionProvider =
    StreamProvider.autoDispose.family<Cliente?, String>(
  (ref, identificacion) {
    return ref
        .watch(clientesUseCaseProvider)
        .getClienteByIdentificacion(identificacion)
        .handleError((error) {
      debugPrint('Error en el StreamProvider: $error');
      return null;
    });
  },
);


final editClienteStateProvider =
    FutureProvider.autoDispose.family<void, ClienteDataModel>(
  (ref, update) {
    return ref
        .watch(clientesUseCaseProvider,)
        .editCliente(update);
  },
);

 
final searchClienteQueryProvider = StateProvider.autoDispose<String>((ref) => '');


final filteredClientesProvider = Provider.autoDispose<List<Cliente>>((ref) {
  final query = ref.watch(searchClienteQueryProvider.notifier).state;
  final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
  final clientesAsyncValue = ref.watch(clientesStateProvider(selectedEmpresaId ?? ''));

  return clientesAsyncValue.when(
    data: (clientes) {
      if (query.isEmpty) return clientes;

      return clientes.where((cliente) {
        final nombreMatch = cliente.nombre.toLowerCase().contains(query.toLowerCase());
        final apellidoMatch = cliente.apellido.toLowerCase().contains(query.toLowerCase());
        final identificacionMatch = cliente.identificacion.contains(query);
        return nombreMatch || apellidoMatch || identificacionMatch;
      }).toList();
    },
    loading: () => [],
    error: (_, __) => [],
  );
});
