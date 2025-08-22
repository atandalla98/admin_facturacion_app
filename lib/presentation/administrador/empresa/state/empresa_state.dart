import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/models/empresa/empresa.dart';
import '../../../../domain/entity/empresa.dart';
import '../../../../domain/usecases/empresas_usecase.dart';

final createEmpresaStateProvider = FutureProvider.autoDispose.family<void, EmpresaDataModel>(
  (ref, empresa) async {
    return ref.watch(empresasUseCaseProvider).createEmpresa(empresa);
  },
);

final empresasStateProvider = StreamProvider.autoDispose<List<Empresa>>(
  (ref) {
    return ref.watch(empresasUseCaseProvider).getEmpresasStream();
  },
);

final empresasByUserStateProvider = StreamProvider<List<Empresa>>(
  (ref) {
    return ref.watch(empresasUseCaseProvider).getEmpresasByUser();
  },
);

final empresaDetailStateProvider = StreamProvider.autoDispose.family<Empresa, String>(
  (ref, uid) {
    return ref
        .watch(
          empresasUseCaseProvider,
        )
        .getEmpresaById(uid);
  },
);

final editEmpresaStateProvider =
    FutureProvider.autoDispose.family<void, EmpresaDataModel>(
  (ref, update) {
    return ref
        .watch(empresasUseCaseProvider,)
        .editEmpresa(update);
  },
);

final searchEmpresaQueryProvider = StateProvider<String>((ref) => '');
