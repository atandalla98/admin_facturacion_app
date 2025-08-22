import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/domain.dart';

final usuariosStateProvider = StreamProvider.autoDispose<List<AppUser>>(
  (ref) {
    return ref.watch(userUseCaseProvider).getUsersStream();
  },
);



final detalleUsuarioProvider = StreamProvider.autoDispose<AppUser>(
  (ref) {
    return ref.watch(userUseCaseProvider).getCurrentUserInfo();
  },
);