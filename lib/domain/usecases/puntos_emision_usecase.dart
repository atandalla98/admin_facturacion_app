// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../data/data.dart';
// import '../domain.dart';

// abstract interface class PuntoEmisionUseCase {
//   Future<void> agregarPuntoEmision(Sucursal sucursal, String numero, String secuencial, bool isEnabled, String modoApp);
// }

// // ignore: unused_element
// class _PuntoEmisionUseCase implements PuntoEmisionUseCase {
//   final SucursalRepository _sucursalRepository;

//   _PuntoEmisionUseCase(this._sucursalRepository);

// @override
// Future<void> agregarPuntoEmision(Sucursal sucursal, String numero, String secuencial, bool isEnabled, String modoApp) async {
//   try {
//     // Crear el nuevo punto de emisión
//     final nuevoPuntoEmision = SucursalPuntoEmisionDataModel(
//       uid: '', // Si quieres generar el ID en Firestore puedes dejarlo vacío
//       modoApp: modoApp,
//       numero: numero,
//       secuencial: secuencial,
//       isEnabled: isEnabled,
//       timestamp: DateTime.now(),
//     );

//     // Actualizar la lista de puntos de emisión
//     final updatedPuntosEmision = [...sucursal.puntosEmision, nuevoPuntoEmision];

//     // Actualizar en el repositorio
//     await _sucursalRepository.updateSucursalPuntosEmision(sucursal.uid, updatedPuntosEmision);
//   } catch (e) {
//     throw Exception('Error al agregar punto de emisión: $e');
//   }
// }
// }


// // 3- Create a provider
// final puntosEmisionUseCaseProvider = Provider<PuntoEmisionUseCase>(
//   (ref) => _PuntoEmisionUseCase(
//     ref.watch(sucursalRepositoryProvider),
//   ),
// );
