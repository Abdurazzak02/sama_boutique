import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';
import '../models/product.dart';

class DetailProductView extends StatelessWidget {
  final Product product;
  final CartController cartController;

  const DetailProductView({
    super.key,
    required this.product,
    required this.cartController,
  });

  // Ajout au panier + message de confirmation
  void _addToCart(BuildContext context) {
    cartController.addToCart(product);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.title} ajouté au panier'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final bool outOfStock = product.stock <= 0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Image du produit
            Center(
              child: Image.network(
                product.thumbnail,
                height: 280,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 280,
                    child: Center(
                      child: Icon(Icons.image_not_supported, size: 80),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Titre
            Text(
              product.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // Catégorie
            Text(
              product.category,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 12),

            // Prix
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),

            const SizedBox(height: 12),

            // Note + stock
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 22),
                const SizedBox(width: 4),
                Text('${product.rating}', style: const TextStyle(fontSize: 16)),
                const Spacer(),
                Text(
                  outOfStock ? 'Rupture de stock' : 'Stock : ${product.stock}',
                  style: TextStyle(
                    fontSize: 14,
                    color: outOfStock ? Colors.red : Colors.green[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Description
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              product.description,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
          ],
        ),
      ),

      // Bouton fixé en bas de l'écran
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 50,
            child: ElevatedButton.icon(
              onPressed: outOfStock ? null : () => _addToCart(context),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text(
                'Ajouter au panier',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                foregroundColor: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
