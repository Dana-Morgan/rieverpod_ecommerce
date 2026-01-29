import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_ecommerce/models/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_provider.g.dart';


const List<Product> allProducts = [
  Product(id: '1', title: 'Blusher', price: 100, image: 'assets/images/blusher1.png'),
  Product(id: '2', title: 'Eyeshadow', price: 70, image: 'assets/images/eyeshadow1.png'),
  Product(id: '3', title: 'Face Mask', price: 60, image: 'assets/images/face_mask1.png'),
  Product(id: '4', title: 'Gloss', price: 40, image: 'assets/images/gloss1.png'),
  Product(id: '6', title: 'Hand Cream', price: 45, image: 'assets/images/hand_cream1.png'),
  Product(id: '5', title: 'Highlighter Pen', price: 5, image: 'assets/images/highlighter_pen1.png'),
  Product(id: '7', title: 'Roller', price: 35, image: 'assets/images/roller1.png'),
  Product(id: '8', title: 'Serum', price: 85, image: 'assets/images/serum1.png'),
];

// final productsProvider = Provider((ref) {
//   return allProducts;
// });

// final reducedProductsProvider = Provider((ref) {
//   return allProducts.where((p) => p.price < 50).toList();
// });

@riverpod
List<Product> products(ref){
  return allProducts;
}

@riverpod
List<Product> reducedProducts(ref){
  final products = ref.watch(productsProvider);
  return products.where((p) => p.price < 50).toList();
}