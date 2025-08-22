// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../data/data.dart';
// import '../entity/cliente.dart';

// abstract interface class ClienteDetailUseCase {
//   Stream<List<Cliente>> getClientesStream();
//   Future<void> createCliente(ClienteDataModel cliente);

//   Future<void> editCliente(ClienteDataModel cliente);
//   Stream<Cliente> getClienteDetail(String clienteId);
//   Future<void> deleteCliente(String clienteId);
// }

// class _ClienteDetailUseCase implements ClienteDetailUseCase {
//   _ClienteDetailUseCase(
//     this._clienteRepository,
//     this._authRepository,
//   );

//   final AuthRepository _authRepository;
//   final ContentRepository _clienteRepository;

//   @override
//   Future<void> createCliente(ClienteDataModel cliente) async {
//     final user = _authRepository.currentUser;

//     // Usar todos los campos del modelo ClienteDataModel para crear el cliente
//     await _clienteRepository.createCliente(
//         clientId: cliente.clientId,
//         userId: user.uid,
//         tipoIdentificacion: cliente.tipoIdentificacion,
//         identificacion: cliente.identificacion,
//         nombre: cliente.nombre,
//         apellido: cliente.apellido,
//         nombreComercial: cliente.nombreComercial,
//         direccion: cliente.direccion,
//         correo: cliente.correo,
//         celular: cliente.celular,
//         isEnabled: cliente.isEnabled,
//         isGringo: cliente.isGringo);
//   }

//   @override
//   Stream<List<Cliente>> getClientesStream() async* {
//     try {
//       final clientesStream = _clienteRepository.getClientesStream().map(
//             (event) => event
//                 .map(
//                   (clienteDataModel) => Cliente.fromDataModel(clienteDataModel),
//                 )
//                 .toList(),
//           );
//       yield* clientesStream;
//     } catch (e) {
//       throw Exception('Error al obtener los clientes: $e');
//     }
//   }

//   @override
//   Future<void> deleteCliente(String clienteId) {
//     return _clienteRepository.deleteCliente(clienteId);
//   }

//   @override
//   Stream<Cliente> getClienteDetail(String clienteId) {
//     return _clienteRepository.getCliente(clienteId).map(
//           (cliente) => Cliente.fromDataModel(cliente),
//         );
//   }

//   @override
//   Future<void> editCliente(ClienteDataModel cliente) {
//     return _clienteRepository.updateCliente(cliente);
//   }
// }

// // 3- Create a provider
// final clienteDetailUseCaseProvider = Provider<ClienteDetailUseCase>(
//   (ref) => _ClienteDetailUseCase(
//    ref.watch(authRepositoryProvider),
//     ref.watch(clienteRepositoryProvider),

//   ),
// );
