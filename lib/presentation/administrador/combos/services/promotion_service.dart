import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../data/data.dart';
import '../models/promotion.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ProductoDataModel>> fetchProducts() async {
    final snapshot = await _firestore.collection('productos').get();
    return snapshot.docs.map((doc) {
      return ProductoDataModel.fromFirestore(
        doc as DocumentSnapshot<Map<String, dynamic>>,
        null,
      );
    }).toList();
  }
}


class PromotionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Promotion>> fetchPromotions() async {
    final snapshot = await _firestore.collection('promotions').get();
    return snapshot.docs
        .map((doc) => Promotion.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  Future<void> addPromotion(Promotion promotion) async {
    final docRef = _firestore.collection('promotions').doc();
    final newPromotion = promotion.copyWith(id: docRef.id);
    await docRef.set(newPromotion.toJson());
  }

  Future<void> deletePromotion(String id) async {
    await _firestore.collection('promotions').doc(id).delete();
  }
}
