import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/details_cubit.dart';
import '../data/product_api.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => DetailsCubit(context.read<ProductApi>())..load(id),
    child: Scaffold(
      appBar: AppBar(title: const Text('Product details')),
      body: BlocBuilder<DetailsCubit, DetailsState>(
        builder: (context, state) => switch (state) {
          DetailsLoading() => const Center(child: CircularProgressIndicator()),
          DetailsError(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message),
                TextButton(
                  onPressed: () => context.read<DetailsCubit>().load(id),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          DetailsLoaded(:final product) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(
                height: 220,
                child: PageView(
                  children: [
                    for (final url
                        in product.images.isEmpty
                            ? [product.thumbnail]
                            : product.images)
                      Image.network(
                        url,
                        errorBuilder: (_, _, _) =>
                            const Icon(Icons.image_not_supported),
                      ),
                  ],
                ),
              ),
              Text(
                product.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(
                '\$${product.price.toStringAsFixed(2)} · ★ ${product.rating.toStringAsFixed(1)}',
              ),
              const SizedBox(height: 16),
              Text(product.description),
              const SizedBox(height: 16),
              Text(
                'Dimensions: ${product.dimensions.width} × ${product.dimensions.height} × ${product.dimensions.depth}',
              ),
              const SizedBox(height: 16),
              Text('Reviews', style: Theme.of(context).textTheme.titleLarge),
              if (product.reviews.isEmpty) const Text('No reviews yet'),
              for (final review in product.reviews)
                Card(
                  child: ListTile(
                    title: Text(review.reviewerName),
                    subtitle: Text(
                      '${review.comment}\n${review.date.toIso8601String().split('T').first}',
                    ),
                    trailing: Text('★ ${review.rating}'),
                  ),
                ),
            ],
          ),
        },
      ),
    ),
  );
}
