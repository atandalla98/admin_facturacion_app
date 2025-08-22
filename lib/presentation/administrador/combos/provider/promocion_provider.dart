import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/promotion.dart';

import '../services/promotion_service.dart';

class PromotionNotifier extends StateNotifier<List<Promotion>> {
  final PromotionService _promotionService;

  PromotionNotifier(this._promotionService) : super([]) {
    fetchPromotions();
  }

  Future<void> fetchPromotions() async {
    state = await _promotionService.fetchPromotions();
  }

  Future<void> addPromotion(Promotion promotion) async {
    await _promotionService.addPromotion(promotion);
    state = [...state, promotion];
  }

  Future<void> deletePromotion(String id) async {
    await _promotionService.deletePromotion(id);
    state = state.where((promo) => promo.id != id).toList();
  }
}

final promotionsProvider =
    StateNotifierProvider<PromotionNotifier, List<Promotion>>((ref) {
  return PromotionNotifier(PromotionService());
});
