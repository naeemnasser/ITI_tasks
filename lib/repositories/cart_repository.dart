import 'package:cloud_firestore/cloud_firestore.dart';

class CartRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference getCartRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('cart');
  }

  Stream<QuerySnapshot> getCartStream(String uid) {
    return getCartRef(uid).snapshots();
  }

  Future<void> addToCart(
    String uid,
    Map<String, dynamic> data,
    String productId,
  ) async {
    await getCartRef(uid).doc(productId).set(data);
  }

  Future<void> removeFromCart(String uid, String productId) async {
    await getCartRef(uid).doc(productId).delete();
  }
}
