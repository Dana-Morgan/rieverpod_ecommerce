import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_ecommerce/providers/cart_provider.dart';

import '../models/product.dart';
import '../providers/product_provider.dart';
import 'cart_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final allProducts = ref.watch(productsProvider);
    final cartProducts = ref.watch(cartProvider);
    final numberOfProducts = cartProducts.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("E-commerce App"),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
              ),
              Positioned(
                top: 5,
                left: 5,
                child: Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white60,
                  ),
                  child: Text(numberOfProducts.toString()),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: allProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 20),
              color: Colors.blueGrey.withOpacity(0.07),
              child: Column(
                children: [
                  Image.asset(allProducts[index].image, width: 60, height: 60),
                  SizedBox(height: 5),
                  Text(allProducts[index].title, style: TextStyle(fontWeight: FontWeight.w500),),
                  Text("${allProducts[index].price} \$"),
                  if (cartProducts.contains(allProducts[index]))
                    TextButton(
                      onPressed: () {
                        ref
                            .read(cartProvider.notifier)
                            .removeProduct(allProducts[index]);
                      },
                      child: const Text(
                        'Remove from Cart',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  if (!cartProducts.contains(allProducts[index]))
                    TextButton(
                      onPressed: () {
                        ref
                            .read(cartProvider.notifier)
                            .addProduct(allProducts[index]);
                      },
                      child: const Text('Add to Cart'),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
