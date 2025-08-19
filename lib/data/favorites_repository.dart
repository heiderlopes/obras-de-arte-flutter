import 'dart:convert';

import 'package:obras_de_arte/data/models/artwork.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesRepository {
  static const String _key = 'favorite_artworks';
  Future<List<Artwork>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key) ?? [];
    return jsonList
        .map((jsonStr) => Artwork.fromJson(jsonDecode(jsonStr)))
        .toList();
  }

  Future<void> saveFavorites(Artwork artwork) async {
    final favorites = await loadFavorites();
    if (!favorites.any((art) => art.id == artwork.id)) {
      favorites.add(artwork);
      final prefs = await SharedPreferences.getInstance();
      final jsonList =
          favorites.map((art) => jsonEncode(art.toJson())).toList();
      await prefs.setStringList(_key, jsonList);
    }
  }

  Future<void> removeFavorite(int id) async {
    final favorites = await loadFavorites();
    favorites.removeWhere((art) => art.id == id);
    final prefs = await SharedPreferences.getInstance();
    final jsonList = favorites.map((art) => jsonEncode(art.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }

  Future<void> toggleFavorite(Artwork artwork) async {
    final favorites = await loadFavorites();
    final exists = favorites.any((art) => art.id == artwork.id);

    if (exists) {
      favorites.removeWhere((art) => art.id == artwork.id);
    } else {
      favorites.add(artwork);
    }

    final prefs = await SharedPreferences.getInstance();
    final jsonList = favorites.map((art) => jsonEncode(art.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }

  Future<bool> isFavorite(int id) async {
    final favorites = await loadFavorites();
    return favorites.any((art) => art.id == id);
  }
}
