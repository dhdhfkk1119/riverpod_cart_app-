import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_cart_app/data/sample_products.dart';
import 'package:riverpod_cart_app/models/product.dart';

// 읽기 전용 데이터를 보관할 때 Provider 사용할 수 있다.
final productListProvider = Provider<List<Product>>((ref) {
  return sampleProducts;
});
