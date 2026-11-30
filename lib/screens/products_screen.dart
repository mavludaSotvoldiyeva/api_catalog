import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/products_cubit.dart';
import '../widgets/product_tile.dart';
import 'search_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Products'),
      actions: [
        IconButton(
          tooltip: 'Search',
          icon: const Icon(Icons.search),
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const SearchScreen())),
        ),
      ],
    ),
    body: BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        final cubit = context.read<ProductsCubit>();
        return switch (state) {
          ProductsLoading() => const Center(child: CircularProgressIndicator()),
          ProductsError(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message),
                ElevatedButton(
                  onPressed: cubit.load,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          ProductsLoaded() => RefreshIndicator(
            onRefresh: cubit.load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                if (state.products.isEmpty)
                  const Center(child: Text('No products')),
                for (final product in state.products) ProductTile(product),
                if (state.error != null) Center(child: Text(state.error!)),
                if (state.hasMore)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: state.loadingMore ? null : cubit.loadMore,
                      child: state.loadingMore
                          ? const CircularProgressIndicator()
                          : Text(
                              'Load more (${state.products.length} of ${state.total})',
                            ),
                    ),
                  ),
              ],
            ),
          ),
        };
      },
    ),
  );
}
