
import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  final CartController cartController;

  const CartView({
    super.key,
    required this.cartController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: cartController,

        builder: (context, child) {

          // Panier vide
          if (cartController.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Votre panier est vide',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            );
          }

          // Affichage des produits
          return Column(
            children: [

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(10),

                  itemCount: cartController.items.length,

                  itemBuilder: (context, index) {
                    final item = cartController.items[index];
                    final product = item.product;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),

                      child: Padding(
                        padding: const EdgeInsets.all(10),

                        child: Row(
                          children: [

                            // Image du produit
                            Image.network(
                              product.thumbnail,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image_not_supported,
                                  size: 60,
                                );
                              },
                            ),

                            const SizedBox(width: 12),

                            // Informations du produit
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    product.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    '\$${product.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Gestion des quantités
                                  Row(
                                    children: [

                                      IconButton(
                                        onPressed: () {
                                          cartController.decreaseQuantity(
                                            product.id,
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                        ),
                                      ),

                                      Text('${item.quantity}'),

                                      IconButton(
                                        onPressed: () {
                                          cartController.increaseQuantity(
                                            product.id,
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Supprimer le produit
                            IconButton(
                              onPressed: () {
                                cartController.removeFromCart(
                                  product.id,
                                );
                              },
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Total du panier
              Container(
                padding: const EdgeInsets.all(20),
                color: Colors.amberAccent,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      'Total :',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '\$${cartController.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
