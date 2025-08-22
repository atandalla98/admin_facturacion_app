import 'package:admin_facturacion_app/domain/usecases/sri_impuesto_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../data/models/producto/sri_impuesto.dart';
import '../../../../../domain/entity/sri_impuesto.dart';

final createSRIImpuestoStateProvider = FutureProvider.autoDispose.family<void, SRIImpuestoDataModel>(
  (ref, sriImpuesto) async {
    return ref.watch(sriImpuestosUseCaseProvider).createSRIImpuesto(sriImpuesto);
  },
);

final sriImpuestosStateProvider = StreamProvider.autoDispose<List<SRIImpuesto>>(
  (ref) {
    return ref.watch(sriImpuestosUseCaseProvider).getSRIImpuestosStream();
  },
);


final sriImpuestoDetailStateProvider = StreamProvider.autoDispose.family<SRIImpuesto, String>(
  (ref, idSriImpuesto) {
    return ref
        .watch(
          sriImpuestosUseCaseProvider,
        )
        .getSRIImpuestoById(idSriImpuesto);
  },
);


final editSRIImpuestoStateProvider =
    FutureProvider.autoDispose.family<void, SRIImpuestoDataModel>(
  (ref, update) {
    return ref
        .watch(sriImpuestosUseCaseProvider,)
        .editSRIImpuesto(update);
  },
);
 


 