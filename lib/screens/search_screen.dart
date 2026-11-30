import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';
import '../data/product_api.dart';
import '../widgets/product_tile.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => SearchBloc(context.read<ProductApi>()),
    child: const _SearchView(),
  );
}

class _SearchView extends StatefulWidget {
  const _SearchView();
  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Search')),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (query) =>
                context.read<SearchBloc>().add(SearchSubmitted(query)),
            decoration: InputDecoration(
              hintText: 'Search products',
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  controller.clear();
                  context.read<SearchBloc>().add(const SearchCleared());
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) => switch (state) {
              SearchIdle() => const Center(child: Text('Enter a product name')),
              SearchLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              SearchEmpty(:final query) => Center(
                child: Text('No results for "$query"'),
              ),
              SearchError(:final message) => Center(child: Text(message)),
              SearchResults(:final products) => ListView.builder(
                itemCount: products.length,
                itemBuilder: (_, index) => ProductTile(products[index]),
              ),
            },
          ),
        ),
      ],
    ),
  );
}
