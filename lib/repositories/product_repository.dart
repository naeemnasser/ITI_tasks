import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> getProductsStream() {
    return _firestore
        .collection('products')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Product.fromDoc(doc)).toList(),
        );
  }

  Future<List<Product>> fetchProductsOnce() async {
    final snap = await _firestore.collection('products').get();
    return snap.docs.map((doc) => Product.fromDoc(doc)).toList();
  }

  Future<void> addProduct(Product product) async {
    await _firestore.collection('products').add(product.toMap());
  }
}
