import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/widgets/tipo_ambiente_selector.dart';
import '../data/tipo_ambiente_datasource.dart';
import '../models/tipo_ambiente.dart';

// Crear un nuevo TipoAmbienteSRI
final createTipoAmbienteSRIProvider =
    FutureProvider.family<void, TipoAmbienteSRIDataModel>((ref, tipoAmbiente) {
  final dataSource = ref.watch(tipoAmbienteSRIDataSourceProvider);
  return dataSource.createTipoAmbienteSRI(tipoAmbiente: tipoAmbiente);
});

// Obtener la lista como Stream
final tipoAmbienteSRIStreamProvider =
    StreamProvider<List<TipoAmbienteSRIDataModel>>((ref) {
  final dataSource = ref.watch(tipoAmbienteSRIDataSourceProvider);
  return dataSource.getTipoAmbienteSRIStream();
});


// Provider que devuelve el TipoAmbiente con el código "1".
final tipoAmbienteProvider =
    StreamProvider<TipoAmbienteSRIDataModel?>((ref) async* {
  final stream = ref.watch(tipoAmbienteSRIStreamProvider.stream);
  await for (final ambientes in stream) {
    // Buscar el ambiente con el código "1".
    final ambiente = ambientes.firstWhere(
      (element) => element.codigo == '1',
      orElse: () => ambientes.first,
    );
    if (ambiente != null) {
      yield ambiente;
      break; // Detenemos el stream después de encontrar el primer valor.
    }
  }
});


// Listener global para inicializar el selectedTipoAmbienteProvider
final tipoAmbienteAutoInitializer = Provider<void>((ref) {
  final tipoAmbienteStream = ref.watch(tipoAmbienteSRIStreamProvider);

  tipoAmbienteStream.whenData((tipoAmbientes) {
    if (tipoAmbientes.isNotEmpty &&
        ref.read(selectedTipoAmbienteProvider) == null) {
        ref.read(selectedTipoAmbienteProvider.notifier).state = tipoAmbientes.first;
    }
  });
});

