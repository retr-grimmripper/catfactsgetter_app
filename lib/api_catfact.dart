import 'dart:convert';
import 'package:http/http.dart' as http;
import 'catFact.dart';

Future<CatFact> fetchCatFact() async {
  const String url = "https://catfact.ninja/fact";
  print("Fetching cat fact from API...");

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    try {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      return CatFact.fromJson(jsonResponse);
    } catch (e) {
      throw Exception('Failed to parse JSON response: $e\nResponse body: ${response.body}');
    }
  } else {
    throw Exception('Failed to load cat fact from API. Status code: ${response.statusCode}\nResponse body: ${response.body}');
  }
}
