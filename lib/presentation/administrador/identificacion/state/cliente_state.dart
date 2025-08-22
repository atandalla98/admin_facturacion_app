import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';


final createIdentificacionStateProvider = FutureProvider.autoDispose.family<void, IdentificacionClienteDataModel>(
  (ref, identificacion) async {
    return ref.watch(identificacionesUseCaseProvider).createIdentificacion(identificacion);
  },
);

final identificacionesStateProvider = StreamProvider.autoDispose<List<Identificacion>>(
  (ref) {
    return ref.watch(identificacionesUseCaseProvider).getIdentificacionesStream();
  },
);

// final identificacionDetailStateProvider = StreamProvider.autoDispose.family<Identificacion, String>(
//   (ref, idIdentificacion) {
//     return ref
//         .watch(
//           identificacionesUseCaseProvider,
//         )
//         .getIdentificacionDetail(idIdentificacion);
//   },
// );


final editClienteStateProvider =
    FutureProvider.autoDispose.family<void, ClienteDataModel>(
  (ref, update) {
    return ref
        .watch(clientesUseCaseProvider,)
        .editCliente(update);
  },
);
 


 