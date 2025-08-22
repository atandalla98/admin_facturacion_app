import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import '../domain.dart';

abstract interface class ClientesUseCase {
  Stream<List<Cliente>> getClientesStream(String idEmpresa);
  Future<ClienteDataModel?> createCliente(ClienteDataModel cliente);

  Future<void> editCliente(ClienteDataModel cliente);
  Stream<Cliente> getClienteDetail(String clienteId);
  Future<void> deleteCliente(String clienteId);

  Stream<Cliente?> getClienteByIdentificacion(String identificacion);
}

class _ClientesUseCase implements ClientesUseCase {
  _ClientesUseCase(
    this._authRepository,
    this._clienteRepository,
  );

  final AuthRepository _authRepository;
  final ClienteRepository _clienteRepository;

  @override

  Future<ClienteDataModel?> createCliente(ClienteDataModel cliente) async {
    final user = _authRepository.currentUser;
    // Usar todos los campos del modelo ClienteDataModel para crear el cliente
    return await _clienteRepository.createCliente(
        userId: user.uid,
        idEmpresa: cliente.idEmpresa,
        tipoIdentificacion: cliente.tipoIdentificacion,
        identificacion: cliente.identificacion,
        nombreComercial: cliente.nombreComercial,
        nombre: cliente.nombre,
        apellido: cliente.apellido,
        direccion: cliente.direccion,
        correo: cliente.correo,
        celular: cliente.celular,
        isEnabled: cliente.isEnabled,
        isGringo: cliente.isGringo);
  }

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

  @override
  Future<void> deleteCliente(String clienteId) {
    return _clienteRepository.deleteCliente(clienteId);
  }

  @override
  Stream<Cliente> getClienteDetail(String clienteId) {
    return _clienteRepository.getCliente(clienteId).map(
          (cliente) => Cliente.fromDataModel(cliente),
        );
  }

  @override
  Future<void> editCliente(ClienteDataModel cliente) {
    return _clienteRepository.updateCliente(cliente);
  }

@override
Stream<Cliente?> getClienteByIdentificacion(String identificacion) {
  return _clienteRepository
      .getClienteByIdentificacion(identificacion)
      .map((cliente) {
        if (cliente == null) {
          return null; // Devuelve `null` si no se encuentra un cliente
        }
        return Cliente.fromDataModel(cliente);
      })
      .handleError((error) {
        debugPrint('Error en getClienteByIdentificacion: $error');
        return null; // Maneja errores devolviendo un flujo controlado
      });
}

}

// 3- Create a provider
final clientesUseCaseProvider = Provider<ClientesUseCase>(
  (ref) => _ClientesUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(clienteRepositoryProvider),
  ),
);
