import 'package:flutter/material.dart';
import '../models/product_item.dart';

class SalesListItem extends StatelessWidget {

  final ProductItem product;

  const SalesListItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage:
          AssetImage(product.image),
        ),

        title: Text(product.name),

        subtitle:
        Text("Terjual ${product.sold} pcs"),

        trailing: Text(
          product.stock > 10
              ? "Tersedia"
              : "Hampir Habis",
        ),
      ),
    );
  }
}