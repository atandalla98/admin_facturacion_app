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


final identificacionDetailStateProvider = StreamProvider.autoDispose.family<Identificacion, String>(
  (ref, idIdentificacion) {
    return ref
        .watch(
          identificacionesUseCaseProvider,
        )
        .getIdentificacionById(idIdentificacion);
  },
);


final editIdentificacionStateProvider =
    FutureProvider.autoDispose.family<void, IdentificacionClienteDataModel>(
  (ref, update) {
    return ref
        .watch(identificacionesUseCaseProvider,)
        .editIdentificacion(update);
  },
);
 


 