import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';




final puntosEmisionBySucursalStateProvider = StreamProvider.autoDispose.family<List<Sucursal>, String>(
  (ref, idEmpresa) {
    return ref.watch(sucursalesUseCaseProvider).getSucursalesByEmpresaStream(idEmpresa);
  },
);


final puntoEmisionFormProvider = StateNotifierProvider<PuntoEmisionFormNotifier, PuntoEmisionFormState>((ref) {
  return PuntoEmisionFormNotifier();
});

class PuntoEmisionFormNotifier extends StateNotifier<PuntoEmisionFormState> {
  PuntoEmisionFormNotifier() : super(PuntoEmisionFormState());

  void startAddingPuntoEmision() {
    state = state.copyWith(isAdding: true);
  }

  void stopAddingPuntoEmision() {
    state = state.copyWith(isAdding: false);
  }

  void setPuntoEmisionEnabled(bool isEnabled) {
    state = state.copyWith(isEnabled: isEnabled);
  }
}

class PuntoEmisionFormState {
  final bool isAdding;
  final bool isEnabled;

  PuntoEmisionFormState({
    this.isAdding = false,
    this.isEnabled = true,
  });

  PuntoEmisionFormState copyWith({bool? isAdding, bool? isEnabled}) {
    return PuntoEmisionFormState(
      isAdding: isAdding ?? this.isAdding,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

