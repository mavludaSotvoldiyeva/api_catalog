# Lab 11 notes

## Part 1
- Number: price. List of strings: tags. Nested object: dimensions. List of objects: reviews.
- `/products/0` is expected to return 404 with a product-not-found message. Verify with `dart run bin/peek.dart 0` and record the actual body.

## Part 2
- Casting an integer to double with `as double` fails at runtime. Casting to num and calling toDouble handles both numeric types.
- A saved fixture is deterministic and does not require a connection.
- Missing brand becomes null; missing tags become an empty list.

## Part 3
- The service checks HTTP status before decoding and converts timeouts, connection errors and invalid JSON into ApiException.

## Part 4
- Without isClosed, a request finishing after disposal can try to emit on a closed Cubit and throw a StateError.
- isA checks the state type without requiring equality. Value equality can be implemented using operator == and hashCode or Equatable.

## Checkpoint questions
1. In data/product_api.dart, the HTTP response body is a String, decoded into Map<String, dynamic>. In models/product_page.dart and models/product.dart it becomes ProductPage and Product objects. In cubit/products_cubit.dart it becomes ProductsLoaded. In screens/products_screen.dart and widgets/product_tile.dart the state becomes visible rows.
2. Non-200 responses, timeouts, connection failures and invalid JSON become ApiException. Initial loading failures produce ProductsError; pagination failures retain existing products and display an error with a load-more retry.
3. Cubit is useful for direct actions such as loading and refreshing. Bloc is useful for search events that need concurrency control.
4. restartable cancels the previous event handler so stale results cannot overwrite new ones. The default concurrent transformer can allow an older response to arrive last. Clear events also cancel pending search handlers in this implementation.
5. Keeping HTTP and maps outside widgets separates presentation from networking and parsing. It also enables typed data and offline unit tests.

## Manual checks still required
- Run the peek script and record actual status and body for product 0.
- Temporarily add delay: 3000 to the search query parameters. Submit phone then laptop immediately; verify only laptop results appear. Remove the delay afterward.
- Run Flutter analyze and tests, and record the required screen demonstration on a device.
