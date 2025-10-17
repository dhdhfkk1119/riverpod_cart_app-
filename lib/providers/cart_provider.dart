// 창고 데이터 (CartState) <- models 패키지에 있음
// 창고 관리자 (비즈니스 로작 + 창고 데이터 = state)

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_cart_app/models/cart_item.dart';
import 'package:riverpod_cart_app/models/cart_state.dart';
import 'package:riverpod_cart_app/models/product.dart';

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() {
    return const CartState();
  }

  // 장바구니에 상품을추가
  void addProduct(Product productToAdd) {
    // 기존의 상품 정보를 복사를 해줌 -> state.items 로 접근
    List<CartItem> copiedProductList = List.from(state.items);
    // Riverpod은 참조 주소를 비교해서 상태 변경을 감지 , 상태관리

    for (int i = 0; i < copiedProductList.length; i++) {
      if (productToAdd.id == copiedProductList[i].product.id) {
        CartItem existingItem = copiedProductList[i];
        copiedProductList[i] =
            existingItem.copyWith(quantity: existingItem.quantity + 1);
        state = state.copyWith(items: copiedProductList);
        return;
      }
    }

    // 신규 상품 -> 장바구니에 추가
    copiedProductList.add(CartItem(product: productToAdd));
    state = state.copyWith(items: copiedProductList);
  }

  // 장바구니에 상품을 삭제
  void removeProduct(int productId) {
    List<CartItem> copiedProductList = List.from(state.items);
    for (int i = 0; i < copiedProductList.length; i++) {
      if (copiedProductList[i].product.id == productId) {
        copiedProductList.removeAt(i);
        state = state.copyWith(items: copiedProductList);
        return;
      }
    }
  }

  // 장바구니에 상품을 수정
  void updateProduct(int productId, int newQuantity) {
    if (newQuantity <= 0) {
      removeProduct(productId);
      return;
    }
    List<CartItem> copiedProductList = List.from(state.items);
    for (int i = 0; i < copiedProductList.length; i++) {
      if (copiedProductList[i].product.id == productId) {
        copiedProductList[i] =
            copiedProductList[i].copyWith(quantity: newQuantity);
        state = state.copyWith(items: copiedProductList);
        return;
      }
    }
  }
}

final cartProvider =
    NotifierProvider<CartNotifier, CartState>(() => CartNotifier());

// 장바구니 갯수만 관리
final cartCountProvider = Provider<int>((ref) {
  final CartState cartState = ref.watch(cartProvider);
  final List<CartItem> cartItems = cartState.items;
  int totalQQuantity = 0;
  for (var item in cartItems) {
    totalQQuantity = totalQQuantity + item.quantity;
  }
  return totalQQuantity;
});

final cartTotalPriceProvider = Provider<int>((ref) {
  final CartState cartState = ref.watch(cartProvider);
  final List<CartItem> cartItems = cartState.items;
  int totalPrice = 0;
  for (var item in cartItems) {
    totalPrice = totalPrice + item.quantity * item.product.price;
  }
  return totalPrice;
});
