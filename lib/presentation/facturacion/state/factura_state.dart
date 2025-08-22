
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/data.dart';
import '../../../domain/domain.dart';
import '../../../data/models/order/producto_detalle_order.dart';
import '../../administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../xml/xml_factura.dart';

class Result {
  final bool isSuccess;
  final String? message;

  Result(this.isSuccess, [this.message]);
}

final lastGeneratedFacturaProvider = StateProvider<FacturaDataModel?>((ref) => null);
final lastGeneratedListaPagoProvider = StateProvider<List<ProductoDetalleOrder>>((ref) => []);
final lastGeneratedSelectedIdClientProvider = StateProvider<Cliente?>((ref) => null);
final lastGeneratedFacturaXMLProvider = StateProvider<FacturaXMLDataModel?>((ref) => null);

final facturaProcesadaExito = StateProvider<bool?>((ref) => false);

final createFacturaStateProvider = FutureProvider.autoDispose.family<FacturaDataModel?, FacturaDataModel>(
  (ref, factura) async {
      return ref.watch(facturasUseCaseProvider).createFactura(factura);
  },
);



final facturasStateProvider = StreamProvider.autoDispose.family<List<Factura>, String>(
  (ref, idEmpresa) {
    return ref.watch(facturasUseCaseProvider).getFacturasStream(idEmpresa);
  },
);

final facturaDetailStateProvider = StreamProvider.autoDispose.family<Factura, String>(
  (ref, facturaId) {
    return ref
        .watch(facturasUseCaseProvider)
        .getFacturaDetail(facturaId);
  },
);


final editFacturaStateProvider =
    FutureProvider.autoDispose.family<void, FacturaDataModel>(
  (ref, update) {
    return ref
        .watch(facturasUseCaseProvider,)
        .editFactura(update);
  },
);


final clienteConsumidorFinalStateProvider = StreamProvider.autoDispose.family<Cliente, String>(
  (ref, identificacion) {
    return ref
        .watch(
          facturasUseCaseProvider,
        )
        .getClienteConsumidorFinal(identificacion);
  },
);

 
