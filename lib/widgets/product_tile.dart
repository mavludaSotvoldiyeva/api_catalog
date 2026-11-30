import 'package:flutter/material.dart';

import '../models/product.dart';
import '../screens/details_screen.dart';

class ProductTile extends StatelessWidget {
  const ProductTile(this.product, {super.key});
  final Product product;
  @override
  Widget build(BuildContext context) => ListTile(
    leading: Image.network(
      product.thumbnail,
      width: 64,
      height: 64,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) =>
          const SizedBox(width: 64, child: Icon(Icons.image_not_supported)),
    ),
    title: Text(product.title),
    subtitle: Text(
      '\$${product.price.toStringAsFixed(2)} · ★ ${product.rating.toStringAsFixed(1)}',
    ),
    onTap: () => Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => DetailsScreen(id: product.id)),
    ),
  );
}
