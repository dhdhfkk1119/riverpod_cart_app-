import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cart_item.dart';
import '../providers/cart_provider.dart';

class CartItemTitle extends ConsumerWidget {
  final CartItem cartItem;

  const CartItemTitle({required this.cartItem, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: Image.network(cartItem.product.imageUrl ?? ''),
          ),
          Text('${cartItem.product.price}원'),
          Row(
            children: [
              IconButton(
                  onPressed: () {
                    ref.read(cartProvider.notifier).updateProduct(
                        cartItem.product.id, cartItem.quantity - 1);
                  },
                  icon: Icon(Icons.remove)),
              Text('${cartItem.quantity}'),
              IconButton(
                  onPressed: () {
                    ref.read(cartProvider.notifier).updateProduct(
                        cartItem.product.id, cartItem.quantity + 1);
                  },
                  icon: Icon(Icons.add))
            ],
          )
        ],
      ),
    );
  }
}
