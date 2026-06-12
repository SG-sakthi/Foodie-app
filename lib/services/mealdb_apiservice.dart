import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:foodapp/Models/Meal.dart';
import 'package:http/http.dart' as http;


class SpoonacularService {
  static final String apiKey = dotenv.env['SPOONACULAR_API_KEY'] ?? ' ';

  static Future<List<Meal>> searchFoods(String query) async {
    final url = Uri.parse(
      'https://api.spoonacular.com/recipes/complexSearch'
          '?query=$query'
          '&number=20'
          '&addRecipeInformation=true'
          '&apiKey=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['results'] as List)
          .map((item) => Meal.fromJson(item))
          .toList();
    }
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    throw Exception(
      'Failed to load foods: ${response.statusCode}',
    );
  }
}