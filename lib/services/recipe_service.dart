import 'package:dio/dio.dart';
import '../models/recipe.dart';

class RecipeService {
  final Dio _dio;

  RecipeService()
      : _dio = Dio(BaseOptions(
          baseUrl: 'https://dummyjson.com',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ));

  Future<List<Recipe>> getRecipes() async {
    try {
      final response = await _dio.get('/recipes');
      final List<dynamic> data = response.data['recipes'];
      return data.map((json) => Recipe.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to load recipes: ${e.message}');
    }
  }

  Future<Recipe> getRecipeById(int id) async {
    try {
      final response = await _dio.get('/recipes/$id');
      return Recipe.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load recipe: ${e.message}');
    }
  }
}
