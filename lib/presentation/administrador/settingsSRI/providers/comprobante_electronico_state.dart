import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/comprobante_electronico_datasource.dart';
import '../models/comprobante_electronico.dart';

// Crear un nuevo ComprobanteElectronicoSRI
final createComprobanteElectronicoSRIProvider =
    FutureProvider.family<void, ComprobanteElectronicoSRIDataModel>((ref, comprobanteElectronico) {
  final dataSource = ref.watch(comprobanteElectronicoSRIDataSourceProvider);
  return dataSource.createComprobanteElectronicoSRI(comprobanteElectronico: comprobanteElectronico);
});

// Obtener la lista como Stream
final comprobanteElectronicoSRIStreamProvider =
    StreamProvider<List<ComprobanteElectronicoSRIDataModel>>((ref) {
  final dataSource = ref.watch(comprobanteElectronicoSRIDataSourceProvider);
  return dataSource.getComprobantesElectronicosSRIStream();
});
