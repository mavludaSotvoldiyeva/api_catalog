import 'dart:convert';
import 'dart:io';

import 'package:api_catalog/bloc/search_bloc.dart';
import 'package:api_catalog/bloc/search_event.dart';
import 'package:api_catalog/bloc/search_state.dart';
import 'package:api_catalog/data/product_api.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final product = jsonDecode(
    File('test/fixtures/product.json').readAsStringSync(),
  );
  blocTest<SearchBloc, SearchState>(
    'search returns results',
    build: () => SearchBloc(
      ProductApi(
        client: MockClient((request) async {
          expect(request.url.queryParameters['q'], 'phone');
          return http.Response(
            jsonEncode({
              'products': [product],
              'total': 1,
              'skip': 0,
              'limit': 20,
            }),
            200,
          );
        }),
      ),
    ),
    act: (bloc) => bloc.add(const SearchSubmitted('phone')),
    expect: () => [isA<SearchLoading>(), isA<SearchResults>()],
  );
  blocTest<SearchBloc, SearchState>(
    'blank search stays idle',
    build: () => SearchBloc(
      ProductApi(
        client: MockClient((_) async => throw StateError('Unexpected request')),
      ),
    ),
    act: (bloc) => bloc.add(const SearchSubmitted(' ')),
    expect: () => [isA<SearchIdle>()],
  );
}
