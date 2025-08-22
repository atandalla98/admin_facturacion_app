import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/tipo_comprobante_datasource.dart';
import '../models/tipo_comprobante.dart';

// Crear un nuevo TipoComprobanteSRI
final createTipoComprobanteSRIProvider =
    FutureProvider.family<void, TipoComprobanteSRIDataModel>((ref, tipoComprobante) {
  final dataSource = ref.watch(tipoComprobanteSRIDataSourceProvider);
  return dataSource.createTipoComprobanteSRI(tipoComprobante: tipoComprobante);
});

// Obtener la lista como Stream
final tipoComprobanteSRIStreamProvider =
    StreamProvider<List<TipoComprobanteSRIDataModel>>((ref) {
  final dataSource = ref.watch(tipoComprobanteSRIDataSourceProvider);
  return dataSource.getTipoComprobanteSRIStream();
});
