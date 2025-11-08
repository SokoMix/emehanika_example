import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs.dart';

class FavouritesSharedPrefsImpl implements FavouritesSharedPrefs {
  late final SharedPreferences? _db;

  Future<void> init() async {
    _db = await SharedPreferences.getInstance();
  }

  @override
  Future<void> saveNews({required List<NewsModel> news}) async {
    if (_db == null) {
      throw Exception('Error: you need call init() on FavouritesSharedPrefs');
    }
    final jsonList = news.map((e) => jsonEncode(e.toJson())).toList();
    await _db.setStringList('favourites', jsonList);
  }

  @override
  List<NewsModel> getNews() {
    if (_db == null) {
      throw Exception('Error: you need call init() on FavouritesSharedPrefs');
    }
    final stringList = _db.getStringList('favourites');
    if (stringList == null) {
      return [];
    }
    return stringList.map((jsonString) => NewsModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>)).toList();
  }
}
