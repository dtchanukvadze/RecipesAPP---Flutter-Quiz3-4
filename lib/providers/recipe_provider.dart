import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';

enum LoadingState { idle, loading, loaded, error }

class RecipeProvider extends ChangeNotifier {
  final RecipeService _service = RecipeService();

  List<Recipe> _recipes = [];
  Recipe? _selectedRecipe;
  LoadingState _listState = LoadingState.idle;
  LoadingState _detailState = LoadingState.idle;
  String _errorMessage = '';

  List<Recipe> get recipes => _recipes;
  Recipe? get selectedRecipe => _selectedRecipe;
  LoadingState get listState => _listState;
  LoadingState get detailState => _detailState;
  String get errorMessage => _errorMessage;

  Future<void> fetchRecipes() async {
    _listState = LoadingState.loading;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 3));
      _recipes = await _service.getRecipes();
      _listState = LoadingState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _listState = LoadingState.error;
    }
    notifyListeners();
  }

  Future<void> fetchRecipeDetail(int id) async {
    _detailState = LoadingState.loading;
    _selectedRecipe = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 3));
      _selectedRecipe = await _service.getRecipeById(id);
      _detailState = LoadingState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _detailState = LoadingState.error;
    }
    notifyListeners();
  }
}
