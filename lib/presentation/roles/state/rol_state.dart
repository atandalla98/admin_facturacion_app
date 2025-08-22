
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/user/user_rol.dart';
import '../../../domain/entity/rol.dart';
import '../../../domain/usecases/roles_usecase.dart';

final createRolStateProvider = FutureProvider.autoDispose.family<void, RolDataModel>(
  (ref, rol) async {
    return ref.watch(rolesUseCaseProvider).createRol(rol);
  },
);

final rolesStateProvider = StreamProvider.autoDispose<List<Rol>>(
  (ref) {
    return ref.watch(rolesUseCaseProvider).getRolesStream();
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


final editRolStateProvider =
    FutureProvider.autoDispose.family<void, RolDataModel>(
  (ref, update) {
    return ref
        .watch(rolesUseCaseProvider,)
        .editRol(update);
  },
);