import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/product_api.dart';
import 'cubit/products_cubit.dart';
import 'screens/products_screen.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) => RepositoryProvider(
    create: (_) => ProductApi(),
    dispose: (api) => api.close(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: BlocProvider(
        create: (context) => ProductsCubit(context.read<ProductApi>())..load(),
        child: const ProductsScreen(),
      ),
    ),
  );
}
