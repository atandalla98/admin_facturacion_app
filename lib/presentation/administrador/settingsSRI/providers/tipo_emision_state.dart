import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/widgets/tipo_emision_selector.dart';
import '../data/tipo_emision_datasource.dart';
import '../models/tipo_emision.dart';

// Crear un nuevo TipoEmisionSRI
final createTipoEmisionSRIProvider =
    FutureProvider.family<void, TipoEmisionSRIDataModel>((ref, tipoEmision) {
  final dataSource = ref.watch(tipoEmisionSRIDataSourceProvider);
  return dataSource.createTipoEmisionSRI(tipoEmision: tipoEmision);
});

// Obtener la lista como Stream
final tipoEmisionSRIStreamProvider =
    StreamProvider<List<TipoEmisionSRIDataModel>>((ref) {
  final dataSource = ref.watch(tipoEmisionSRIDataSourceProvider);
  return dataSource.getTipoEmisionSRIStream();
});

final tipoEmisionProvider =
    StreamProvider<TipoEmisionSRIDataModel?>((ref) async* {
  final stream = ref.watch(tipoEmisionSRIStreamProvider.stream);
  await for (final emisiones in stream) {
    if (emisiones.isNotEmpty) {
      yield emisiones.first; // Toma el primer elemento de la lista.
      break; // Detén el stream después de emitir el primer valor.
    }
  }
});

final tipoEmisionAutoInitializer = Provider<void>((ref) {
  final tipoEmisionStream = ref.watch(tipoEmisionSRIStreamProvider);

  tipoEmisionStream.whenData((tipoAmbientes) {
    if (tipoAmbientes.isNotEmpty &&
        ref.read(selectedTipoEmisionProvider) == null) {
      ref.read(selectedTipoEmisionProvider.notifier).state = tipoAmbientes.first;
    }
  });
});