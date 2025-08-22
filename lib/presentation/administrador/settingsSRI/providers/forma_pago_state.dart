import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/forma_pago_datasource.dart';
import '../models/forma_pago.dart';

// Crear un nuevo TipoAmbienteSRI
final createFormaPagoSRIProvider =
    FutureProvider.family<void, FormaPagoSRIDataModel>((ref, formaPago) {
  final dataSource = ref.watch(formaPagoSRIDataSourceProvider);
  return dataSource.createFormaPagoSRI(formaPago: formaPago);
});

// Obtener la lista como Stream
final formasPagoSRIStreamProvider =
    StreamProvider<List<FormaPagoSRIDataModel>>((ref) {
  final dataSource = ref.watch(formaPagoSRIDataSourceProvider);
  return dataSource.getFormaPagoSRIStream();
});
