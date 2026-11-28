import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService extends ChangeNotifier {
  static final FavoritesService _instance = FavoritesService._internal();
  factory FavoritesService() => _instance;
  FavoritesService._internal();

  static const String _storageKey = 'masak_yuk_favorite_ids';
  final Set<int> _favoriteIds = {};
  bool _isLoaded = false;

  Set<int> get favoriteIds => Set.unmodifiable(_favoriteIds);
  bool get isLoaded => _isLoaded;

  Future<void> init() async {
    if (_isLoaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final stringList = prefs.getStringList(_storageKey);
      if (stringList != null) {
        _favoriteIds.clear();
        for (final item in stringList) {
          final id = int.tryParse(item);
          if (id != null) {
            _favoriteIds.add(id);
          }
        }
      }
    } catch (e) {
      debugPrint('Error loading favorites from SharedPreferences: $e');
    } finally {
      _isLoaded = true;
      notifyListeners();
    }
  }

  bool isFavorite(int recipeId) {
    return _favoriteIds.contains(recipeId);
  }

  Future<void> toggleFavorite(int recipeId) async {
    if (_favoriteIds.contains(recipeId)) {
      _favoriteIds.remove(recipeId);
    } else {
      _favoriteIds.add(recipeId);
    }
    notifyListeners();
    await _saveToStorage();
  }

  Future<void> addFavorite(int recipeId) async {
    if (!_favoriteIds.contains(recipeId)) {
      _favoriteIds.add(recipeId);
      notifyListeners();
      await _saveToStorage();
    }
  }

  Future<void> removeFavorite(int recipeId) async {
    if (_favoriteIds.contains(recipeId)) {
      _favoriteIds.remove(recipeId);
      notifyListeners();
      await _saveToStorage();
    }
  }

  Future<void> clearAll() async {
    _favoriteIds.clear();
    notifyListeners();
    await _saveToStorage();
  }

  Future<void> _saveToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stringList = _favoriteIds.map((id) => id.toString()).toList();
      await prefs.setStringList(_storageKey, stringList);
    } catch (e) {
      debugPrint('Error saving favorites to SharedPreferences: $e');
    }
  }
}
