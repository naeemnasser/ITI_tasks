import 'package:cloud_firestore/cloud_firestore.dart';

class CartItem {
  final String id;
  final String productId;
  final int quantity;
  final Map<String, dynamic> productSnapshot;

  CartItem({
    required this.id,
    required this.productId,
    required this.quantity,
    required this.productSnapshot,
  });

  factory CartItem.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return CartItem(
      id: doc.id,
      productId: d['productId'],
      quantity: (d['quantity'] ?? 1) as int,
      productSnapshot: d['productSnapshot'] ?? {},
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'quantity': quantity,
      'productSnapshot': productSnapshot,
      'addedAt': FieldValue.serverTimestamp(),
    };
  }
}
