import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../../home/empresa_sucursal/sucursal_seleccion_page.dart';

final createSucursalStateProvider = FutureProvider.autoDispose.family<void, SucursalDataModel>(
  (ref, sucursal) async {
    return ref.watch(sucursalesUseCaseProvider).createSucursal(sucursal);
  },
);

final sucursalesStateProvider = StreamProvider.autoDispose<List<Sucursal>>(
  (ref) {
    return ref.watch(sucursalesUseCaseProvider).getSucursalesStream();
  },
);

final sucursalesByEmpresaStateProvider = StreamProvider.autoDispose.family<List<Sucursal>, String>(
  (ref, idEmpresa) {
    return ref.watch(sucursalesUseCaseProvider).getSucursalesByEmpresaStream(idEmpresa);
  },
);

final sucursalDetailStateProvider = StreamProvider.autoDispose.family<Sucursal, String>(
  (ref, uid) {
    return ref
        .watch(
          sucursalesUseCaseProvider,
        )
        .getSucursalById(uid);
  },
);


final editSucursalStateProvider =
    FutureProvider.autoDispose.family<void, SucursalDataModel>(
  (ref, update) {
    return ref
        .watch(sucursalesUseCaseProvider,)
        .editSucursal(update);
  },
);

 
final searchSucursalQueryProvider = StateProvider<String>((ref) => '');


// Control de Puntos de emision
final addPuntoEmisionProvider = StateNotifierProvider<AddPuntoEmisionNotifier, bool>((ref) {
  return AddPuntoEmisionNotifier();
});

class AddPuntoEmisionNotifier extends StateNotifier<bool> {
  AddPuntoEmisionNotifier() : super(false);

  void toggleAddingPuntoEmision() {
    state = !state;
  }

  void startAddingPuntoEmision() {
    state = true;
  }

  void stopAddingPuntoEmision() {
    state = false;
  }
}

//Seleccionar sucursal
// final selectedSucursalProvider = StateProvider.autoDispose<String?>((ref) => null);

final puntosEmisionBySucursalProvider = StreamProvider.autoDispose.family<List<PuntosEmision>, String>(
  (ref, idSucursal) {
    return ref.watch(sucursalesUseCaseProvider).getPuntosEmisionBySucursalStream(idSucursal);
  },
);

final getPuntoEmisionById = StreamProvider.autoDispose.family<PuntosEmision, String>(
  (ref, uid) {

    final idSucursal = ref.watch(selectedSucursalProvider) ?? '';

    return ref
        .watch(
          sucursalesUseCaseProvider,
        )
        .getPuntoEmisionById(uid, idSucursal);
  },
);


final incrementarSecuencialProvider = FutureProvider.autoDispose.family<void, String>((ref, idPuntoEmision) {
  // Obtenemos el idSucursal desde selectedSucursalProvider
  final idSucursal = ref.watch(selectedSucursalProvider);

  if (idSucursal == null) {
    throw Exception('idSucursal no está seleccionado.');
  }

  // Llamamos a incrementarSecuencialPuntoEmision con idSucursal e idPuntoEmision
  return ref
      .watch(sucursalesUseCaseProvider)
      .incrementarSecuencialPuntoEmision(
        idSucursal: idSucursal,
        uidPuntoEmision: idPuntoEmision,
      );
});



final secuencialFacturaProvider = FutureProvider.autoDispose.family<int, String>((ref, idPuntoEmision) async {
  // Obtenemos el idSucursal desde selectedSucursalProvider
  final idSucursal = ref.watch(selectedSucursalProvider);

  if (idSucursal == null) {
    throw Exception('idSucursal no está seleccionado.');
  }

  // Llamamos a obtenerSecuencialPuntoEmision con idSucursal e idPuntoEmision
  return ref
      .watch(sucursalesUseCaseProvider)
      .obtenerSecuencialPuntoEmision(
        idSucursal: idSucursal,
        uidPuntoEmision: idPuntoEmision,
      );
});
