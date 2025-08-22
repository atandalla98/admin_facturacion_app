import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/cliente_data_source.dart';
import '../interfaces/cliente_interface.dart';
import '../models/cliente/cliente.dart';

class _ClienteRepository implements ClienteRepository {
  const _ClienteRepository(
    this.contentDataSource,
  );
  final ClienteRepository contentDataSource;

  @override
  Future<ClienteDataModel?> createCliente({
    required String userId,
    required String idEmpresa,
    required String nombre,
    required String nombreComercial,
    required String apellido,
    required String tipoIdentificacion,
    required String identificacion,
    required String direccion,
    required String correo,
    required String celular,
    required bool isEnabled,
    required bool isGringo,
  }) {
    return contentDataSource.createCliente(      
      userId: userId,      
      idEmpresa: idEmpresa,
      nombre: nombre,
      nombreComercial: nombreComercial,
      apellido: apellido,
      correo: correo,
      direccion: direccion,
      tipoIdentificacion: tipoIdentificacion,
      identificacion: identificacion,
      celular: celular,
      isGringo: isGringo,
      isEnabled: isEnabled,
    );
  }

  @override
  Future<void> deleteCliente(String clienteId) {
    return contentDataSource.deleteCliente(clienteId);
  }
  @override
  Stream<ClienteDataModel> getCliente(String clienteId) {
    return contentDataSource.getCliente(clienteId);
  }

  @override
  Future<List<ClienteDataModel>> getUserClientes(String uid) {
    return contentDataSource.getUserClientes(uid);
  }

  @override
  Future<void> updateCliente(ClienteDataModel cliente) {
    return contentDataSource.updateCliente(cliente);
  }
  
  @override
  Stream<List<ClienteDataModel>> getClientesStream(String idEmpresa) {
    return contentDataSource.getClientesStream(idEmpresa);
  }
  
  @override
  Stream<ClienteDataModel> getClienteConsumidorFinal(String identificacion) {
    return contentDataSource.getClienteConsumidorFinal(identificacion);
  }
  
  @override
  Stream<ClienteDataModel?> getClienteByIdentificacion(String identificacion) {
    return contentDataSource.getClienteByIdentificacion(identificacion);
  }

}

final clienteRepositoryProvider = Provider<ClienteRepository>(
  (ref) => _ClienteRepository(
    ref.watch(contentDataSourceProvider),
  ),
);
