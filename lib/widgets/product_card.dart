import 'package:flutter/material.dart';
import '../models/product_item.dart';

class ProductCard extends StatelessWidget {

  final ProductItem product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 3,

      child: Column(
        children: [

          Expanded(
            child: Image.asset(
              product.image,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),

            child: Column(
              children: [

                Text(product.name),

                Text(product.category),

                Text("Rp ${product.price}"),

                Text("Stok : ${product.stock}"),

                Icon(
                  product.trend == 'up'
                      ? Icons.trending_up
                      : Icons.trending_down,

                  color: product.trend == 'up'
                      ? Colors.green
                      : Colors.red,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}