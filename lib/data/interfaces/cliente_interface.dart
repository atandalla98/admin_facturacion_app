
import '../models/cliente/cliente.dart';

abstract interface class ClienteRepository {
  Stream<List<ClienteDataModel>> getClientesStream(String idEmpresa);
  Future<List<ClienteDataModel>> getUserClientes(String uid);
  Stream<ClienteDataModel> getCliente(String clienteId);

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
    required bool isGringo,
    required bool isEnabled,
  });

  Future<void> deleteCliente(String clienteId);
  Future<void> updateCliente(ClienteDataModel cliente);

  Stream<ClienteDataModel> getClienteConsumidorFinal(String identificacion);

  Stream<ClienteDataModel?> getClienteByIdentificacion(String identificacion);

}


