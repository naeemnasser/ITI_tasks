import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ApiToFirebaseRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> importProductsFromApi() async {
    try {
      final url = Uri.parse("https://fakestoreapi.com/products");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        for (var product in data) {
          final String pid = product['id']?.toString() ?? '';
          if (pid.isEmpty) continue;
          await _firestore
              .collection('products')
              .doc(pid)
              .set({
                'name': product['title'],
                'price': (product['price'] as num).toDouble(),
                'description': product['description'],
                'imageUrl': product['image'],
                'category': product['category'],
                'createdAt': FieldValue.serverTimestamp(),
              }, SetOptions(merge: true));
        }

        debugPrint("Products uploaded to Firebase successfully!");
      } else {
        debugPrint("Failed to fetch data. Status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error importing products: $e");
    }
  }

  /// Fetch products directly from the Fake Store API and map to Product models
  /// without writing to Firestore. Useful as a fallback when Firestore is empty
  /// or security rules block writes.
  Future<List<Product>> fetchProductsList() async {
    final url = Uri.parse("https://fakestoreapi.com/products");
    final response = await http.get(url);
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch products: HTTP ${response.statusCode}');
    }
    final List<dynamic> data = jsonDecode(response.body);
    return data.map<Product>((p) {
      final id = p['id']?.toString() ?? '';
      final title = p['title'] ?? '';
      final price = (p['price'] as num?)?.toDouble() ?? 0.0;
      final imageUrl = p['image'] ?? '';
      final description = p['description'] ?? '';
      return Product(
        id: id,
        name: title,
        price: price,
        imageUrl: imageUrl,
        description: description,
      );
    }).toList();
  }
}
