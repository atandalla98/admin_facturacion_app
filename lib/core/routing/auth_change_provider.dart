import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/domain.dart';

final routerAuthStateProvider = StreamProvider(
  (ref) => ref.watch(authStateUseCaseProvider).isAuthenticated(),
);

final empresasAuthStateProvider = StreamProvider<List<Empresa>>(
  (ref) {
    return ref.watch(empresasUseCaseProvider).getEmpresasStream();
  },
);




final detalleUsuarioAuthStateProvider = StreamProvider<AppUser>(
  (ref) {
    return ref.watch(userUseCaseProvider).getCurrentUserInfo();
  },
);