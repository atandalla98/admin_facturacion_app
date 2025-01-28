import 'package:admin_facturacion_app/data/data.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/promotion_service.dart';


class ProductNotifier extends StateNotifier<List<ProductoDataModel>> {
  final ProductService _productService;

  ProductNotifier(this._productService) : super([]){
     fetchProducts();
  }

  Future<void> fetchProducts() async {
    final result = await _productService.fetchProducts();
    state =result;
  }
}

final productsComboProvider =
    StateNotifierProvider<ProductNotifier, List<ProductoDataModel>>((ref) {
  return ProductNotifier(ProductService());
});
