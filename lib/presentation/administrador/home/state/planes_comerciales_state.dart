

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/plan_comercial_api_model.dart';
import '../repository/plan_comercial_repository.dart';

final planesComercialesApiProvider = StateProvider<List<PlanComercialModel?>>((ref) => []);


final planComercialNotifierProvider = StateNotifierProvider<PlanComercialNotifier, AsyncValue<List<PlanComercialModel>>>((ref) {
  return PlanComercialNotifier(ref.read(planComercialApiRepositoryProvider), ref);
});
class PlanComercialNotifier extends StateNotifier<AsyncValue<List<PlanComercialModel>>> {
  PlanComercialNotifier(this._repository, this._ref) : super(const AsyncValue.loading()) {
    loadPlanesComerciales();
  }

  final PlanComercialRepository _repository;
  final Ref _ref; // Se necesita para actualizar el estado global de planesComercialesApiProvider

  Future<void> loadPlanesComerciales() async {
    try {
      final planesComerciales = await _repository.getPlanesComerciales();
      state = AsyncValue.data(planesComerciales);
      _ref.read(planesComercialesApiProvider.notifier).state = planesComerciales; // Guardar en planesComercialesApiProvider
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }



  // Future<bool> fetchAndSavePlanesComerciales() async {
  //   state = const AsyncValue.loading();
  //   try {
  //     final bool success = await _repository.fetchAndSavePlanesComerciales();
  //     if(!success) throw Exception('Error al obtener los planes comerciales');
  //     await loadPlanesComerciales(); // Recargar desde Firestore y actualizar planesComercialesApiProvider
  //     return true;
  //   } catch (e, stack) {
  //     state = AsyncValue.error(e, stack);
  //     return false;

  //   }
  // }


}