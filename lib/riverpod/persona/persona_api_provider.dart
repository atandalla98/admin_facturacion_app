import 'package:admin_facturacion_app/presentation/administrador/home/state/home_text_to_speech_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'persona_api_model.dart';
import 'persona_service.dart';

final identificationServiceProvider =
    Provider((ref) => IdentificationService());

final identificationProvider = StateNotifierProvider<IdentificationNotifier,
    AsyncValue<PersonaApiModel?>>(
  (ref) => IdentificationNotifier(ref.read(identificationServiceProvider)),
);

class IdentificationNotifier extends StateNotifier<AsyncValue<PersonaApiModel?>> {
  final IdentificationService _service;

  IdentificationNotifier(this._service) : super(const AsyncValue.data(null));

Future<PersonaApiModel?> verifyIdentification(String idNumber) async {
  state = const AsyncValue.loading();
  try {
    final result = await _service.verifyIdentification(idNumber);
    if (result != null) {
      state = AsyncValue.data(result);
      return result; // Retornar el modelo en lugar de solo un booleano
    } else {
      state = const AsyncValue.error('Identificación inválida', StackTrace.empty);
      return null; // Retornar null si no es válido
    }
  } catch (e) {
    state = AsyncValue.error(e.toString(), StackTrace.current);
    return null;
  }
}


  void resetIdentification() {
    state = const AsyncValue.data(null);
  }
}
