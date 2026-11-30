import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

Future<void> main(List<String> args) async {
  final id = args.isEmpty ? '1' : args.first;
  final response = await http.get(Uri.https('dummyjson.com', '/products/$id'));
  stdout.writeln(response.statusCode);
  if (response.statusCode != 200) {
    stdout.writeln(response.body);
    return;
  }
  final json = jsonDecode(response.body) as Map<String, dynamic>;
  stdout.writeln(json['title']);
  stdout.writeln(json['dimensions'].runtimeType);
}
