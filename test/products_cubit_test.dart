import 'dart:convert';
import 'dart:io';

import 'package:api_catalog/cubit/products_cubit.dart';
import 'package:api_catalog/data/product_api.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final product = jsonDecode(
    File('test/fixtures/product.json').readAsStringSync(),
  );
  blocTest<ProductsCubit, ProductsState>(
    'loads products',
    build: () => ProductsCubit(
      ProductApi(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({
              'products': [product],
              'total': 1,
              'skip': 0,
              'limit': 20,
            }),
            200,
          ),
        ),
      ),
    ),
    act: (cubit) => cubit.load(),
    expect: () => [isA<ProductsLoading>(), isA<ProductsLoaded>()],
  );
  blocTest<ProductsCubit, ProductsState>(
    'reports failure',
    build: () => ProductsCubit(
      ProductApi(client: MockClient((_) async => http.Response('', 500))),
    ),
    act: (cubit) => cubit.load(),
    expect: () => [isA<ProductsLoading>(), isA<ProductsError>()],
  );
}
