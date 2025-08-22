import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedCodigoNumericoProvider = StateProvider<String?>((ref) => '12345678');
// Listener global para inicializar el selectedTipoAmbienteProvider
// final tipoCodigoAutoInitializer = Provider<void>((ref) {
//   const codigoNumerico = '12345678';

//  ref.read(selectedCodigoNumericoProvider.notifier).state = codigoNumerico;
// });

