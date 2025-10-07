import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/cart/cart_cubit.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;

  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final product = item.productSnapshot;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product['imageUrl'],
            fit: BoxFit.cover,
            width: 50,
            height: 50,
          ),
        ),
        title: Text(
          product['name'],
          style: const TextStyle(fontFamily: 'Poppins', fontSize: 16),
        ),
        subtitle: Text(
          "\$${product['price']} x ${item.quantity}",
          style: const TextStyle(fontFamily: 'Roboto', color: Colors.indigo),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            context.read<CartCubit>().removeFromCart(item.productId);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Item removed')),
            );
          },
        ),
      ),
    );
  }
}
