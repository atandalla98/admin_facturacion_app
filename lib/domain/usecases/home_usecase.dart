import 'package:admin_facturacion_app/data/data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entity/cliente.dart';

abstract interface class HomeUseCase {
  Stream<List<Cliente>> getClientesStream(String idEmpresa);
  
}

class _HomeUseCase implements HomeUseCase {
  _HomeUseCase(
    this._clienteRepository,

  );

  final ClienteRepository _clienteRepository;

   @override
Stream<List<Cliente>> getClientesStream(String idEmpresa) async* {
  try {
    final clientesStream = _clienteRepository.getClientesStream(idEmpresa).map(
      (event) => event
          .map(
            (clienteDataModel) => Cliente.fromDataModel(clienteDataModel),
          )
          .toList(),
    );
    yield* clientesStream;
  } catch (e) {
    throw Exception('Error al obtener los clientes: $e');
  }
}
}

// 3- Create a provider
final homeUseCaseProvider = Provider<HomeUseCase>(
  (ref) => _HomeUseCase(
    ref.watch(clienteRepositoryProvider),
  ),
);
